run_bootstrap <- function(pls_model) {

  boot <- bootstrap_model(
    seminr_model = pls_model,
    nboot = 10000,
    cores = parallel::detectCores(),
    seed = 123
  )

  s <- summary(boot, alpha = 0.05)

  paths_df <- as.data.frame(s$bootstrapped_paths)
  paths_df$p_value <- round(2 * (1 - pnorm(abs(paths_df$`T Stat.`))), 3)

  total_df <- as.data.frame(s$bootstrapped_total_paths)
  total_df$p_value <- round(2 * (1 - pnorm(abs(total_df$`T Stat.`))), 3)

  list(
    path = round(as.matrix(paths_df), 3),
    total = round(as.matrix(total_df), 3)
  )
}