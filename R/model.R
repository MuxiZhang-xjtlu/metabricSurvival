#' Load the trained Random Forest model (internal)
#'
#' @return A caret::train model object.
#' @keywords internal
load_rf_model <- function() {
  model_path <- system.file("extdata", "rf_model.rds", package = "metabricSurvival")
  if (model_path == "") {
    stop("Cannot find rf_model.rds inside the package. Please reinstall the package.")
  }
  readRDS(model_path)
}
