# setup.R
# Run this script once to install all packages required by this assessment.
# Usage: source("setup.R")

cran_packages <- c("gt", "ggplot2", "dplyr", "shiny", "here")

install.packages(cran_packages, repos = "https://cran.r-project.org")

# pharmaverseadam is hosted on the pharmaverse r-universe
install.packages(
  "pharmaverseadam",
  repos = c("https://pharmaverse.r-universe.dev", "https://cran.r-project.org")
)

message("All packages installed.")
