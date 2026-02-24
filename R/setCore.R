
#' Set values for the core EML elements
#'
#' @param path (str, required): relative or absolute filepath to the folder containing files from EMLassemblyline::template_core_metadata(). E.g., 'data'
#' @param network (str, required): A top-level element in NCRNDataPackages::GLOBAL_CONSTANTS; usually the four-letter abbreviation for your I&M Network. E.g., 'NCRN'
#' @param protocol (str, required): A second-level element NCRNDataPackages::GLOBAL_CONSTANTS; usually the name of a monitoring protocol. E.g., 'WATER' or 'FORESTVEGETATION'
#'
#' @returns nONE
#' @export
#'
#' @examples
#' \notrun{
#' library(NCRNDataPackages)
#' NCRNDataPackages::setCore(path = 'data', network = 'NCRN', protocol = 'WATER')
#' }
setCore <- function(path, network, protocol) {

    # text core elements
    text_elements <- c(
        'abstract'
        ,'additional_info'
        ,'methods'
    )
    for (e in text_elements){
        txt <- NCRNDataPackages::GLOBAL_CONSTANTS[[network]][[protocol]][['CORE']][[e]]
        fpath <- file.path(path, e, '.txt')
        cat(txt, file = fpath)
        cat(succeed(base::paste0('Wrote file: ',fpath)))
    }

    # dataframe core elements
    dataframe_elements <- c(
        'personnel'
        ,'keywords'
    )
    for (e in dataframe_elements){
        df <- NCRNDataPackages::GLOBAL_CONSTANTS[[network]][[protocol]][['CORE']][[e]]
        fpath <- file.path(path, e, '.txt')
        fileConn <- file(fpath)
        utils::write.table(df, fileConn, sep = "\t", row.names = FALSE, col.names = TRUE, quote = FALSE)
        close(fileConn)
        cat(succeed(base::paste0('Wrote file: ',fpath)))
    }

}
