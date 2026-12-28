# Probability of parsing at community transitions minus elsewhere, all trials, paired t.
extract <- function(e) {
  row <- function(s, d) {
    x <- d$trials[d$trials$task %in% "parsing" & d$trials$participant_id %in% d$keep$participant_id, ]
    lg <- function(v) as.logical(v); at <- lg(x$community_change) & x$prev_run >= 4; other <- !lg(x$community_change)
    p <- function(i) tapply(lg(x$parsed)[which(i)], x$participant_id[which(i)], mean)
    a <- p(at); b <- p(other); r <- e$key_test(d)
    diff_row(s, a - b[names(a)], reported = r$t, reported_n = r$N)
  }
  bind_rows(effect_row("original", 10, "within", 0.320 - 0.167, (0.320 - 0.167) / 2.30, stat = "t(9)=2.30", note = "Raw means read from Fig. 2b by the student"),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
