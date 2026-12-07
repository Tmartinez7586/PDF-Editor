# Red Circle PDF Editor

A full-featured PDF editor that runs in your web browser, built for the Red Circle Solutions team. It looks and works like Adobe Acrobat, so it should feel familiar.

**Open it here:** https://tmartinez7586.github.io/PDF-Editor/

Your PDFs never leave your computer. Everything is processed inside your browser and nothing is uploaded to a server.

---

## Getting started

1. Open the link above in **Chrome** or **Microsoft Edge** (recommended).
2. Click **Open** (or drag a PDF onto the window).
3. Pick a tool from **All tools**, the quick-tool rail on the left, or the **Menu**.
4. Click **Save** when you're done. Ctrl+S saves straight back to the original file.

### Install it as an app (recommended)

Installing gives the editor its own window and taskbar icon, and lets it open PDFs directly.

1. Open the link in Chrome or Edge.
2. Click the **install** icon at the right end of the address bar (or Menu → **Install app**).
3. Click **Install**.

### Make it your default PDF app (Windows)

1. Install the app first (see above).
2. Right-click any PDF → **Open with** → **Choose another app**.
3. Pick **Red Circle PDF Editor**, then click **Always**.

If PDFs still open in Acrobat inside Chrome, open `chrome://extensions` and turn off the **Adobe Acrobat** extension.

---

## What it can do

### View & navigate
- Page thumbnails, bookmarks, zoom, fit, rotate view, and Find (Ctrl+F)
- Open several PDFs at once in tabs
- Open password-protected PDFs

### Comment, mark up & sign
- Sticky notes, highlight, underline, strikethrough
- Free-hand drawing, shapes, lines, arrows, text boxes
- Stamps (Approved, Draft, etc.) and check marks
- **Fill & Sign**: draw, type or upload a signature
- **Digital signatures**: sign with a digital ID (certificate) that proves who signed and shows if the PDF was changed. Works in Adobe Acrobat
- **Request signatures**: send a PDF to one or more people to sign, in order or all at once, with a signature certificate page when everyone's done

### Edit the PDF
- **Edit existing text**: click any text to change it, in the document's own font. Whole paragraphs rewrap as you type, like in Acrobat
- **Select, move, replace or delete images** and other objects
- Select many things at once (drag a box, or Shift/Ctrl+click), then move or delete them together
- Add text, images, links, headers & footers, watermarks
- **Barcodes & QR codes** (QR, Code 128, EAN-13, UPC-A, EAN-8, Code 39, ITF-14) as sharp vector graphics
- **Redact**: removes the content permanently, not just covers it
- OCR: make scanned PDFs searchable and editable

### Organize pages
- Insert, delete, rotate, reorder, extract, split and crop pages
- Merge PDFs, or create a PDF from images and other files

### Forms
- Fill in existing forms
- Create form fields (text, checkbox, radio, dropdown, signature)

### Review & compare
- **Shared review**: send a PDF out for comments, then merge everyone's comments and replies back into one copy
- **Compare files**: see every word added, removed or changed between two versions, plus changed pictures

### Convert & export
- Export to **Word**, **Excel**, **PowerPoint**, text or images
- **Copy a table**: use the table tool to drag a box around a table, then paste it into Excel or Google Sheets with columns intact

### Print shop tools
- **Gang sheets & tiling**: fit many designs on a sheet or roll with cut marks, or split a poster across smaller sheets
- **Customer proofs**: send a proof; the customer approves or requests changes, and you get it back with an approval page

### Batch processing
- Run the same actions on many PDFs at once: OCR, watermark, page numbers, flatten forms, compress, password

### Protect & share
- Add a password or restrict printing and editing
- Compress to reduce file size
- Edit document properties

---

## Printing

Click the **Print** icon (or Ctrl+P) for normal printing on letter or legal paper.

### Printing labels (Primera LX3000, Zebra and other label printers)

Use **Menu → Print labels** (also in **All tools**). Don't use the regular Print button for labels: it prints the whole page and shrinks the label.

| Setting | Primera LX3000 (color labels) | Zebra ZD421 (shipping labels) |
|---|---|---|
| Label size | Your label size (e.g. 4 × 3 in) | **4 × 6 in – shipping label** |
| Resolution | **600 dpi** | **203 dpi** |
| Pure black & white | Off | **On** |
| Trim blank margins | On | On |
| Orientation | Automatic | Automatic. Use **Rotate 180°** if it comes out upside-down |

Then click **Print**. In Chrome's print window:

- Choose the label printer
- Set **Margins: None** and **Scale: Default**
- Untick **Headers and footers**

**One-time printer setup:** the printer driver's page size must match the label size.

- **Zebra:** Windows Settings → Printers → ZD421 → **Printing preferences** → set the page size to 4.00 × 6.00 in.
- **Primera:** **Print using system dialog** → **Preferences** → set the page size and media type (die-cut or continuous).

**A sheet with several labels on one page?** Tick *"The page is a sheet with several labels"* and enter the rows and columns. Each label prints separately.

