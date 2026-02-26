# 2026-02-06
# helpers for maintaining data package R environments

#' NCRNDataPackages::environment
#'
#' @param dependencies (str 'default' or vector, required): A vector of package names. 'default' uses a vector of packages that OneDrive usually breaks. E.g., c('data.table','ritis')
#' @param github_packages (str 'default' or vector, required): A vector of package names with the github organization prepended. 'default' uses the vector of packages needed for 2025 data packages. E.g., c("EDIorg/taxonomyCleanr","nationalparkservice/NPSdataverse")
#'
#' @returns None
#' @export
#'
#' @examples
#' \dontrun{
#' environment('default','default')
#' environment(c('data.table','ritis'), c("EDIorg/taxonomyCleanr","nationalparkservice/NPSdataverse"))
#' }
#'
environment <- function(dependencies, github_packages){
    # Build the R-environment for NPS data packages
    #
    # OneDrive sometimes deletes files from R environments which breaks the program that depends on the environment.
    # Iterating the script that makes a data package can cause OneDrive to break the script's R environment.
    #
    # This tool automates the repetitive and error-prone process
    # of reproducing an R environment to produce a data package.
    #
    # Args:
    #   dependencies (str 'default' or vector, required): A vector of package names. 'default' uses a vector of packages that OneDrive usually breaks. E.g., c('data.table','ritis')
    #   github_packages (str 'default' or vector, required): A vector of package names with the github organization prepended. 'default' uses the vector of packages needed for 2025 data packages. E.g., c("EDIorg/taxonomyCleanr","nationalparkservice/NPSdataverse")
    #
    # Returns:
    #   None
    #
    # Examples:
    #   source('environment.R')
    #   environment('default','default')
    #   environment(c('data.table','ritis'), c("EDIorg/taxonomyCleanr","nationalparkservice/NPSdataverse"))
    #

    # defaults
    options(download.file.method = "wininet")
    wd <- getwd()
    default_dependencies <- c(
        # packages that consistently cause problems for me
        'usethis'
        ,'fs'
        ,'languageserver'
        ,'magrittr'
        ,'purrr'
        ,'jsonlite'
        ,'knitr'
        ,'rlang'
        ,'ggplot2'
        ,'glue'
        ,'pillar'
        ,'tibble'
        ,'stringr'
        ,'data.table'
        ,'readr'
        ,'tidyr'
        ,'ritis'
        ,'taxize'
        ,'covr'
        ,'EML'
        ,'httr'
        ,'worrms'
        ,'devtools'
        ,'remotes'
        ,'gargle'
        ,'ids'
        ,'readxl'
        ,'curl'
        ,'EML'
        ,'rlang'
        ,'tidyverse'
        ,'ISOcodes'
        ,'ellipsis'
        ,'gtable'
        ,'scales'
        ,'nlme'
        ,'Matrix'
    )
    default_github_packages <- c(
        "EDIorg/taxonomyCleanr"
        ,"EDIorg/EMLassemblyline"
        ,"NCEAS/arcticdatautils"
        ,"nationalparkservice/QCkit"
        ,"nationalparkservice/dpchecker"
        ,"nationalparkservice/emleditor"
        ,"nationalparkservice/npsutils"
        ,"nationalparkservice/NPSdataverse"
        # TODO: un-comment when available on github
        # ,"NCRN/NCRNDataPackages"
    )

    if (dependencies=='default'){
        dependencies <- default_dependencies
    }
    if (github_packages=='default'){
        github_packages <- default_github_packages
    }

    # get rid of an existing renv and start over
    # if ('renv' %in% list.files(wd)){
    #     unlink(file.path(wd, 'renv'), recursive = TRUE, force=T)
    #     unlink(file.path(wd, 'renv.lock'), recursive = TRUE, force=T)
    # }

    # install renv if it's not already installed
    if (!require("renv")){utils::install.packages("renv")}
    library(renv)

    renv::settings$snapshot.type("implicit")
    # renv::init(force=T, restart=F, load=T)
    # renv::init(bare=T, restart=F, load=T)
    renv::init(restart=F, load=T)

    # install dependencies first
    renv::install(
        dependencies
        ,prompt=F
        ,rebuild=T
    )

    # install data package R-packages
    # Plan A: install from github
    # Plan B: download .zip from github and install from local
    # library(devtools)
    # library(remotes)

    failed_github_installs <- c()
    successful_installs <- c()

    # Plan A: install from github
    for (pkg in github_packages){
        tryCatch(
            # try this
            {
                remotes::install_github(pkg, force=T, upgrade='never')
                successful_installs <- c(successful_installs, pkg)
            }
            # if error, do this
            ,error = {
                failed_github_installs <- c(failed_github_installs, pkg)
            }
        )
    }
    cat(paste0('Finished first-round of package installs\n'))

    if (all(successful_installs==failed_github_installs)){failed_github_installs <- c()} # TODO: figure out why install tryCatch() above thinks installs error

    if(length(failed_github_installs)==0){
        cat(paste0('All ',length(github_packages),' installs complete!\n\n\n'))
    } else {
        cat(paste0('Successful installs:',length(successful_installs),'\n'))
        cat(paste0('Failed installs:',length(failed_github_installs),'\n'))
        for(f in failed_github_installs){
            cat(paste0('    ',f,'\n'))
        }


        # Plan B: download .zip from github and install from local
        # cat(paste0('Attempting local-installation for failed packages...\n'))
        # tryCatch(
        #     # try this
        #     {
        #         local_relative_filepath <- 'local_r_packages'
        #         local_absolute_filepath <- file.path(wd, local_relative_filepath)
        #         if (local_relative_filepath %in% list.files('.')==F & local_relative_filepath %in% list.files(wd)==F){dir.create(local_absolute_filepath)}
        #         for (pkg in failed_github_installs){
        #             # download zip into local_r_packages and then unzip
        #             # https://search.r-project.org/CRAN/refmans/usethis/html/use_course_details.html
        #             url = paste0('github.com/',pkg)
        #             zip_relative_filename <- paste0(local_relative_filepath,pkg,'.zip')
        #             zip_absolute_filename <- file.path(wd, local_relative_filepath)
        #             # usethis::tidy_download(url, destdir = local_absolute_filepath)
        #             # usethis::tidy_unzip(zip_absolute_filename, cleanup = FALSE)

        #             # find the correct dir
        #             unzip_relative_filepath <- file.path(zip_absolute_filename,pkg)
        #             unzip_absolute_filepath <- file.path(wd, unzip_relative_filepath)

        #             # install local
        #             # devtools::install_local(unzip_relative_filepath)
        #         }
        #     }
        #     # if error, do this
        #     ,error=function(e){
        #         message("An Error Occurred")
        #         print(e)
        #         return(NA)
        #     }
        # )
    }
    renv::snapshot()
}

