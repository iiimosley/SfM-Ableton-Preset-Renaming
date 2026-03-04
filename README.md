# SfM - Ableton Preset Renaming

This shell script renames all _Samples from Mars_ `*.adg`<sup>+</sup> files  under a given directory to be formatted as:
```
{Instrument Name} from Mars - {Preset Name}
```

---

<sup>+</sup> `*.adg` - Ableton device group ([Ableton file types](https://help.ableton.com/hc/en-us/articles/209769625-Live-specific-file-types))

---

## Example Outcomes:
| Before |After | What changed? |
| - | - | - |
| 606 From Mars - Low Kit | 606 From Mars - Low Kit | _remains the same_ |
| Clean Kit - Wendel From Mars | Wendel From Mars - Clean Kit | _swaps order of instrument and preset name_ |
| Kit 2 | 2600 from Mars - Kit 2 | _adds missing instrument name_ |
| 01. Standard Kit | Viscount from Mars - Standard Kit | _removes list number; adds missing instrument name_ |

## Requirements
All _Sample from Mars_ packs must be under the same parent directory for this to run appropriately.

#### _Warning!_ Do not run this against your general file system! 
#### You could end up renaming other `*.adg` files not not sourced from _Samples from Mars_.

## To run this script:
1. Copy and paste the `ableton_adg.sh` script into the directory containing all your _Samples from Mars_ packs.
1. In your terminal, change directories to where your _Samples from Mars_ packs live
1. Execute the script with the following command: `./ableton_adg.sh`

## Configurations
All top level variables in the script:
| Variable | Acceptable Value | What it Does |
| - | - | - |
| `DETAILED_VIEW` | `1` | _Prints full paths and change details for filename updates_ |
|  | `0` | _Prints only the changed filename and the original in parenthesis (if changed)_ |
| `WRITE_MODE` | `1` | _Rewrites file name on execution_ |
|  | `0` | _Dry run; only prints the proposed filename changes_ |