**Download label PDF** saves the labels as a PDF you can print later or send to someone.

### Variable-data labels (one label per spreadsheet row)

Print a batch of labels with different names, addresses or SKUs from one design:

1. Open your label design and use **Add text** to place placeholders with column names in double braces, e.g. `{{Name}}`, `{{Address}}`, `{{SKU}}`. You can also edit existing text into a placeholder.
2. Open **Print labels** and tick **Fill from a spreadsheet**.
3. Click **Choose spreadsheet…** and pick a CSV or Excel file. The first row must hold the column names.
4. Optional: pick a quantity column (e.g. `Qty`) to print a different number of copies per row. Rows with 0 are skipped.
5. Click **Print** or **Download label PDF**.

Column names aren't case-sensitive, and spaces and punctuation are ignored, so `{{first name}}` matches a column called `First_Name`. Barcodes and QR codes can use placeholders too (e.g. a Code 128 barcode with data `{{SKU}}`).

### Saved label setups

At the top of **Print labels**, pick a setup to fill in every setting at once. Built-in setups cover the Zebra ZD421 (4 × 6 shipping) and the Primera LX3000. Click **Save…** to save your own.

- **Export** saves your setups to a `label-setups.json` file that teammates can **Import**.
- To give **everyone** the same setups, upload `label-setups.json` to this repository. They then appear under **Team setups** for all users.

---

## Barcodes & QR codes

**All tools → Barcode & QR code** (or Edit → Barcode / QR code). Pick the type, enter the data, click **Place on page**, then click where it goes. Drag the corner to resize. Select it to change the data, type, color or background.

---

## Print production (for print jobs)

**All tools → Print production**:

- **Simulate CMYK print:** previews roughly how colors will look on a coated-paper press. Bright screen colors look duller, as they will on paper. This is an approximation, not a calibrated proof.
- **Gamut warning:** shows in gray the colors a CMYK press probably can't reproduce.
- **Show trim, bleed & safe area:** red = trim, blue dashed = bleed, green dotted = safe area (1/8 in inside the trim).
- **Preflight check:** finds low-resolution images (at your chosen ppi), fonts that aren't embedded, text under 6 pt, missing bleed, RGB images, spot colors, transparency and mixed page sizes. Click **p. N** to jump to the page.
- **Save print-ready PDF:** adds bleed (1/8 in, 3 mm or 1/4 in), crop marks, trim/bleed boxes and a file-info line for your print shop or cutter.

---

## Digital signatures

**All tools → Digital signatures** (or E-Sign → Sign with digital ID).

1. The first time, click **Create new ID…** and enter your name, email and a password. You can also **Import** an existing `.pfx` / `.p12` ID.
2. Click **Sign with digital ID…**, enter your password and pick a reason. Then click where the signature should appear, or untick *Show the signature on the page* for an invisible signature.
3. Choose where to save the signed copy.

When you open a signed PDF, a bar at the top says whether each signature is valid and if the document changed since signing.

- **Back up your ID:** in the ID's **⋯** menu, use **Back up (.pfx)**. IDs are stored in this browser only.
- **Let others verify you:** use **⋯ → Share certificate (.cer)** and send the file to teammates. They add it under **Trusted people → Add certificate…**, and your signatures then show as verified for them.
- IDs created here are *self-signed*. Signatures are tamper-evident and show your name, but Acrobat reports the identity as "not verified" unless the reader trusts your certificate.

---

## Request signatures

**All tools → Request signatures** (or E-Sign → Request signatures). No accounts or server are needed: the PDF itself carries the request.

1. **Who needs to sign?** Add each signer's name and email, and choose *in order* or *any order*.
2. **Add fields:** pick a signer, then a field type (Signature, Initials, Date signed, Full name, Text), then click on the page. Drag to move; drag the corner to resize.
3. **Send:** enter your name and email and click **Send for signature**. The editor saves the PDF and opens an email for you. Attach the saved file, or use **Share file…** to send it from Outlook or Mail.

**Signers** open the PDF in this editor (the email includes the link) and click **Start signing**. They click each highlighted field, then **Finish signing**. The editor saves their copy and opens an email to the next signer, or back to you.

When the last person signs, a **signature certificate page** is added with every signer, the times and the history. The signer can also seal the finished document with a digital ID.

Your **Requests you sent** list updates when you open a signed copy that comes back to you.

---

## Shared review (comments)

Comments made in this editor stay editable after you save: reopen the file here and you can still move, edit, reply to and delete them. Adobe Acrobat and other readers show them too.

1. Open the **Comments** panel (speech-bubble icon on the right). Click **Commenting as …** once to set your name.
2. Click **Send for review…**. The editor saves a review copy and opens an email; attach the file for your reviewers.
3. Reviewers open the PDF in this editor, add comments, reply to existing ones, set a status (Accepted / Rejected / Done), save and send it back.
4. Open **your** copy and click **Merge reviewers' copies…**, then pick all the returned files. New comments, replies and status changes are added, labelled with each reviewer's name.

---

## Compare files

**All tools → Compare files**. Pick the older and newer versions (either can be the document you have open) and click **Compare**.

