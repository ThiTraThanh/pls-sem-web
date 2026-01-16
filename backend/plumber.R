# library(plumber)
# source("file_utils.R")

# #* Upload data & get indicators
# #* @post /upload
# #* @serializer json
# function(req) {
#   file <- req$files$data
#   df <- read_uploaded_file(file$datapath, file$name)

#   list(
#     indicators = get_indicator_names(df),
#     n_rows = nrow(df),
#     n_cols = ncol(df)
#   )
# }
# source("pls_core.R")
# source("model_builder.R")
# source("file_utils.R")

# #* Run PLS-SEM
# #* @post /run
# #* @serializer json
# function(req) {

#   df <- read_uploaded_file(
#     req$files$data$datapath,
#     req$files$data$name
#   )

#   body <- jsonlite::fromJSON(req$postBody)

#   mm <- build_measurement_model(body$latent_config)
#   sm <- build_structural_model(body$paths)

#   pls_result <- run_pls_sem(df, mm, sm)

#   if (body$mode == "part") {
#     return(list(
#       stage = "pls",
#       result = pls_result$summary
#     ))
#   }

#   if (body$mode == "all") {
#     boot <- run_bootstrap(pls_result$model)
#     return(list(
#       stage = "full",
#       pls = pls_result$summary,
#       bootstrap = boot
#     ))
#   }
# }
# library(plumber)

# pr <- plumb("api/upload.R")
# pr$mount(plumb("api/run.R"))

# pr$run(
#   host = "0.0.0.0",
#   port = 8000
# )

library(plumber)
# library(here)
# setwd(here::here("backend"))
# luôn set WD = thư mục chứa plumber.R

pr <- plumb("backend/api/upload.R")
# pr$register(plumb("backend/api/run.R"))

# pr <- plumb()

# pr$mount("/", plumb("api/upload.R"))
# pr$mount("/", plumb("api/run.R"))

pr$run(
  host = "0.0.0.0",
  port = 8000
)