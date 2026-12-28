# Combine the per-project files into data/effects.csv. Run once all 17 are extracted.
suppressMessages(library(tidyverse))
m <- read_csv("manifest.csv", show_col_types = FALSE) |> filter(include == "yes", !project %in% c("kopf2013", "sievers2012"))
f <- file.path("data", "extracted", paste0(m$project, ".csv")); stopifnot(all(file.exists(f)))
fx <- map_dfr(f, read_csv, show_col_types = FALSE, col_types = cols(note = "c", stat = "c", .default = "?"))
stopifnot(nrow(fx) == 51)
write_csv(mutate(fx, across(where(is.double), ~ signif(.x, 8))), "data/effects.csv"); cat("51 rows, 17 projects\n")
