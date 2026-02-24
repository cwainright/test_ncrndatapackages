# 2026-02-06
# resets an R project to speed up iteration

#' Remove project files for reproducibility
#'
#' Function will:
#'   1. empty your global R environment of objects (dataframes, variables, etc.)
#'   2. delete csv, txt, xml files in specified folders (usually the `data` folder in which your csvs are kept)
#'   3. overwrite the csv files in `data/` to their counterpart in `originals/`
#'
#' @param originalfiles (chr, required): relative or absolute filepath to a folder of raw csv files (i.e., encoding issues are NOT fixed, invalid characters NOT removed, PII and CUI are NOT handled) E.g., 'originals'
#' @param datafiles (chr, required): relative or absolute filepath to a folder of processed files (i.e., encoding issues are fixed, invalid characters removed, PII and CUI are handled) E.g., 'data'
#' @param targets (vector, required): a vector of relative or absolute filepaths to folders whose contents should be deleted. E.g., c('data','data_package')
#' @param blanks (vector, optional): a vector of column names whose values should be replaced by ''. E.g., c('RareSpecies','Quadrat_Notes)
#'
#' @section Assumptions:
#'   This function assumes that your project is set up with three folders in the working directory and you follow this naming convention:
#'     - working directory
#'       -- 'originals' a folder of raw csv files straight from your database (i.e., encoding issues are NOT fixed, invalid characters NOT removed, PII and CUI are NOT handled)
#'       -- 'data' a folder of processed files (i.e., encoding issues are fixed, invalid characters removed, PII and CUI are handled)
#'       -- 'data_package' a folder of files to be uploaded to datastore (i.e., attributes and catvars files are not present)
#'
#' @returns None
#' @export
#'
#' @examples
#' \dontrun{reset_project(targets=c('data','data_package'), datafiles='data', originalfiles='originals', blanks=c('RareSpecies','Quadrat_Notes))}
#'
resetProject <- function(originalfiles, datafiles, targets, blanks){
    # Reset the entire project for reproducibility
    #
    # Since the script alters input files and creates new files,
    # we need a way to easily "reset" the project to its original state.
    # Resetting the project to its original state makes the project reproducible.
    #
    # Assumptions:
    #   This function assumes that your project is set up
    #     - working directory
    #       -- 'originals' a folder of raw csv files straight from your database (i.e., encoding issues are NOT fixed, invalid characters NOT removed, PII and CUI are NOT handled)
    #       -- 'data' a folder of processed files (i.e., encoding issues are fixed, invalid characters removed, PII and CUI are handled)
    #       -- 'data_package' a folder of files to be uploaded to datastore (i.e., attributes and catvars files are not present)
    #
    # Args:
    #   originalfiles (chr, required): relative or absolute filepath to a folder of raw csv files (i.e., encoding issues are NOT fixed, invalid characters NOT removed, PII and CUI are NOT handled) E.g., 'originals'
    #   datafiles (chr, required): relative or absolute filepath to a folder of processed files (i.e., encoding issues are fixed, invalid characters removed, PII and CUI are handled) E.g., 'data'
    #   targets (vector, required): a vector of relative or absolute filepaths to folders whose contents should be deleted. E.g., c('data','data_package')
    #   blanks (vector, optional): a vector of column names whose values should be replaced by ''. E.g., c('RareSpecies','Quadrat_Notes)
    #
    # Function will:
    #   1. empty your global R environment of objects (dataframes, variables, etc.)
    #   2. delete csv, txt, xml files in specified folders (usually the `data` folder in which your csvs are kept)
    #   3. overwrite the csv files in `data/` to their counterpart in `originals/`
    #
    # Returns:
    #   None
    #
    # Examples:
    #   reset_project(targets=c('data','data_package'), datafiles='data', originalfiles='originals', blanks=c('RareSpecies','Quadrat_Notes))
    #
    set.seed(1)

    assertthat::assert_that(dir.exists(originalfiles))
    assertthat::assert_that(dir.exists(datafiles))
    for (f in targets){
        assertthat::assert_that(dir.exists(f))
    }

    # step 1: delete the files created by the project
    del_files <- c()
    for (target in targets){
        target_files <- base::list.files(path=target, pattern="*.csv$|*.txt$|*.xml$", full.names=T)
        del_files <- c(del_files, target_files)
    }

    for (f in del_files){
        if (file.exists(f)){
            file.remove(f)
            cat(succeed(base::paste0("Deleted: ",f,"\n")))
        }
    }

    if (!exists(blanks)){blanks <- c()}

    original_files <- base::list.files(originalfiles)
    for (d in original_files){

        # step 2: replace project files with their originals
        datafile <- base::file.path(datafiles,d)
        origfile <- base::file.path(originalfiles,d)

        df <- utils::read.csv(origfile, strip.white=T, header=T)
        cat(succeed(paste0("Processing file: ",origfile," ...\n")))

        # step 3: fix encoding and characters that break downstream code
        cols <- colnames(df)
        for(c in cols){

            if (c %in% blanks){
                df[[c]] <- ''
                cat(normal(base::paste0("        Replaced values with blanks in column ", c, " from file ", d,'\n')))
            } else if (is.character(df[[c]] | is.factor(df[[c]]))){
                df[[c]] <- base::iconv(df[[c]], from = "ISO-8859-1", to = "UTF-8")
                df[[c]] <- base::gsub("\u0085", " ", df[[c]])
                df[[c]] <- base::gsub("\n", " ", df[[c]])
                cat(normal(base::paste0("        Fixed encoding and replaced newlines in column ",datafile,"$",c,'\n')))
            }
        }

        utils::write.csv(df, datafile, row.names = F)
        cat(normal(base::paste0('    ',origfile, " overwrote ", datafile,"\n")))

    }
}
