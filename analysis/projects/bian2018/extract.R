# Women referred, effort minus brilliance condition, Bayesian multilevel logistic regression.
# The original's published model has a stereotype predictor the replication did not measure, so the
# original data are refit with the replication's model (rule 2). Preregistered sample: `keep`, which
# includes the manipulation check exclusion.
extract <- function(e) {
  fit <- function(x, seed) brms::fixef(brms::brm(y ~ b * f + (1 | id), x, brms::bernoulli(),
    prior = brms::set_prior("normal(0,1)", class = "b"), chains = 4, cores = 4, iter = 5000, warmup = 2500,
    control = list(adapt_delta = .99), seed = seed, refresh = 0, silent = 2))["b", ]
  center <- function(x) { x <- na.omit(x); x$b <- x$b - mean(x$b); x$f <- x$f - mean(x$f); x }
  phase <- function(d) {
    k <- d$keep; t <- d$trials[d$trials$participant_id %in% k$participant_id, ]; g <- k$gender[match(t$participant_id, k$participant_id)]
    center(data.frame(y = as.numeric(t$nominated_woman), b = as.numeric(t$condition == "brilliance"), id = t$participant_id,
                      f = ifelse(startsWith(g, "Woman"), 1, ifelse(startsWith(g, "Man"), 0, NA))))
  }
  row <- function(s, x, seed, note = "") {
    k <- fit(x, seed)
    effect_row(s, length(unique(x$id)), "between", -k[["Estimate"]], (k[["Q97.5"]] - k[["Q2.5"]]) / 3.92, logit = TRUE, check = -k[["Estimate"]], note = note)
  }
  o <- e$orig_raw
  bind_rows(row("original", center(data.frame(y = o$nominated_woman, b = o$brilliance, id = o$subj, f = o$female_c)), 1,
                "Refit without the stereotype predictor; published b = -0.483 [-0.807, -0.165]"),
            row("phase1", phase(e$phase1), 2), row("phase2", phase(e$phase2), 3))
}
