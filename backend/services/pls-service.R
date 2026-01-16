library(seminr)
# library(here)

source("../core/model_builder.R")
source("../core/pls_core.R")
source("../core/bootstrap_core.R")
# source(here::here("core", "model_builder.R"))
# source(here::here("core", "pls_core.R"))
# source(here::here("core", "bootstrap_core.R"))
source("file_service.R")

run_pls_pipeline <- function(data_file, config) {

  df <- load_dataset(data_file)

  measurement_model <- build_measurement_model(
    config$latent_config
  )

  structural_model <- build_structural_model(
    config$paths
  )

  pls <- run_pls_sem(df, measurement_model, structural_model)

  if (config$mode == "part") {
    return(list(
      stage = "pls",
      result = pls$summary
    ))
  }

  if (config$mode == "all") {
    boot <- run_bootstrap(pls$model)
    return(list(
      stage = "full",
      pls = pls$summary,
      bootstrap = boot
    ))
  }
}
