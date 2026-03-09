# create_severity_chart.R - Question 2
# Creates a publication-quality stacked horizontal bar chart of AE counts.

library(ggplot2)

#' Create a publication-quality stacked horizontal bar chart of AE counts
#'
#' Produces a ggplot2 chart with:
#' \itemize{
#'   \item Stacked bars by AE severity (MILD / MODERATE / SEVERE).
#'   \item SOCs ordered by increasing total subject count (bottom to top).
#'   \item Clinical colour palette: blue (MILD), salmon (MODERATE), red (SEVERE).
#'   \item \code{theme_classic} base with dashed vertical gridlines.
#' }
#'
#' @param ae_summary Data frame. Output of \code{summarize_ae_by_severity()}.
#'
#' @return A \code{ggplot2} object.
create_severity_chart <- function(ae_summary) {
  severity_colours <- c(
    "MILD"     = "#4393C3",
    "MODERATE" = "#F4A582",
    "SEVERE"   = "#D6604D"
  )

  ggplot(ae_summary, aes(x = AESOC, y = n_subjects, fill = AESEV)) +
    geom_bar(
      stat      = "identity",
      position  = "stack",
      width     = 0.7,
      color     = "white",
      linewidth = 0.3
    ) +
    coord_flip() +
    scale_fill_manual(
      values = severity_colours,
      name   = "AE Severity",
      guide  = guide_legend(reverse = FALSE)
    ) +
    scale_y_continuous(expand = c(0, 0, 0.08, 0)) +
    labs(
      title    = "Adverse Events by System Organ Class and Severity",
      subtitle = "Unique subjects per SOC \u2014 each subject counted once per severity level within SOC",
      x        = NULL,
      y        = "Number of Subjects",
      caption  = "Source: pharmaverseadam::adae"
    ) +
    theme_classic(base_size = 12) +
    theme(
      plot.title         = element_text(face = "bold", size = 14, hjust = 0),
      plot.subtitle      = element_text(size = 10, color = "grey40", hjust = 0, margin = margin(b = 8)),
      plot.caption       = element_text(size = 9, color = "grey50", hjust = 1),
      axis.text.y        = element_text(size = 10, color = "grey20"),
      axis.text.x        = element_text(size = 10),
      axis.title.x       = element_text(size = 11, margin = margin(t = 8)),
      axis.line          = element_line(color = "grey70"),
      axis.ticks         = element_line(color = "grey70"),
      legend.position    = "bottom",
      legend.title       = element_text(face = "bold", size = 10),
      legend.text        = element_text(size = 10),
      panel.grid.major.x = element_line(color = "grey90", linetype = "dashed"),
      plot.margin        = margin(t = 12, r = 20, b = 12, l = 12)
    )
}
