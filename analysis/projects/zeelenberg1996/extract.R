# Proportion choosing the risky gamble, risky minus safe feedback, 2 x 2 counts.
extract <- function(e) {
  row <- function(s, x1, n1, x2, n2, ...) {
    p1 <- x1 / n1; p2 <- x2 / n2; q <- suppressWarnings(chisq.test(matrix(c(x1, n1 - x1, x2, n2 - x2), 2), correct = FALSE))
    effect_row(s, n1 + n2, "between", p1 - p2, sqrt(p1 * (1 - p1) / n1 + p2 * (1 - p2) / n2),
               stat = sprintf("prop:%d/%d,%d/%d", x1, n1, x2, n2), p = q$p.value, check = unname(q$statistic), ...)
  }
  ph <- function(s, d) {
    x <- d$trials[d$trials$task %in% "choice" & d$trials$participant_id %in% d$keep$participant_id, ]
    k <- function(cond) c(sum(x$choice[x$condition == cond] == "risky"), sum(x$condition == cond))
    a <- k("risky_feedback"); b <- k("safe_feedback"); r <- e$diff_ci(e$risky_counts(d))
    row(s, a[1], a[2], b[1], b[2], reported = r$statistic, reported_n = r$N)
  }
  bind_rows(row("original", 16L, 26L, 6L, 26L), ph("phase1", e$phase1), ph("phase2", e$phase2))
}
