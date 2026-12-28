# One row of the effects file: a key effect for one study (original, phase1 or phase2).
# stat:   text in the format do_parsing() reads, or NULL with b and se on the log-odds scale (logit)
# est/se: the key effect and its SE in original units, positive in the original's direction
# reported/reported_n: the statistic and N the student's own code gives (same scale as `check`)
hedges_j <- function(df) 1 - 3 / (4 * df - 1)

effect_row <- function(study, n, design, est, se, stat = NULL, logit = FALSE, df = NULL,
                       d = NULL, d_se = NULL, p = NA_real_, check = NA_real_,
                       reported = NA_real_, reported_n = NA_real_, note = "") {
  if (is.null(df)) df <- if (design == "within") n - 1 else n - 2
  if (!is.null(stat)) {
    x <- do_parsing(gsub(" ", "", stat), design, n)
    d <- sign(est) * abs(as.numeric(x$d_calc)); d_se <- as.numeric(x$d_calc_se)
  } else if (logit) {
    d <- est * sqrt(3) / pi; d_se <- se * sqrt(3) / pi
  }
  stopifnot(length(d) == 1, is.finite(d))
  tibble::tibble(study, n, design, stat = stat %||% if (logit) sprintf("b=%.4f (%.4f)", est, se) else "beta",
                 est, se, d = d * hedges_j(df), d_se = d_se * hedges_j(df), p,
                 check, reported, reported_n, note)
}
fmt_t    <- function(t, df) sprintf("t(%.0f)=%.6f", df, t)
fmt_msd2 <- function(m1, s1, m2, s2) sprintf("MSD2:m1=%.6f(%.6f),m2=%.6f(%.6f)", m1, s1, m2, s2)

# Paired or one-sample t test on difference scores (already in the original's direction).
diff_row <- function(study, x, ...) {
  x <- x[!is.na(x)]; n <- length(x); se <- sd(x) / sqrt(n); t <- mean(x) / se
  effect_row(study, n, "within", mean(x), se, stat = fmt_t(t, n - 1), p = 2 * pt(-abs(t), n - 1), check = t, ...)
}
# Two independent groups from summary statistics; group 1 minus group 2.
two_group_row <- function(study, m1, s1, n1, m2, s2, n2, ...) {
  sp <- sqrt(((n1 - 1) * s1^2 + (n2 - 1) * s2^2) / (n1 + n2 - 2)); se <- sp * sqrt(1 / n1 + 1 / n2)
  t <- (m1 - m2) / se
  effect_row(study, n1 + n2, "between", m1 - m2, se, stat = fmt_msd2(m1, s1, m2, s2),
             p = 2 * pt(-abs(t), n1 + n2 - 2), ...)
}
