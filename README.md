# Roche R Coding Assessment

**Author:** Jeff Wu

## Getting Started

### Option A — Posit Cloud (recommended)
1. Open the repo in Posit Cloud via **New Project → New Project from Git Repository**
2. Open `rva-assessment.Rproj` to set the working directory automatically
3. Run `source("setup.R")` in the R console to install all required packages
4. Run each question as shown in the [Running](#running) section below

### Option B — Local RStudio
1. Clone the repo: `git clone <repo-url>`
2. Open `rva-assessment.Rproj` in RStudio
3. Run `source("setup.R")` to install packages
4. Run each question as shown below

---

## Project Structure

```
rva-assessment/
├── input_data/
│   ├── adsl.rds                              # Subject-level dataset (ADSL)
│   └── adae.rds                              # Adverse events dataset (ADAE)
├── question_1/
│   ├── main/
│   │   └── main.R                            # Pipeline entry point
│   └── functions/
│       ├── load_teae_data.R                  # Loads ADSL + ADAE from input_data/
│       ├── compute_denominators.R            # Counts subjects per arm and overall
│       ├── format_cell.R                     # Formats n (x.x%) cell strings
│       ├── compute_teae_counts.R             # Builds Any TEAE / SOC / PT row table
│       ├── build_teae_gt_table.R             # Renders gt table with clinical styling
│       └── save_table_html.R                 # Saves gt table to HTML
├── question_2/
│   ├── main/
│   │   └── main.R                            # Pipeline entry point
│   └── functions/
│       ├── load_ae_data.R                    # Loads ADAE from input_data/
│       ├── summarize_ae_by_severity.R        # Deduplicates and counts per SOC/severity
│       ├── create_severity_chart.R           # Builds ggplot2 stacked bar chart
│       └── save_chart_png.R                  # Saves chart to PNG
├── question_3/
│   ├── main/
│   │   └── main.R                            # Shiny app entry point
│   └── functions/
│       ├── load_shiny_data.R                 # Loads default ADAE (safety population)
│       ├── read_ae_file.R                    # Reads and validates uploaded ADAE file
│       ├── summarize_ae_severity_filtered.R  # Summarises AEs with optional ACTARM filter
│       └── build_severity_plot.R             # Builds chart (stacked or grouped style)
├── output_data/                              # Generated outputs (not tracked by git)
├── setup.R                                   # Install all required packages
├── rva-assessment.Rproj                      # RStudio project file
├── .gitignore
└── README.md
```

---

## Questions

### Question 1 — TEAE Summary Table
Produces an HTML frequency table of treatment-emergent adverse events stratified
by System Organ Class (AESOC), Preferred Term (AEDECOD), and treatment arm
(ACTARM). Denominator is all subjects in ADSL.

- **Output:** `output_data/q1_teae_table.html`
- **Packages:** `gt`

### Question 2 — AE Severity Bar Chart
Produces a publication-quality stacked horizontal bar chart of unique subjects
per System Organ Class, coloured by AE severity (MILD / MODERATE / SEVERE).
Each subject is counted at most once per severity level within each SOC.

- **Output:** `output_data/q2_ae_severity_chart.png`
- **Packages:** `ggplot2`, `dplyr`

### Question 3 — Interactive Shiny App
An interactive Shiny app displaying the Q2 chart with the following controls:

| Control | Description |
|---|---|
| **Upload ADAE** | Upload a custom ADAE file (`.csv` or `.rds`). Falls back to default data if left blank. |
| **Chart Style** | Switch between Stacked Bar and Grouped Bar layouts |
| **Treatment Arm** | Filter by one or more ACTARM values. Checkboxes update automatically when new data is uploaded. |

- **Output:** Interactive browser app
- **Packages:** `shiny`, `ggplot2`, `dplyr`

---

## Running

Open `rva-assessment.Rproj` first, then run each question from the R console:

```r
source("question_1/main/main.R")  # generates output_data/q1_teae_table.html
source("question_2/main/main.R")  # generates output_data/q2_ae_severity_chart.png
source("question_3/main/main.R")  # launches interactive Shiny app
```

---

## Input Data

Raw datasets are stored as `.rds` files in `input_data/` sourced from the
`pharmaverseadam` package. To regenerate them:

```r
saveRDS(pharmaverseadam::adsl, "input_data/adsl.rds")
saveRDS(pharmaverseadam::adae, "input_data/adae.rds")
```

---

## Conventions

- All variable and function names use `snake_case`
- One function per file; each file is named after the function it contains
- All functions documented with roxygen2-style `@param` / `@return` comments
- `library()` calls placed at the top of each function file that requires them
- Input data read from `input_data/` as RDS (preserves column types)
- Generated outputs written to `output_data/` (excluded from version control)

---

## Dependencies

| Package           | Purpose                        |
|-------------------|-------------------------------|
| `gt`              | HTML table rendering (Q1)      |
| `ggplot2`         | Bar charts (Q2, Q3)            |
| `dplyr`           | Data wrangling (Q2, Q3)        |
| `shiny`           | Interactive app (Q3)           |
| `pharmaverseadam` | Source datasets (ADSL, ADAE)   |
| `here`            | Project-root-relative paths (Q3) |
