# Extract one project's key effect for the original, Phase 1 and Phase 2.
# Usage: Rscript 03_extract.R <project>   Writes data/extracted/<project>.csv
suppressMessages({library(tidyverse); library(metafor)})
here_dir <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))))
for (f in c("parse_stats.R", "load_report.R", "effect_row.R")) source(file.path(here_dir, "R", f))
project <- commandArgs(TRUE)[1]
source(file.path(here_dir, "projects", project, "extract.R"))
e   <- if (exists("load_project")) load_project(project) else load_report(project)
out <- extract(e) |> mutate(project = project, .before = 1)
dir.create(file.path(here_dir, "data", "extracted"), showWarnings = FALSE, recursive = TRUE)
write_csv(out, file.path(here_dir, "data", "extracted", paste0(project, ".csv")))
cat(project, "ok\n")
