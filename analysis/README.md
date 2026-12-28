# Analysis

Registered analyses of the class metascience project (<https://osf.io/4hx8e>).

| File | What it is |
|---|---|
| `manifest.csv` | Every project, its pinned commit, where its Phase 1 and Phase 2 data are, and whether it is included |
| `extraction_rules.md` | How each key effect is defined and converted |
| `deviations.md` | Every departure from, or clarification of, the registration |
| `R/parse_stats.R` | Effect size conversions, copied from `langcog/251-rescue-projects` at `ffde181` (MIT license) |
| `01_fetch.sh` | Clones each repository at its pinned commit into `cache/` (about 1 GB, not committed) |
| `02_rerun.sh` | Renders one project's report unmodified and records whether it ran |
| `data/rerun_log.csv` | Result of step 2 for every project |

## Steps

1. Fetch: `./01_fetch.sh`
2. Re-run: `tail -n +2 manifest.csv | grep -v boger | cut -d, -f1 | xargs -P 4 -I{} ./02_rerun.sh {}`
3. Extract, convert, lock the effects file *(to come, once the rules are approved)*
4. Merge the staff ratings and run `analysis.qmd` *(to come)*

Needs R 4.3 or later, Quarto 1.9, and a C++ toolchain with the full `BH` package (the Bayesian
reports compile Stan models). Package versions will be pinned with `renv` at step 3.
