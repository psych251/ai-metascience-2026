# Cycle x condition interaction on predictions, as a one-sample t on each person's contrast.
extract <- function(e) {
  r <- e$key_contrast(e$phase1)
  j <- jsonlite::fromJSON(file.path(cache_dir(), "pan2023", "data", "results", "pan2023-phase2.json"))
  p2 <- j$prediction_interaction; n2 <- j$sample$analysed
  stopifnot(p2$df[2] == n2 - 1)
  sum_row <- function(s, n, m, sd, ...) { t <- m / (sd / sqrt(n)); effect_row(s, n, "within", m, sd / sqrt(n), stat = fmt_t(t, n - 1), p = 2 * pt(-abs(t), n - 1), check = t, ...) }
  bind_rows(sum_row("original", 52, 1.4038, 3.0631),
            diff_row("phase1", e$interaction_scores(e$phase1), reported = r$t, reported_n = r$N),
            sum_row("phase2", n2, p2$mean, p2$sd, reported = sign(p2$mean) * sqrt(p2$F), reported_n = n2,
                    note = "Student's summary only: raw data not in the repository, so not re-run"))
}
