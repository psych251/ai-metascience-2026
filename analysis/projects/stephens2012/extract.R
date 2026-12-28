# Social class x letter interaction on anagrams solved, ANCOVA with race and GPA.
extract <- function(e) {
  row <- function(s, d, r) {
    x <- d$keep; x$a <- ifelse(x$social_class == "first-gen", .5, -.5); x$b <- ifelse(x$condition == "interdependent", .5, -.5)
    m <- lm(anagrams_solved ~ a * b + race_white + hs_gpa, x); k <- summary(m)$coefficients["a:b", ]
    effect_row(s, nrow(x), "between", k[[1]], k[[2]], stat = fmt_t(k[[3]], df.residual(m)), df = df.residual(m), p = k[[4]],
               check = k[[3]]^2, reported = r$F, reported_n = r$N,
               note = if (s == "phase2") "New anagrams, 5 minutes (Phase 1: 10 minutes)" else "Only 3 of 33 are first-generation: SE understated. Collection continued past the registered stop date")
  }
  bind_rows(effect_row("original", 88, "between", 2.8, 2.8 / sqrt(4.7), stat = fmt_t(sqrt(4.7), 82), df = 82),
            row("phase1", e$phase1, e$res1), row("phase2", e$phase2, e$res2))
}
