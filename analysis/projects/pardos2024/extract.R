# Learning gain in percentage points, AI hints minus control (AI is Gemini in Phase 2).
extract <- function(e) {
  row <- function(s, d, ai) {
    g <- function(k) d$keep$gain[d$keep$condition %in% k]; a <- g(ai); c0 <- g("Control"); r <- e$key_effect(d$keep, ai = ai)
    two_group_row(s, mean(a), sd(a), length(a), mean(c0), sd(c0), length(c0), check = mean(a) - mean(c0),
                  reported = r$estimate, reported_n = length(a) + length(c0),
                  note = "check compares the mean difference; the student's test pools error over three arms")
  }
  bind_rows(two_group_row("original", 18.83, 28.11, 23, -7.56, 33.99, 22),
            row("phase1", e$phase1, "ChatGPT"), row("phase2", e$phase2, "Gemini"))
}
