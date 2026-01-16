library(plumber)
source("../utils/file_utils.R")

#* Upload dataset & extract indicators
#* @post /upload
#* @serializer json
# function(req, res) {

#   tryCatch({

#     file <- validate_uploaded_file(req)
#     df <- read_uploaded_file(file$datapath, file$name)

#     list(
#       success = TRUE,
#       indicators = colnames(df),
#       n_rows = nrow(df),
#       n_cols = ncol(df)
#     )

#   }, error = function(e) {

#     res$status <- 400
#     list(
#       success = FALSE,
#       message = e$message
#     )
#   })
# }
# api/upload.R
#* @post /upload
#* @serializer json
function(req) {

  if (is.null(req$files$data)) {
    return(list(error = "No file uploaded"))
  }

  df <- read_uploaded_file(
    req$files$data$datapath,
    req$files$data$name
  )

  indicators <- colnames(df)

  latent_suggestion <- split(
    indicators,
    gsub("[0-9]+$", "", indicators)
  )

  latent_suggestion <- lapply(names(latent_suggestion), function(name) {
    list(
      name = name,
      indicators = latent_suggestion[[name]]
    )
  })

  list(
    indicators = indicators,
    latent_suggestion = latent_suggestion
  )
}

