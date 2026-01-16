library(plumber)
library(jsonlite)
source("../services/pls_service.R")
source("../utils/file_utils.R")

#* Run PLS-SEM
#* @post /run
#* @serializer json
function(req, res) {

  tryCatch({

    file <- validate_uploaded_file(req)
    body <- fromJSON(req$postBody)

    result <- run_pls_pipeline(
      data_file = file,
      config = body
    )

    list(
      success = TRUE,
      data = result
    )

  }, error = function(e) {

    res$status <- 400
    list(
      success = FALSE,
      message = e$message
    )
  })
}
