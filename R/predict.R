#' Predict survival status (Living/Deceased) using METABRIC Random Forest model
#'
#' @param newdata A data.frame of patient features. Column names can be in any order.
#'   Extra columns are ignored; missing columns will be filled with NA (or 0 for *_mut).
#' @param type Output type: "class" returns Living/Deceased, "prob" returns probability of Living.
#'
#' @return If type="class", a factor with levels c("Deceased","Living").
#'   If type="prob", a numeric vector giving P(Living).
#' @export
predict_survival <- function(newdata, type = c("class", "prob")) {
  type <- match.arg(type)
  if (!is.data.frame(newdata)) stop("newdata must be a data.frame.")

  model <- load_rf_model()

  # feature names used during training
  req_names <- model$finalModel$forest$independent.variable.names
  if (is.null(req_names) || length(req_names) == 0) {
    stop("Cannot extract required feature names from the model.")
  }

  x <- newdata

  # drop label if user accidentally provides it
  if ("overall_survival" %in% names(x)) x$overall_survival <- NULL

  # add missing features
  miss <- setdiff(req_names, names(x))
  if (length(miss) > 0) {
    for (cc in miss) {
      if (grepl("_mut$", cc)) x[[cc]] <- 0 else x[[cc]] <- NA
    }
  }

  # keep only required features & reorder
  x <- x[, req_names, drop = FALSE]

  # convert character to factor (basic safety)
  char_cols <- vapply(x, is.character, logical(1))
  x[char_cols] <- lapply(x[char_cols], as.factor)

  if (type == "prob") {
    p <- predict(model, newdata = x, type = "prob")[, "Living"]
    return(as.numeric(p))
  } else {
    cls <- predict(model, newdata = x, type = "raw")
    return(cls)
  }
}
