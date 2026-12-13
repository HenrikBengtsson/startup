message("*** warn() ...")

## Direct call (outside source())
w <- tryCatch(startup::warn("hello %s", "world"), warning = identity)
print(w)
stopifnot(
  inherits(w, "warning"),
  identical(conditionMessage(w), "hello world")
)

## Inside source() with keep.source = FALSE and keep.source = TRUE
tf <- tempfile(fileext = ".R")
writeLines('startup::warn("hello %s", "world")', tf)

for (keep_source in c(FALSE, TRUE)) {
  message(sprintf("- source(..., keep.source = %s)", keep_source))
  w <- tryCatch(
    source(tf, local = TRUE, keep.source = keep_source),
    warning = identity
  )
  print(w)
  stopifnot(
    inherits(w, "warning"),
    grepl(tf, conditionMessage(w), fixed = TRUE),
    !grepl("<environment>", conditionMessage(w), fixed = TRUE),
    grepl("hello world", conditionMessage(w), fixed = TRUE)
  )
}

unlink(tf)

message("*** warn() ... DONE")
