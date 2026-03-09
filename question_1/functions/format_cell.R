# format_cell.R - Question 1
# Formats a subject count and denominator as "n (x.x%)".

#' Format a subject count and denominator as "n (x.x%)"
#'
#' Used to produce the cell values displayed in the TEAE summary table.
#'
#' @param n Integer. Number of subjects with the event.
#' @param denom Integer. Total subjects in the group (denominator).
#'
#' @return Character string formatted as \code{"n (x.x%)"}, e.g. \code{"12 (34.5%)"}.
#'   Returns \code{"0 (N/A)"} when \code{denom} is zero.
format_cell <- function(n, denom) {
  if (denom == 0) return(paste0(n, " (N/A)"))
  pct <- round(100 * n / denom, 1)
  paste0(n, " (", formatC(pct, format = "f", digits = 1), "%)")
}
