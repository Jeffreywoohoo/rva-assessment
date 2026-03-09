# save_table_html.R - Question 1
# Saves a gt table object to an HTML file.

library(gt)

#' Save a gt table as an HTML file
#'
#' @param gt_tbl A \code{gt} table object.
#' @param output_path Character. Destination file path, e.g.
#'   \code{"output_data/q1_teae_table.html"}.
#'
#' @return Invisibly returns \code{output_path}.
save_table_html <- function(gt_tbl, output_path) {
  gt::gtsave(gt_tbl, filename = output_path)
  message("Saved: ", output_path)
  invisible(output_path)
}
