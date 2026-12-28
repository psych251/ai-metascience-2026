# Worry, distress minus normal posts, ordinal logistic regression with the original's covariates.
extract <- function(e) {
  row <- function(s, d) {
    x <- d$keep[, c("worried", "condition", "age", "education_years", "social_media_use", "menopause_stage")] |> na.omit()
    for (v in c("age", "education_years", "social_media_use")) x[[v]] <- as.numeric(scale(x[[v]]))
    x$distress <- as.numeric(x$condition == "distress")
    m <- MASS::polr(factor(worried, ordered = TRUE) ~ distress + age + education_years + social_media_use, x, Hess = TRUE)
    k <- summary(m)$coefficients["distress", ]; r <- e$key_result(d)
    effect_row(s, nrow(x), "between", k[[1]], k[[2]], logit = TRUE, p = 2 * pnorm(-abs(k[[3]])), check = k[[3]], reported = r$z, reported_n = r$N)
  }
  bind_rows(effect_row("original", 489, "between", 0.910, 0.170, logit = TRUE),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
