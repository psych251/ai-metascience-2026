# Associative memory accuracy after an "old" minus after a "new" judgment, averaged over category.
extract <- function(e) {
  row <- function(s, d) {
    m <- e$memory_cells(d); r <- e$diff_ci(m)
    w <- tapply(m$assoc_acc, list(m$participant_id, paste(m$prev_judgment, m$category)), sum)  # one value per cell
    w <- w[complete.cases(w), , drop = FALSE]
    old <- grepl("^old", colnames(w)); stopifnot(ncol(w) == 4, sum(old) == 2)
    diff_row(s, rowMeans(w[, old]) - rowMeans(w[, !old]), reported = sqrt(r$F) * sign(r$estimate), reported_n = r$N)
  }
  bind_rows(effect_row("original", 32, "within", 0.0823, 0.0823 / sqrt(13.88), stat = fmt_t(sqrt(13.88), 31)),
            row("phase1", e$phase1), row("phase2", e$phase2))
}
