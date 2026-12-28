# Feeling heard, human minus AI label, AI-written responses only (rule 2).
extract <- function(e) {
  o <- e$original
  row <- function(s, d) {
    x <- d$scores; h <- na.omit(x$feeling_heard[x$condition == "human"]); a <- na.omit(x$feeling_heard[x$condition == "ai"])
    r <- e$diff_ci(e$label_summary(d))
    two_group_row(s, mean(h), sd(h), length(h), mean(a), sd(a), length(a),
                  check = unname(t.test(h, a)$statistic), reported = -r$statistic, reported_n = r$N)
  }
  bind_rows(two_group_row("original", 6.12, .97, 110, 5.41, 1.33, 124, note = "Published t(451) = 4.00 pools four cells"),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
