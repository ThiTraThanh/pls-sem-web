# source("utils/file_utils.R")
# source(here::here("utils", "file_utils.R"))
source("../utils/file_utils.R")

load_dataset <- function(file) {
  read_uploaded_file(file$datapath, file$name)
}
