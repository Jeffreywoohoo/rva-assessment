# load_ae_data.R - Question 2
# Loads the ADAE dataset from input_data/.

#' Load the ADAE dataset from input_data/
#'
#' Returns all records without filtering, allowing the caller to apply any
#' required filters (e.g. TRTEMFL, SAFFL) downstream.
#'
#' @return A data frame containing all ADAE records.
load_ae_data <- function() {
  readRDS(file.path("input_data", "adae.rds"))
}
