


#' Create a skeleton Data Package
#'
#' @returns None
#' @export
#'
#' @examples
#' \notrun{
#' library(NCRNDataPackages)
#' NCRNDataPackages::skeleton()
#' }
#'
skeleton <- function() {

    if (!dir.exists('data')){
        dir.create(('data'))
    }
    if (!dir.exists('data_package')){
        dir.create(('data_package'))
    }
    if (!dir.exists('originals')){
        dir.create(('originals'))
    }

}
