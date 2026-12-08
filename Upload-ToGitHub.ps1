<#
  Uploads the current Red Circle Remote source (C:\Build\RemoteDesk) to your private GitHub repository.

  First time: run it in PowerShell (it installs Git if needed and asks you to sign in to GitHub in your browser):
      cd $env:USERPROFILE\Downloads
      Set-ExecutionPolicy -Scope Process Bypass
      .\Upload-ToGitHub.ps1

  After that, Update-RedCircle.ps1 runs it for you ("Upload this version to GitHub? Y/N").

  Safety: the USB settings file with the enrollment key (deploy\usb\RedCircleRemote.setup.json) is never
  uploaded - the script stops if it, or the key itself, would end up on GitHub.
#>
param(
    [string]$Folder  = 'C:\Build\RemoteDesk',
    [string]$Repo    = 'Tmartinez7586/RedCircleRemote',
    [string]$Message = '',
    [string]$Name    = 'Tommy',
    [string]$Email   = 'tomas.martinez7586@gmail.com'
)
$ErrorActionPreference = 'Stop'
function Step($m) { Write-Host "`n==> $m" -ForegroundColor Cyan }
function RunGit { & git -C $Folder @args; if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed." } }

if (-not (Test-Path "$Folder\build.ps1")) { throw "No Red Circle Remote source in $Folder. Run Update-RedCircle.ps1 first." }

# 1. Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Step 'Installing Git (one time)'
    winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) { $env:Path += ';C:\Program Files\Git\cmd' }
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'Git did not install. Open a new PowerShell window and run this again.' }
}
# the build folder belongs to Administrators; tell Git that's fine
$safe = ($Folder -replace '\\', '/')
if (-not ((& git config --global --get-all safe.directory) -contains $safe)) { & git config --global --add safe.directory $safe }

# 2. connect the build folder to the GitHub repository (one time)
if (-not (Test-Path "$Folder\.git")) {
    Step "Connecting $Folder to github.com/$Repo"
    Write-Host '    If a window asks you to sign in to GitHub, choose "Sign in with your browser" and approve it.' -ForegroundColor Yellow
    $tmp = Join-Path $env:TEMP ("rcr-clone-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
    & git clone "https://github.com/$Repo.git" $tmp
    if ($LASTEXITCODE -ne 0) { throw "Could not download github.com/$Repo. Check you're signed in to the right GitHub account." }
    Move-Item "$tmp\.git" "$Folder\.git"
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host '    Connected.' -ForegroundColor Green
}
if (-not (& git -C $Folder config user.name))  { RunGit config user.name $Name }
if (-not (& git -C $Folder config user.email)) { RunGit config user.email $Email }

# 3. safety: the enrollment key must never reach GitHub
$settings = 'deploy/usb/RedCircleRemote.setup.json'
& git -C $Folder check-ignore -q $settings
if ($LASTEXITCODE -ne 0) { throw ".gitignore doesn't exclude $settings - not uploading. (Use the newest source zip.)" }

Step 'Collecting changes'
RunGit add -A
$staged = @(& git -C $Folder diff --cached --name-only)
if ($staged | Where-Object { $_ -match 'RedCircleRemote\.setup\.json$' }) { RunGit reset -q; throw "Stopped: $settings was about to be uploaded." }
$keyFile = Join-Path $Folder $settings
if (Test-Path $keyFile) {
    $key = ((Get-Content $keyFile -Raw | ConvertFrom-Json).enrollmentKey)
    if ($key -and $key.Length -ge 8) {
        $hits = & git -C $Folder grep --cached -l -F $key
        if ($hits) { RunGit reset -q; throw "Stopped: the enrollment key was found in: $($hits -join ', '). Remove it from those files first." }
    }
}
if ($staged.Count -eq 0) { Write-Host '    Nothing new - GitHub already has this version.' -ForegroundColor Green; return }
Write-Host "    $($staged.Count) file(s) changed."

# 4. upload
if (-not $Message) {
    $zip = Get-ChildItem "$env:USERPROFILE\Downloads" -Filter 'RedCircleRemote-source*.zip' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    $Message = 'Red Circle Remote ' + $(if ($zip) { $zip.BaseName -replace '^RedCircleRemote-', '' } else { (Get-Date -Format 'yyyy-MM-dd HH:mm') })
}
Step "Uploading to github.com/$Repo"
RunGit commit -q -m $Message
& git -C $Folder push
if ($LASTEXITCODE -ne 0) { throw 'Upload failed (see above). Your changes are saved locally; run this script again to retry.' }
Write-Host "    Done: https://github.com/$Repo  ($Message)" -ForegroundColor Green
