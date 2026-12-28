# Affiliation with the mirror minus the inverse chatbot, paired t.
extract <- function(e) {
  row <- function(s, d) { r <- e$paired_stats(d); diff_row(s, d$keep$mirror - d$keep$inverse, reported = r$t, reported_n = r$N) }
  bind_rows(effect_row("original", 100, "within", 5.66, NA, stat = "t(99)=5.66", note = "est holds t: no means reported"),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
