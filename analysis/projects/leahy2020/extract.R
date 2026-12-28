# Fixation, control (self-generated) minus provided example: main effect in the 2 x 2 (type II).
extract <- function(e) {
  row <- function(s, d) {
    x <- d$scores; a <- car::Anova(lm(score ~ condition * problem, x), type = 2); r <- e$key_stats(d)
    g <- e$group_summary(x); est <- g$mean[g$condition == "control"] - g$mean[g$condition == "example"]
    F <- a["condition", "F value"]; df <- a["Residuals", "Df"]; t <- sign(est) * sqrt(F)
    effect_row(s, nrow(x), "between", est, abs(est / t), stat = fmt_t(t, df), df = df, p = a["condition", "Pr(>F)"],
               check = F, reported = r$F, reported_n = r$N,
               note = if (s == "phase2") "Similarity rated 1-5; yes/no in Phase 1 and the original" else "")
  }
  bind_rows(effect_row("original", 166, "between", 0.08, 0.08 / sqrt(4.4), stat = fmt_t(sqrt(4.4), 165), df = 165),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
