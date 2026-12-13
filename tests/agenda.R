message("*** agenda (get_startup_time() with POSIXct option) ...")

t_expected <- as.POSIXct("2020-06-15 10:30:00", tz = "UTC")
oopts <- options(startup.time = t_expected)
t_actual <- startup:::get_startup_time()
options(oopts)
stopifnot(identical(t_actual, t_expected))

## Reset cached startup time before next test
env <- environment(startup:::get_startup_time)
env[["now"]] <- NULL

message("*** agenda (get_startup_time() with POSIXct option) ... DONE")


message("*** agenda (when=weekly / when=fortnightly) ...")

## Set startup time to Monday 2023-01-02 (ISO week 2023-W01)
Sys.setenv(R_STARTUP_TIME = "2023-01-02 12:00:00")

tf <- tempfile(fileext = ".R")
writeLines("# test", tf)

for (when in c("weekly", "fortnightly")) {
  when_file <- structure(tf, when = when)

  ## Previous day: Sunday 2023-01-01 (ISO week 2022-W52) -> NOT done
  Sys.setFileTime(tf, as.POSIXct("2023-01-01 12:00:00"))
  done <- startup:::is_when_file_done(when_file)
  stopifnot(identical(as.logical(done), FALSE))

  ## Same day earlier: Monday 2023-01-02 (ISO week 2023-W01) -> done
  Sys.setFileTime(tf, as.POSIXct("2023-01-02 08:00:00"))
  done <- startup:::is_when_file_done(when_file)
  stopifnot(identical(as.logical(done), TRUE))
}

unlink(tf)

message("*** agenda (when=weekly / when=fortnightly) ... DONE")
