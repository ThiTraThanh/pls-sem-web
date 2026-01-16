library(seminr)

# build_measurement_model <- function(latent_config) {
#   constructs_list <- list()

#   for (lv in names(latent_config)) {
#     cfg <- latent_config[[lv]]

#     if (cfg$type == "reflective") {
#       constructs_list[[lv]] <-
#         composite(lv, items(cfg$indicators), weights = mode_A)
#     }

#     if (cfg$type == "formative") {
#       constructs_list[[lv]] <-
#         composite(lv, items(cfg$indicators), weights = mode_B)
#     }
#   }

#   do.call(constructs, constructs_list)
# }
build_measurement_model <- function(latent_config) {

  constructs_list <- lapply(latent_config, function(latent) {

    items <- multi_items(latent$name, latent$indicators)

    if (latent$type == "reflective") {
      composite(latent$name, items, weights = mode_A)
    } else {
      composite(latent$name, items, weights = mode_B)
    }
  })

  do.call(constructs, constructs_list)
}
# build_structural_model <- function(paths_config) {
#   path_list <- lapply(paths_config, function(p) {
#     paths(from = p$from, to = p$to)
#   })

#   do.call(relationships, path_list)
# }

build_structural_model <- function(paths) {

  relations <- split(
    paths$from,
    paths$to
  )

  paths_list <- lapply(names(relations), function(to) {
    paths(from = relations[[to]], to = to)
  })

  do.call(relationships, paths_list)
}