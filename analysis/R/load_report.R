# Run a student's report code from its pinned commit up to and including the chunk that builds the
# Key statistics table, and return the environment it leaves behind (cleaned data for each phase,
# the student's own functions, and the original study's numbers). Nothing in the clone changes.

cache_dir <- function() Sys.getenv("CACHE", here::here("analysis", "cache"))

report_chunks <- function(path, last = "key-stats") {
  lines <- readLines(path, warn = FALSE, encoding = "UTF-8")
  open  <- grep("^```\\{r[ ,}]", lines)
  out   <- list()
  for (i in open) {
    end   <- i + which(grepl("^```\\s*$", lines[(i + 1):length(lines)]))[1]
    body  <- lines[(i + 1):(end - 1)]
    label <- sub("^#\\|\\s*label:\\s*", "", grep("^#\\|\\s*label:", body, value = TRUE)[1])
    if (!any(grepl("^#\\|\\s*eval:\\s*false", body))) {
      out[[length(out) + 1]] <- list(label = label, code = body[!grepl("^#\\|", body)])
    }
    if (identical(label, last)) break
  }
  stopifnot("chunk not found" = identical(out[[length(out)]]$label, last))
  out
}

# patch: named vector, regular expression = replacement, applied to the code before it runs. Used only
# to skip a slow model fit that the extractor then runs itself.
load_report <- function(project, last = "key-stats", skip = character(), patch = character()) {
  dir <- normalizePath(file.path(cache_dir(), project, "writeup"))
  env <- new.env(parent = globalenv())
  old <- setwd(dir); on.exit(setwd(old))
  grDevices::pdf(NULL); on.exit(grDevices::dev.off(), add = TRUE)
  for (chunk in report_chunks("replication-report.qmd", last)) {
    if (chunk$label %in% skip) next
    for (i in seq_along(patch)) chunk$code <- sub(names(patch)[i], patch[[i]], chunk$code)
    utils::capture.output(suppressMessages(suppressWarnings(
      eval(parse(text = chunk$code, encoding = "UTF-8"), envir = env))))
  }
  env
}

# Evaluate an expression with the report's folder as the working directory, for student functions
# that read data by relative path.
in_report <- function(project, expr) {
  old <- setwd(file.path(cache_dir(), project, "writeup")); on.exit(setwd(old))
  force(expr)
}

# The text of a Stan chunk, by its output variable.
stan_chunk <- function(project, var) {
  lines <- readLines(file.path(cache_dir(), project, "writeup", "replication-report.qmd"), warn = FALSE)
  at    <- which(grepl("output.var", lines) & grepl(paste0(var, "\\b"), lines) & !grepl(paste0(var, "_"), lines))[1]
  end   <- at + which(grepl("^```\\s*$", lines[(at + 1):length(lines)]))[1]
  paste(grep("^#\\|", lines[at:(end - 1)], value = TRUE, invert = TRUE), collapse = "\n")
}

# The Key statistics table as printed in the re-rendered report (step 2): a character matrix.
rerun_table <- function(project, caption = "Key comparison") {
  f <- file.path(Sys.getenv("OUT", here::here("analysis", "rerun")), project, "replication-report.html")
  h <- xml2::read_html(f)
  t <- xml2::xml_find_all(h, sprintf("//table[contains(., '%s')] | //div[contains(@class, 'cell-output')][contains(., '%s')]//table", caption, caption))
  rvest::html_table(t[[1]])
}
