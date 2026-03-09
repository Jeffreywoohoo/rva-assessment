# save_chart_png.R - Question 2
# Saves a ggplot2 chart object to a PNG file.

#' Save a ggplot2 chart to a PNG file
#'
#' @param chart A \code{ggplot2} object.
#' @param output_path Character. Destination file path, e.g.
#'   \code{"output_data/q2_ae_severity_chart.png"}.
#' @param width Numeric. Plot width in inches. Default \code{12}.
#' @param height Numeric. Plot height in inches. Default \code{8}.
#' @param dpi Numeric. Output resolution in dots per inch. Default \code{300}.
#'
#' @return Invisibly returns \code{output_path}.
save_chart_png <- function(chart, output_path, width = 12, height = 8, dpi = 300) {
  ggplot2::ggsave(filename = output_path, plot = chart, width = width, height = height, dpi = dpi)
  message("Saved: ", output_path)
  invisible(output_path)
}
