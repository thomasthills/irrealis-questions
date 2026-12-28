# Beyond the World as Given: Entropy and Irrealis in Question Asking Predict Creativity

Code to reproduce every analysis, table and figure in

> Hills, T. T., & Hills, K. I. (in preparation). *Beyond the world as given: Entropy and irrealis in question asking predict creativity.* Submitted to the *Journal of Intelligence*.

The analysis re-uses a published data set of 6,378 questions from 297 adults who completed the Alternative Questions Task (AQT) and the Alternative Uses Task (AUT) (Raz, Diaz & Kenett, 2026). The original authors publish these data on OSF (https://osf.io/7m64a/), and the analysis downloads them from there (see `data/README.md`). Each question is coded for its question frame and for irrealis (*would*, *could*, *might*, *what if*), and hierarchical choice models with a flattening parameter (τ) and an irrealis bias (γ) are fitted to each person's frame choices.

## Contents

| File | What it is |
|---|---|
| `analysis.Rmd` | the complete analysis and manuscript text (R Markdown, papaja); knitting it reproduces all numbers, tables and figures, including the Supplementary Materials |
| `data/` | documentation of the input data (`data/README.md`) and a small SUBTLEX-US extract; the three OSF data files are downloaded here on the first run |
| `merge26.bib` | references cited in the manuscript |
| `install_packages.R` | installs the R packages used |
| `LICENSE` | licence for the code |
| `analysis.pdf` | the knitted output, for comparison with your own run |

## How to reproduce the results

1. Install **R** (developed with R 4.5.0) and a **LaTeX** distribution (e.g. TeX Live or TinyTeX: `tinytex::install_tinytex()`). RStudio is convenient but not required.
2. Install the R packages:
   ```r
   source("install_packages.R")
   ```
3. Knit the analysis, from this folder:
   ```r
   rmarkdown::render("analysis.Rmd")
   ```
   or open `analysis.Rmd` in RStudio and click **Knit**.

The first run downloads the three data files from OSF into `data/`, so it needs an internet connection; later runs use the downloaded copies. Knitting writes `analysis.pdf` (manuscript and Supplementary Materials), the figures to `figures/`, and saved tables to `tables_couldIrrealis/`.

**Run time.** A first run fits all choice models and runs the parameter-recovery simulations; it took about 7 minutes on an Apple-silicon laptop. Results are cached (`analysis_cache/`), so later runs take about a minute unless the code changes.

**Reproducibility.** Random seeds are fixed in the code (`set.seed(2026)`), so the simulations and bootstrap intervals reproduce exactly with the package versions below. Other versions may change bootstrap or simulation results in the last decimal place.

## Package versions used

| Package | Version |
|---|---|
| papaja | 0.1.4 |
| tidyverse | 2.0.0 |
| lme4 | 1.1.38 |
| tidytext | 0.4.3 |
| igraph | 2.3.3 |
| patchwork | 1.3.2 |
| survival | 3.8.6 |
| haven | 2.5.5 |
| readxl | 1.4.5 |
| broom | 1.0.12 |
| lmtest | 0.9.40 |
| sandwich | 3.1.1 |
| matrixStats | 1.5.0 |
| knitr | 1.51 |
| rmarkdown | 2.30 |
| bookdown | 0.46 |

## Citation

If you use this code or the derived data, please cite the article above and the original data source (Raz, Diaz & Kenett, 2026; https://osf.io/7m64a/).
