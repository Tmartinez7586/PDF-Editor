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

### Edit the PDF
- **Edit existing text**: click any text to change it, in the document's own font. Whole paragraphs rewrap as you type, like in Acrobat
- **Select, move, replace or delete images** and other objects
- Select many things at once (drag a box, or Shift/Ctrl+click), then move or delete them together
- Add text, images, links, headers & footers, watermarks
- **Redact**: removes the content permanently, not just covers it
- OCR: make scanned PDFs searchable and editable

### Organize pages
- Insert, delete, rotate, reorder, extract, split and crop pages
- Merge PDFs, or create a PDF from images and other files

### Forms
- Fill in existing forms
- Create form fields (text, checkbox, radio, dropdown, signature)

### Convert & export
- Export to **Word**, **Excel**, **PowerPoint**, text or images
- **Copy a table**: use the table tool to drag a box around a table, then paste it into Excel or Google Sheets with columns intact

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

Column names aren't case-sensitive, and spaces and punctuation are ignored, so `{{first name}}` matches a column called `First_Name`.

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

---

## For whoever maintains this repository

The site is hosted with **GitHub Pages** from the `main` branch (Settings → Pages).

| File / folder | What it is |
|---|---|
| `index.html` | The editor itself |
| `export.js` | Word / Excel / PowerPoint export |
| `fonts/` | Fonts used when editing and adding text |
| `tess/` | OCR language data |
| `icons/`, `manifest.webmanifest`, `sw.js` | Let it install as an app and work offline |

**To update:** go to **Add file → Upload files**, drag in the new files, and click **Commit changes**. Uploading a file with the same name replaces it. The site updates within about a minute, and people with the editor open will see a *"new version available"* notice.

Before uploading, delete old copies from Downloads first. Otherwise the browser renames the new download to `index (1).html` and GitHub will add it as a second file instead of replacing `index.html`.
