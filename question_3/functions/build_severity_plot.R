# build_severity_plot.R - Question 3
# Builds the AE severity ggplot2 chart for rendering inside Shiny.
# Supports stacked and grouped (dodged) bar chart styles.

library(ggplot2)

#' Build the AE severity bar chart for display inside Shiny
#'
#' Renders a publication-quality horizontal bar chart with a dynamic subtitle
#' reflecting the selected treatment arms and chart style. Supports two layouts:
#' \describe{
#'   \item{stacked}{Bars stacked by severity — best for comparing SOC totals
#'     and severity composition at a glance.}
#'   \item{grouped}{Bars placed side-by-side per severity — best for comparing
#'     exact subject counts across severity levels within each SOC.}
#' }
#'
#' @param ae_summary Data frame. Output of \code{summarize_ae_severity_filtered()}.
#' @param selected_arms Character vector. Currently selected ACTARM values,
#'   used to populate the chart subtitle. Pass \code{NULL} to show
#'   "All Treatment Arms".
#' @param chart_type Character. One of \code{"stacked"} (default) or
#'   \code{"grouped"}.
#'
#' @return A \code{ggplot2} object.
build_severity_plot <- function(ae_summary, selected_arms = NULL, chart_type = "stacked") {
  severity_colours <- c(
    "MILD"     = "#4393C3",
    "MODERATE" = "#F4A582",
    "SEVERE"   = "#D6604D"
  )

  arm_text <- if (is.null(selected_arms) || length(selected_arms) == 0) {
    "All Treatment Arms"
  } else {
    paste(selected_arms, collapse = ", ")
  }

  chart_label <- if (chart_type == "grouped") "Grouped Bar" else "Stacked Bar"
  subtitle_text <- paste0("Treatment: ", arm_text, "  \u2014  Style: ", chart_label)

  bar_position <- if (chart_type == "grouped") {
    position_dodge(width = 0.8)
  } else {
    "stack"
  }
  bar_width <- if (chart_type == "grouped") 0.6 else 0.7

  ggplot(ae_summary, aes(x = AESOC, y = n_subjects, fill = AESEV)) +
    geom_bar(
      stat      = "identity",
      position  = bar_position,
      width     = bar_width,
      color     = "white",
      linewidth = 0.3
    ) +
    coord_flip() +
    scale_fill_manual(values = severity_colours, name = "AE Severity") +
    scale_y_continuous(expand = c(0, 0, 0.08, 0)) +
    labs(
      title    = "Adverse Events by System Organ Class and Severity",
      subtitle = subtitle_text,
      x        = NULL,
      y        = "Number of Subjects",
      caption  = "Unique subjects per SOC per severity level"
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
