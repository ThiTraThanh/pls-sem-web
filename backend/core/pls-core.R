library(seminr)
library(dplyr)

run_pls_sem <- function(df, mm, sm) {

  pls_model <- estimate_pls(
    data = df,
    measurement_model = mm,
    structural_model = sm
    # inner_weights = path_weighting
  )

  summary_pls <- summary(pls_model)

  result <- list(
    loadings = round(as.matrix(summary_pls$loadings), 3),
    reliability = round(as.matrix(summary_pls$reliability), 3),
    htmt = round(as.matrix(summary_pls$validity$htmt), 3),
    vif = lapply(summary_pls$vif_antecedents, function(x) round(x, 3)),
    paths = round(as.matrix(summary_pls$paths), 3),
    fSquare = round(as.matrix(summary_pls$fSquare), 3),
    r2 = round(as.matrix(summary_pls$r_squared), 3)
  )

  list(
    model = pls_model,
    summary = result
  )
}

