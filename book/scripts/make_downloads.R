# Builds one standalone, downloadable R script per chapter (book/downloads/)
# and makes sure every chapter ends with the standard "Reproduce this chapter"
# section linking to it. Idempotent; run from the repo root:
#
#   Rscript book/scripts/make_downloads.R
#
# Re-run it after editing any chapter, then render the book. The script is the
# chapter itself: knitr::purl(documentation = 2) turns the prose into comment
# blocks and keeps every chunk, in order, so the reader gets the full
# explanation and the code step by step.

stopifnot(file.exists("book/_quarto.yml"))
site <- "https://ederdbs.github.io/QG"
raw  <- "https://raw.githubusercontent.com/Ederdbs/QG/main/book"
marker <- "<!-- reproduce-chapter -->"
base_pkgs <- rownames(utils::installed.packages(priority = "base"))

# Suggests reached through hybdiv itself (optimal_contributions() -> quadprog,
# sel_exact() -> highs, ...): read the function definitions of R/ without
# evaluating them, record which Suggests each uses as pkg::, close over the
# calls between package functions, and look up the functions a script calls.
sugg <- trimws(sub("\\(.*", "", strsplit(read.dcf("DESCRIPTION", "Suggests"), ",")[[1]]))
defs <- unlist(lapply(list.files("R", "\\.R$", full.names = TRUE), function(f)
  Filter(function(e) is.call(e) && as.character(e[[1]]) %in% c("<-", "=") &&
           is.call(e[[3]]) && identical(e[[3]][[1]], as.name("function")),
         as.list(parse(f, keep.source = FALSE)))))
syms <- stats::setNames(lapply(defs, function(e) all.names(e[[3]])),
                        vapply(defs, function(e) as.character(e[[2]]), ""))
fn_pkgs <- lapply(syms, intersect, sugg)
repeat {
  nxt <- lapply(names(syms), function(fn)
    unique(c(fn_pkgs[[fn]], unlist(fn_pkgs[intersect(syms[[fn]], names(syms))]))))
  names(nxt) <- names(syms)
  if (identical(nxt, fn_pkgs)) break
  fn_pkgs <- nxt
}
suggests_via_hybdiv <- function(code) {
  pd <- utils::getParseData(parse(text = code, keep.source = TRUE))
  called <- unique(pd[["text"]][pd[["token"]] == "SYMBOL_FUNCTION_CALL"])
  unique(unlist(fn_pkgs[intersect(called, names(fn_pkgs))]))
}
stopifnot(identical(suggests_via_hybdiv("optimal_contributions(f)"), "quadprog"),
          length(suggests_via_hybdiv("x <- 'optimal_contributions(f)'")) == 0)

# Chapters and appendices that carry code (index and references do not).
yml <- readLines("book/_quarto.yml")
qmd <- unique(sub("^\\s*- ", "", grep("^\\s*- .*\\.qmd$", yml, value = TRUE)))
qmd <- setdiff(qmd, c("index.qmd", "99-references.qmd"))

# Setup block: _common.R from set.seed() on, with the two cache helpers
# replaced by versions that download the cached artefact when it is missing.
common <- readLines("book/_common.R")
body <- common[seq(grep("^set.seed", common), length(common))]
body <- body[!grepl("^book_(data|fig)\\s+<-", body)]
fetch <- sprintf(c(
  "# Cached artefacts (expensive sweeps) are fetched from the repository on first use.",
  ".book_get <- function(dir, ...) {",
  "  f <- file.path(dir, ...)",
  "  if (!file.exists(f)) {",
  "    dir.create(dirname(f), showWarnings = FALSE, recursive = TRUE)",
  "    utils::download.file(paste0('%s/', f), f, quiet = TRUE, mode = 'wb')",
  "  }",
  "  f",
  "}",
  "book_data <- function(...) .book_get('data', ...)",
  "book_fig  <- function(...) .book_get('figs', ...)"), raw)

for (f in qmd) {
  id  <- sub("\\.qmd$", "", f)
  txt <- readLines(file.path("book", f))
  txt <- txt[seq_len(if (any(txt == marker)) which(txt == marker)[1] - 1 else length(txt))]
  while (length(txt) && !nzchar(txt[length(txt)])) txt <- txt[-length(txt)]

  # 1. standalone script from the chapter body
  tmp <- tempfile(fileext = ".qmd"); writeLines(txt, tmp)
  out <- tempfile(fileext = ".R")
  knitr::purl(tmp, out, documentation = 2, quiet = TRUE)
  r <- readLines(out)
  i <- grep('source("_common.R")', r, fixed = TRUE)[1]
  j <- max(grep("^## -----", r[seq_len(i)]))   # the whole setup chunk goes
  # chunks that print a package source file (#| file:) have no body here
  r[which(r == "# NA")] <- "# (the book prints a package source file here; see the function in R/)"
  # packages the script calls itself (pkg:: or library(pkg)), beyond base R and
  # hybdiv, plus the Suggests the hybdiv functions it calls need
  code <- c(r[!grepl("^\\s*#", r)], body)
  used <- sub("^library\\(|::$", "", unlist(regmatches(code,
            gregexpr("[A-Za-z][A-Za-z0-9.]*::|library\\([A-Za-z][A-Za-z0-9.]*", code))))
  extra <- sort(setdiff(c(used, suggests_via_hybdiv(r)), c("hybdiv", base_pkgs)))
  hdr <- c(
    sprintf("# %s -- standalone script of the chapter %s", id, f),
    sprintf("# Book: %s/%s.html", site, id),
    "#",
    "# Reproduces every analysis of the chapter, in order; the chapter text is kept",
    "# as comments (#') so the script reads as the chapter does.",
    "#",
    "# Requirements: R >= 4.1 and the 'hybdiv' package (this repository's root):",
    "#   install.packages('remotes'); remotes::install_github('Ederdbs/QG')",
    if (length(extra))
      sprintf("# It also calls %s: install.packages(c(%s))",
              paste0("'", extra, "'", collapse = ", "),
              paste0("'", extra, "'", collapse = ", ")),
    "# Run it top to bottom in an empty working directory.",
    "",
    "library(hybdiv)", body, "", fetch)
  r <- append(r[-(j:i)], hdr, after = j - 1)
  writeLines(r, file.path("book/downloads", paste0(id, ".R")))

  # 2. standard footer, appended once
  foot <- c(
    "", marker, "",
    "## Reproduce this chapter {.unnumbered}", "",
    sprintf("All the code of this chapter, in order and with the explanation kept as comments, is one script: [**%s.R**](%s/downloads/%s.R){download=\"%s.R\"}.",
            id, site, id, id),
    "Download it, install `hybdiv`, and run it top to bottom in an empty directory; cached results are fetched on first use.")
  writeLines(c(txt, foot), file.path("book", f))
  message("ok ", id)
}
