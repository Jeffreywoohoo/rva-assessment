# main.R - Question 3: Interactive Shiny App
# Displays an AE severity chart with reactive filters for treatment arm,
# chart type, and optional custom ADAE data upload.
#
# Launch: source("question_3/main/main.R")  OR  shiny::runApp("question_3/main")

library(here)
source(here("question_3/functions/load_shiny_data.R"))
source(here("question_3/functions/read_ae_file.R"))
source(here("question_3/functions/summarize_ae_severity_filtered.R"))
source(here("question_3/functions/build_severity_plot.R"))

library(shiny)

# -----------------------------------------------------------------------------
# Default data — loaded at startup to populate initial UI state
# -----------------------------------------------------------------------------

default_ae_data    <- load_shiny_data()
default_arms       <- sort(unique(default_ae_data$ACTARM))

# -----------------------------------------------------------------------------
# UI
# -----------------------------------------------------------------------------

ui <- fluidPage(
  titlePanel("AE Severity Explorer"),

  sidebarLayout(
    sidebarPanel(
      width = 3,

      # --- Data source ---
      h5("Data Source", style = "font-weight: bold; margin-bottom: 4px;"),
      fileInput(
        inputId     = "adae_upload",
        label       = NULL,
        accept      = c(".csv", ".rds"),
        placeholder = "Using default ADAE data",
        buttonLabel = "Upload ADAE"
      ),
      helpText("Upload a custom ADAE file (.csv or .rds) or leave blank to use the default data."),

      hr(),

      # --- Chart type ---
      h5("Chart Style", style = "font-weight: bold; margin-bottom: 4px;"),
      radioButtons(
        inputId  = "chart_type",
        label    = NULL,
        choices  = c("Stacked Bar" = "stacked", "Grouped Bar" = "grouped"),
        selected = "stacked"
      ),

      hr(),

      # --- Treatment arm filter ---
      h5("Treatment Arm (ACTARM)", style = "font-weight: bold; margin-bottom: 4px;"),
      checkboxGroupInput(
        inputId  = "selected_arms",
        label    = NULL,
        choices  = default_arms,
        selected = default_arms
      ),
      helpText("Select one or more treatment arms to update the chart.")
    ),

    mainPanel(
      width = 9,
      plotOutput("ae_severity_plot", height = "600px")
    )
  )
)

# -----------------------------------------------------------------------------
# Server
# -----------------------------------------------------------------------------

server <- function(input, output, session) {

  # Reactive data: use uploaded file if provided, otherwise use default
  ae_data_reactive <- reactive({
    if (is.null(input$adae_upload)) {
      default_ae_data
    } else {
      tryCatch(
        read_ae_file(input$adae_upload$datapath, input$adae_upload$name),
        error = function(e) {
          showNotification(
            paste("Could not read uploaded file:", e$message),
            type     = "error",
            duration = 8
          )
          default_ae_data
        }
      )
    }
  })

  # Update treatment arm checkboxes whenever the data source changes
  observe({
    arms <- sort(unique(ae_data_reactive()$ACTARM))
    updateCheckboxGroupInput(session, "selected_arms", choices = arms, selected = arms)
  })

  # Recompute summary whenever data or arm selection changes
  ae_summary_reactive <- reactive({
    req(input$selected_arms)
    summarize_ae_severity_filtered(ae_data_reactive(), input$selected_arms)
  })

  output$ae_severity_plot <- renderPlot({
    build_severity_plot(ae_summary_reactive(), input$selected_arms, input$chart_type)
  })
}

# -----------------------------------------------------------------------------
# Launch
# -----------------------------------------------------------------------------

shinyApp(ui = ui, server = server)
