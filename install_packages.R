# install the r packages that analysis.Rmd uses (skips any that are already installed)
pkgs <- c("papaja", "tidyverse", "lme4", "tidytext", "igraph", "patchwork", "survival",
          "haven", "readxl", "broom", "lmtest", "sandwich", "matrixStats",
          "knitr", "rmarkdown", "bookdown", "tinytex")
# the packages not yet installed
missing <- setdiff(pkgs, rownames(installed.packages()))
# install them from cran
if (length(missing) > 0) install.packages(missing)
# a latex distribution is needed for the pdf; install tinytex if none is found
if (!tinytex::is_tinytex() && Sys.which("pdflatex") == "") tinytex::install_tinytex()
