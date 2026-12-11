# Physical Verification Tool

An offline stock-count app for phones and laptops. Scan an item's barcode or MPN, enter the physical quantity, record damaged stock with photos, and get a variance report against the system stock in Excel or PDF.

**Open the app:** https://12pr34.github.io/physical-verification-tool/
Open the link once while online. Then use **Add to Home Screen** (Android or iPhone) or **Install app** (Chrome or Edge on a laptop). After that it works with no internet.

> Your stock sheet, counts and photos never leave the device. This repository holds only the app, no company data.

## Features
- **Stock sheet import** from Excel or CSV. Columns are matched automatically and you can change the matching. It reads the multi-location stock export (one row per item per location):
  - `MPN` is the item code. If it is blank, the code in brackets at the end of the item name is used.
  - `Stock On Hand` is the closing stock, taken once per item.
  - `Location Name` with `Opening Stock` gives the stock at each showroom.
  - Prices such as `INR 1,234.50` are read correctly. Service lines (HSN/SAC starting with 99) can be skipped.
- **Counting location:** each showroom counts against its own system stock. "All locations" shows the combined position.
- **Scanning:** USB or Bluetooth scanner, live camera with a **flashlight** button, *Scan from photo* (works on every phone), or search by code or name.
- **Count entry** with location/bin, batch, expiry, remarks and an optional reference photo. Repeat counts of the same item are added together, with a warning.
- **Damage register** with damage type, quantity and a **photo** stamped with the item code, description, date and counter. Total physical = good + damaged.
- **Resume:** the app reopens the item you had open, shows your last entry and lists the pending (not counted) items.
- **Handover:** hand a shift over to the next counter. It records a shift summary, remarks and history, and makes a handover file for another device.
- **Variance report** showing Matched, Short, Excess, Not counted and Not in sheet, with quantity, % and value. You can set a tolerance %.
- **Excel export** with sheets: Summary, Variance, Exceptions, Not Counted, Not In Sheet, Damage Register, Count Log, Handovers.
- **Print or PDF** with damage photos and signature lines.
- **Multi-device:** each device counts on its own. Export a backup from each and merge them on one device. Nothing is counted twice.
- Blind count, quick +1 scan mode, beep/vibrate, and a session lock.

## How to count (per showroom)
1. **Stock Sheet:** load the stock Excel file and check the column matching, then tap *Import*.
2. **Dashboard:** choose the **counting location** and set your name under Settings.
3. **Scan & Count:** scan each item and enter the good quantity. Use **Damage** for damaged pieces and take a photo.
4. At shift change, tap **🤝 Handover**.
5. When finished, go to **Report**, then **Export Excel** or **Print/PDF**. Lock the session under Settings.

## Developer notes
- `src/app.html` holds the app source. `lib/` has html5-qrcode 2.3.8 and SheetJS 0.18.5, built into the page so it runs offline.
- `build.ps1` writes `docs/` (page, service worker, manifest, icons) and a standalone `PhysicalVerification.html`.
- This repository holds the built files at the root (`index.html`, `sw.js`, `manifest.webmanifest`, icons), so GitHub Pages serves from **main → / (root)**. `src/` and `lib/` hold the source.
- To release an update, edit `src/app.html`, run `build.ps1` and upload the new `docs/*` files to the root.
