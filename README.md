# SfM - Ableton Preset Renaming

This script renames your _Samples from Mars_ Ableton preset files so they're organized consistently with the instrument name first.

**What it does:** Renames `*.adg` files<sup>+</sup> to follow this format:
```
{Instrument Name} from Mars - {Preset Name}
```

---

<sup>+</sup> `*.adg` files are Ableton preset files ([Learn more about Ableton file types](https://help.ableton.com/hc/en-us/articles/209769625-Live-specific-file-types))

---

## Before & After Examples

| Original Filename | New Filename | What Changed |
| - | - | - |
| 606 From Mars - Low Kit | 606 From Mars - Low Kit | Nothing (already correct) |
| Clean Kit - Wendel From Mars | Wendel From Mars - Clean Kit | Swapped instrument and preset names |
| Kit 2 | 2600 from Mars - Kit 2 | Added missing instrument name |
| 01. Standard Kit | Viscount from Mars - Standard Kit | Removed list number; added instrument name |

## Important Requirements

✅ **All your _Samples from Mars_ packs should be in one parent folder**

⚠️ **WARNING:** Only run this script in your _Samples from Mars_ folder! Running it elsewhere could rename other `.adg` files you don't want changed.

## How to Use

1. **Copy the script** - Place `ableton_adg.sh` in the folder containing your _Samples from Mars_ packs
2. **Open Terminal** - Navigate to that folder using `cd /path/to/your/samples-from-mars`
3. **Run the script** - Type: `./ableton_adg.sh`

## Configs

You can adjust these settings at the top of the script:

| Setting | Options | What It Does |
| - | - | - |
| `DETAILED_VIEW` | `1` (on) | Shows full file paths and detailed change information |
|  | `0` (off) | Shows only the new filename with the original in parentheses |
| `WRITE_MODE` | `1` (on) | **Actually renames your files** (you'll be asked to confirm) |
|  | `0` (off) | **Safe preview mode** - shows what would change without doing it |
  
💡 **Tip:** Keep `WRITE_MODE` at `0` first to preview changes before actually renaming files!
