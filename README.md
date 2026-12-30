# ForbiddenDates 🐻📅
### Forbidden Cheese Development

> A desktop calendar that reads your school's `.ics` file and tells you what's due,
> what's late, and when to start. No account, no cloud, no subscription.

![ForbiddenDates showing January 2027](docs/screenshot.png)

---

## Why this exists

The Windows Store calendar apps and the big cloud calendars want you signed in,
activated, or online. ForbiddenDates doesn't. It runs on your PC, works offline, and
doesn't care whether Windows is activated.

## Download and install

1. Go to the [latest release](https://github.com/BearArmD/ForbiddenDates/releases/latest)
   and download the `ForbiddenDates_Setup` file.
2. Double-click it, pick a folder, and click through to **Finish**.

You don't need Python or an admin password.

**Windows may warn you about an unknown publisher.** The installer isn't signed, because
signing costs money every year and this tool is free. If you see "Windows protected your
PC", click **More info**, then **Run anyway**. To check your download first, compare it with the
SHA-256 on the release page:

```powershell
Get-FileHash .\ForbiddenDates_Setup_v0_8_6.exe
```

**To update**, close ForbiddenDates and run the newer Setup file. **To uninstall**, use
Windows Settings, then Apps. Both leave your calendars and checkmarks alone.

## What it does

- **Reads any `.ics` calendar**, including exports from Moodle, Google Calendar,
  Outlook and Apple Calendar. One file can hold several classes, and you can load
  several files at once.
- **Tells you when to start.** If a calendar only has due dates, the app adds a
  start-working reminder before each one and spreads them out so they don't pile up.
- **THIS WEEK checklist** with your next due item and a box for overdue work.
  Checkmarks are saved.
- **A color for each class**, which you can change.
- **Holidays worked out for every year**, plus your own school breaks.
- **Settings window** for all of it. You never need to edit code for a new semester.

## Run it from source instead

Prefer the plain Python file? It does the same things.

- **Windows 10 or 11** with **Python 3** installed. There is nothing to `pip install`.
- To check for Python, open PowerShell and run `python --version`. If it shows a
  version number, you're set.

It should also run on Mac and Linux with Python's `tkinter`, but Windows is what it's
built for.

## Use it

1. Open ForbiddenDates. From source, put `forbiddendates.pyw` in a folder of its own and
   double-click it.
2. Click the **Settings** paw, then **Add .ics**, and pick your calendar file.
3. Check the preview. You can fix class names and colors there. Then click **Add**.

### Getting your calendar out of Moodle

In Moodle, open **Calendar**, then **Import or export calendars**, then **Export
calendar**. Choose the events and time period you want and click **Export**. The
wording can differ a little between schools.

### Starting a new semester

Click the **Settings** paw, then **New semester**. Your old calendars move to
`calendars\_archive`, so nothing is deleted. Then add the new files.

### Launch it when Windows starts (optional)

The installer has a checkbox for this. From source:

1. Press `Win + R`, type `shell:startup`, and press Enter.
2. Put a **shortcut** to `forbiddendates.pyw` in that folder.

## Settings

| Tab | What you can change |
|---|---|
| **Calendars** | Add, replace, archive, or turn off a calendar. Fix class names. |
| **Look** | Colors for each class, due items, done items, today and holidays. Text size. |
| **Reminders** | How many days ahead to start, how many per day, weekdays to skip, and extra time for one class. |
| **Holidays** | Turn holidays on or off and add school breaks. |

Changes show right away and are saved.

**Keys:** `←` and `→` change the month. `Esc` closes the app.

## Where your data lives

The installed app keeps everything in `%APPDATA%\ForbiddenDates`. From source, it stays in
the same folder as `forbiddendates.pyw`:

- `calendars\` holds your calendar files.
- `forbiddendates_state.json` holds your checkmarks and settings, with a `.bak` copy.

Nothing is sent anywhere. To back up your data, copy that folder.

Moving from the Python file to the installed app? It offers to copy your old folder the
first time it opens.

## Good to know

- Event titles like `DUE: CIS 110 - Section 2` and `WORK: CIS 110 - Section 2` are read
  as due dates and start-working reminders. Other titles count as due dates.
- A repeating event only shows its first date.
- Times are converted to your PC's time zone.

## Build the installer yourself

On Windows, with Python and [Inno Setup 6](https://jrsoftware.org/isinfo.php):

1. Run `installer\build_exe.bat`.
2. Open `installer\ForbiddenDates.iss` in Inno Setup Compiler, then **Build → Compile**.
3. The Setup file lands in `installer\Output`.

## What's new in v0.8.6

- A Windows installer, with a start-with-Windows checkbox
- The window reopens where you left it, even after a shutdown
- A new icon
- Starts with a blank calendar and no classes built in

## What's new in v0.8

- Settings window with Calendars, Look, Reminders and Holidays tabs
- Several calendars at once, with a preview before you add one
- Moodle exports read directly, with class names picked out
- Start-working reminders made by the app
- Next due line and overdue box
- Holidays that work for every year, and school breaks
- Busy days fit their text, and pointing at one shows everything on it
- Safer saving, with a backup copy of your checkmarks

## License

MIT. See [LICENSE](LICENSE).

---
*Forbidden Cheese Development: tools that work without the corporate gatekeeping.*

**Proudly updated using AI! Innovation Expedited.**
