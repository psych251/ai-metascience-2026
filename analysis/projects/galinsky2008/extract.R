# Conformity index, low minus high power, from the two compared conditions (rule 2).
extract <- function(e) {
  o <- e$original
  row <- function(s, d) {
    x <- d$analysed; lo <- x$conformity[x$condition == "Low power"]; hi <- x$conformity[x$condition == "High power"]
    r <- e$diff_ci(e$condition_means(d))
    two_group_row(s, mean(lo), sd(lo), length(lo), mean(hi), sd(hi), length(hi),
                  check = unname(t.test(lo, hi, var.equal = TRUE)$statistic), reported = -r$statistic, reported_n = r$N)
  }
  bind_rows(two_group_row("original", o$mean[2], o$sd[2], o$n[2], o$mean[1], o$sd[1], o$n[1],
                          note = "Published t(38) = 2.00 pools four conditions"),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
