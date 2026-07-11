# heart_failure_project/src/00_utils.R

# 1. DEFINE & INSTALL PACKAGE DEPENDENCIES WITH EXPLICIT MIRROR
need_pkgs <- c("tidyverse", "janitor", "scales", "tibble", "caret", "pROC", "knitr")
installed <- rownames(installed.packages())
to_install <- setdiff(need_pkgs, installed)

if (length(to_install) > 0) {
  install.packages(to_install, dependencies = TRUE, repos = "https://cloud.r-project.org")
}

# 2. LOAD LIBRARIES GLOBALLY
library(tidyverse)
library(janitor)
library(scales)
library(tibble)
library(caret)
library(pROC)
library(knitr)

# 3. DEFINE GLOBAL PLOT EXPORT HELPER
save_and_show <- function(plot, filename, width = 6, height = 4, dpi = 200) {
  ggsave(filename, plot = plot, width = width, height = height, dpi = dpi)
  print(plot)
  cat(sprintf("\nSaved Visual Asset: %%s\n", filename))
}

cat("--- DEPENDENCIES AND UTILITIES LOADED SUCCESSFULLY ---\n")
