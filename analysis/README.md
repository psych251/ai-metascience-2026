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
| `03_extract.R` | Extracts one project's key effect for the original, Phase 1 and Phase 2 |
| `projects/<project>/extract.R` | How that project's effect is computed, independently of the student's own code |
| `04_combine.R` | Combines the 17 projects into `data/effects.csv` |
| `analysis.qmd` | The registered analyses and the report |
| `05_publish.sh` | Publishes the report to <https://mcfrank.quarto.pub/psych251-metascience-2026> |
| `tests/test_conversions.R` | Checks the conversions by simulation, and our statistics against the students' |
| `data/` | `effects.csv`, `extracted/`, `change_categories.csv`, `original_reproducibility.csv`, `rerun_log.csv` |

## Steps

1. Fetch: `./01_fetch.sh`
2. Re-run: `tail -n +2 manifest.csv | grep -v boger | cut -d, -f1 | xargs -P 4 -I{} ./02_rerun.sh {}`
3. Extract: `ls projects | xargs -P 3 -I{} Rscript 03_extract.R {}`, then `Rscript 04_combine.R`
4. Test: `Rscript tests/test_conversions.R`
5. Report: `quarto render analysis.qmd`. The staff ratings are merged only once `data/effects.csv` is locked.

`CACHE` and `OUT` set where the clones and re-rendered reports live. Needs R 4.3 or later, Quarto 1.9,
and a C++ toolchain with the full `BH` package (bian2018, wang2026 and stsiampkouskaya2021 fit Stan models).
