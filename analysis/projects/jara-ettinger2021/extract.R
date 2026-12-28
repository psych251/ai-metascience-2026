# Per-participant correlation of belief judgments with the theory-of-mind minus the deductive model.
extract <- function(e) {
  m <- e$model_predictions
  score <- function(d) {
    key <- function(v) setNames(split(m[m$variable == v, ], m$TrialId[m$variable == v]), NULL) |> bind_rows()
    mx <- key("cg_x"); my <- key("cg_y"); t <- d$trials[d$trials$task %in% "trial", ]
    sapply(d$keep$participant_id, function(id) {
      x <- t[t$participant_id == id, ]
      resp <- c(x$cg_x, x$cg_y)
      cr <- function(col) suppressWarnings(cor(resp, c(mx[[col]][match(x$trial_id, mx$TrialId)], my[[col]][match(x$trial_id, my$TrialId)]), use = "complete.obs"))
      cr("ToM") - cr("Deductive")
    })
  }
  row <- function(s, d) { r <- e$paired_test(e$participant_scores(d)); diff_row(s, score(d), reported = r$statistic, reported_n = r$N) }
  bind_rows(effect_row("original", 60, "within", 0.24, 0.24 / 5.43, stat = "t(59)=5.43"),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
