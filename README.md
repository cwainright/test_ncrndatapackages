

# NCRNDataPackages

An R package to make data packages

## Getting Started

```{r}
library(renv)
renv::init()

library('remotes')
options(download.file.method = "wininet")
remotes::install_github('NCRN/NCRNDataPackages')
library(NCRNDataPackages)
```
