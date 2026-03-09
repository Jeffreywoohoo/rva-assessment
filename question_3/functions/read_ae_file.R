# read_ae_file.R - Question 3
# Reads an uploaded ADAE file (CSV or RDS) and validates required columns.

#' Read an uploaded ADAE file and validate its structure
#'
#' Supports \code{.rds} and \code{.csv} file formats. Validates that all
#' columns required for the Shiny chart are present before returning the data.
#'
#' @param file_path Character. Temporary file path provided by Shiny's
#'   \code{fileInput} (i.e. \code{input$upload$datapath}).
#' @param file_name Character. Original file name provided by Shiny's
#'   \code{fileInput} (i.e. \code{input$upload$name}). Used to infer file type.
#'
#' @return A data frame containing the uploaded ADAE records.
#' @note Throws an error (caught by \code{tryCatch} in the server) if the file
#'   type is unsupported or required columns are missing.
read_ae_file <- function(file_path, file_name) {
  file_ext <- tolower(tools::file_ext(file_name))

  ae_data <- if (file_ext == "rds") {
    readRDS(file_path)
  } else if (file_ext == "csv") {
    read.csv(file_path, stringsAsFactors = FALSE)
  } else {
    stop("Unsupported file type '", file_ext, "'. Please upload a .csv or .rds file.")
  }

  # Validate that all columns required for charting are present
  required_cols <- c("USUBJID", "AESOC", "AESEV", "ACTARM")
  missing_cols  <- setdiff(required_cols, names(ae_data))

  if (length(missing_cols) > 0) {
    stop(
      "Uploaded file is missing required column(s): ",
      paste(missing_cols, collapse = ", ")
    )
  }

  ae_data
}
