message("*** find_files() ...")


pn <- startup:::find_rprofile()
print(pn)

pn <- startup:::find_rprofile(all = TRUE)
print(pn)

pn <- startup:::find_renviron()
print(pn)

pn <- startup:::find_renviron(all = TRUE)
print(pn)

pn <- startup:::find_rprofile_d()
print(pn)

pn <- startup:::find_rprofile_d(all = TRUE)
print(pn)

pn <- startup:::find_rprofile_d(sibling = TRUE, all = TRUE)
print(pn)

pn <- startup:::find_renviron_d()
print(pn)

pn <- startup:::find_renviron_d(all = TRUE)
print(pn)

pn <- startup:::find_renviron_d(sibling = TRUE, all = TRUE)
print(pn)

path <- system.file(package = "startup")
paths <- file.path(path, c(".Renviron.d", ".Rprofile.d"))
pn <- startup:::list_d_files(paths = paths)
print(pn)

## Version-control directories and files should be ignored
td <- tempfile("vcs-test-")
dir.create(file.path(td, ".git", "objects"), recursive = TRUE)
dir.create(file.path(td, ".hg"), recursive = TRUE)
dir.create(file.path(td, ".svn"), recursive = TRUE)
file.create(file.path(td, ".git", "HEAD"))
file.create(file.path(td, ".git", "objects", "dummy"))
file.create(file.path(td, ".gitignore"))
file.create(file.path(td, ".hg", "dirstate"))
file.create(file.path(td, ".svn", "entries"))
file.create(file.path(td, "keep.R"))
pn <- startup:::list_d_files(paths = td)
print(pn)
stopifnot(identical(basename(pn), "keep.R"))
unlink(td, recursive = TRUE)

## macOS AppleDouble files (._*) with siblings should be ignored,
## but regular files containing '._' in the middle should be kept
td <- tempfile("appledouble-test-")
dir.create(td, recursive = TRUE)
file.create(file.path(td, "keep.R"))
file.create(file.path(td, "._keep.R"))
file.create(file.path(td, "foo._bar.R"))
pn <- startup:::list_d_files(paths = td)
print(pn)
stopifnot(identical(sort(basename(pn)), c("foo._bar.R", "keep.R")))
unlink(td, recursive = TRUE)

message("*** find_files() ... DONE")
