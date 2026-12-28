# Perceived contribution to diversity, identity salient minus control, one-way ANOVA.
# Phase 1 uses only the preregistered exclusions; the student's headline also drops two people
# by an eligibility rule added after registration (their Deviations section).
extract <- function(e) {
  row <- function(s, d, r, note = "") {
    x <- d$keep[!is.na(d$keep$diversity), ]; a <- summary(aov(diversity ~ assigned, x))[[1]]
    est <- mean(x$diversity[x$assigned != "Control"]) - mean(x$diversity[x$assigned == "Control"])
    F <- a[1, "F value"]; df <- a[2, "Df"]; t <- sign(est) * sqrt(F)
    effect_row(s, nrow(x), "between", est, est / t, stat = fmt_t(t, df), df = df, p = a[1, "Pr(>F)"],
               check = F, reported = r$F, reported_n = r$N, note = note)
  }
  rep <- function(d) e$diff_ci(e$condition_summary(d))
  prereg <- in_report("sarmien22026", e$read_phase(e$phase1_file, eligibility = FALSE))
  bind_rows(effect_row("original", 105, "between", 4.38 - 3.91, (4.38 - 3.91) / sqrt(4.25), stat = fmt_t(sqrt(4.25), 103)),
            row("phase1", prereg, rep(e$phase1), "Preregistered exclusions; the student's headline applies a post hoc eligibility rule"),
            row("phase2", e$phase2, rep(e$phase2)))
}
