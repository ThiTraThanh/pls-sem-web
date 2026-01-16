# library(readr)
# library(readxl)
# library(here)
validate_uploaded_file <- function(req) {

  if (is.null(req$files) || is.null(req$files$data)) {
    stop("No data file uploaded")
  }

  file <- req$files$data

  if (is.null(file$datapath) || is.null(file$name)) {
    stop("Invalid uploaded file")
  }

  file
}

read_uploaded_file <- function(path, filename) {

  if (tolower(ext) == "csv") {
    readr::read_csv(path, show_col_types = FALSE)

  } else if (tolower(ext) %in% c("xls", "xlsx")) {
    readxl::read_excel(path)

  } else {
    stop("Unsupported file format")
  }
}