The result opens as a marked-up copy of the newer version:
- **Green** highlight: added words
- **Yellow** highlight: changed words, with a note saying what they were before
- **Red** note: deleted words
- **Orange** box: changed pictures or graphics

The panel on the left lists every change. Click one to jump to it.

---

## Batch process

**All tools → Batch process**:

1. Choose the PDFs, or a whole folder.
2. Tick what to do: OCR (make scans searchable), watermark, page numbers, flatten form fields, compress and/or password.
3. Click **Run & save to folder…** to write the results into a folder you pick, or **Run & download zip**.

Add text in *Add to file names* (e.g. `-final`) to keep the originals untouched when saving into the same folder.

---

## Gang sheets & tiling

**All tools → Gang sheets & tiling**.

**Gang sheet / step & repeat**
1. Pick a sheet (Letter to 13 × 19 in, A4/A3, or a roll 24–60 in wide), plus margin and gap.
2. Choose the pages to use and how many copies of each.
   - *Fill the sheet* puts as many copies of one design as will fit.
   - *Rotate designs* turns them when that fits more.
   - *Include 1/8 in bleed* keeps the artwork past the cut line, if the file has it.
3. Click **Create gang sheet**. It opens in a new tab, ready to print or save, with cut marks. The message shows how much material is used, and for rolls the length needed.

Designs stay sharp: nothing is turned into pictures.

**Tile a poster**: prints a big page across smaller sheets. Enter the printed width (e.g. 24 in), the paper and the overlap. Each sheet gets an overlap guide and a label (A1, A2, …) so you can line them up.

---

## Customer proofs

**All tools → Customer proofs**.

1. Fill in the job name, job number (optional), customer name and email. Your name, company and email are remembered.
2. Leave *Mark every page "PROOF"* ticked so the proof can't be printed as final art.
3. Click **Send proof**. The editor saves the proof and opens an email to the customer; attach the file.

The customer opens it in this editor (the email has the link and instructions) and either:
- clicks **Approve**, confirms they've checked it and enters their name, or
- adds comments on the pages and clicks **Request changes** with a description.

Either way they get a file to send back, with an extra page showing the decision, their name, the time and all comments.

Open the returned file to see the result in the bar at the top. **Proofs you sent** in the panel tracks every job: Waiting, Approved or Changes. It also has a **Remind** button.

---

## Keyboard shortcuts

| Action | Shortcut |
|---|---|
| Open | Ctrl+O |
| Save | Ctrl+S |
| Save as | Ctrl+Shift+S |
| Print | Ctrl+P |
| Undo / Redo | Ctrl+Z / Ctrl+Y |
| Find | Ctrl+F |
| Select all on page | Ctrl+A |
| Delete selected | Delete |
| Nudge selected | Arrow keys (Shift = bigger steps) |
| Duplicate selected | Ctrl+D |
| Next / previous page | Page Down / Page Up |
| Zoom in / out | Ctrl + + / Ctrl + − |

---

## Troubleshooting

- **I don't see a new feature:** the editor shows *"A new version is available"* when there's an update; click **Refresh now**. You can also use Menu → **Check for updates**, or press **Ctrl+F5**.
- **An edited paragraph overlaps the text below:** the paragraph got longer. Shorten it, or switch to Edit, select the text below and drag it down.
- **PDFs open in Acrobat instead:** see *Make it your default PDF app* above.
- **Labels print small or cut off:** the printer driver's page size doesn't match the label size (see *Printing labels*).
- **Labels print with a date/URL at the top:** untick **Headers and footers** in the print window.
- **Barcodes won't scan on thermal labels:** use **203 dpi** with **Pure black & white** on.
- **"Wrong password" when signing:** the digital ID password is the one you chose when creating or exporting the ID. It can't be recovered, so restore from a backup or create a new ID.
- **A signed PDF shows as invalid after editing:** any change after signing breaks the signature. Sign last.

---

## For whoever maintains this repository

The site is hosted with **GitHub Pages** from the `main` branch (Settings → Pages).

| File / folder | What it is |
|---|---|
| `index.html` | The editor itself |
| `export.js` | Word / Excel / PowerPoint export and digital signatures |
| `fonts/` | Fonts used when editing and adding text |
| `tess/` | OCR language data |
| `icons/`, `manifest.webmanifest`, `sw.js` | Let it install as an app and work offline |
| `label-setups.json` *(optional)* | Team label setups, exported from Print labels |

**To update:** you'll get a single file called `pdf-editor-update.zip`. Go to **Add file → Upload files**, drag the zip in and click **Commit changes**. That's it. The *Publish site* action (in the **Actions** tab) unpacks it, removes the zip and publishes the site in about a minute. People with the editor open then see a *"new version available"* notice.

- The zip's name doesn't matter, so `pdf-editor-update (1).zip` works too.
- If you upload single files instead and the browser renames them (e.g. `index (1).html`, which GitHub stores as `index_1.html`), the action renames them back automatically.
- If a publish fails, open the **Actions** tab, click the failed run and use **Re-run jobs**.
