# Percentage of risky choices after rare minus common sequences. d_z from participants' differences;
# p from the registered Wilcoxon test. Phase 2 uses the preregistered exclusions only: the
# student's headline drops one more participant (their Deviations section).
extract <- function(e) {
  row <- function(s, d, r, note = "") {
    x <- d$trials[d$trials$task %in% "choice" & d$trials$participant_id %in% d$keep$participant_id, ]
    rare <- as.logical(x$rare); y <- as.numeric(x$chose_risky)
    a <- tapply(y[rare], x$participant_id[rare], mean); b <- tapply(y[!rare], x$participant_id[!rare], mean)
    z <- round(100 * (a - b[names(a)]), 8); out <- diff_row(s, z, reported = r$estimate / r$sem, reported_n = r$N, note = note)
    out$p <- suppressWarnings(wilcox.test(z, exact = FALSE)$p.value); out
  }
  p2 <- e$phase2; p2$keep <- p2$keep_preregistered
  bind_rows(effect_row("original", 200, "within", 4.03, 1.06, stat = fmt_t(4.03 / 1.06, 199)),
            row("phase1", e$phase1, e$p1_effect),
            row("phase2", p2, e$p2_effect, "Preregistered exclusions; the student's headline drops one more participant"))
}
