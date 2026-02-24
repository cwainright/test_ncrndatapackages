
dataModel <- function() {
    'NCRN' <- list( # network code
        'WATER' = list( # name of protocol, NO SPACES!
            'CORE' = list( # for EMLassemblyline::template_core_metadata()
                  'abstract'="project abstract goes here"
               ,'additional_info'="project description goes here"
               ,'methods'="text or url for methods"
               ,'personnel' = data.frame(
                   givenName = c("John", 'Jane')
                   ,middleInitial = c("P", 'B')
                   ,surName = c("Doe", 'Smith')
                   ,organizationName = c("National Park Service", 'Another workplace')
                   ,electronicMailAddress = c("john_doe@nps.gov", 'jane_smith@workplace.com')
                   ,userId = c("N/A", "N/A")
                   ,role = c("Quantitative Ecologist", "Creator")
                   ,projectTitle = c("National Capital Region Network I&M Program", "National Capital Region Network I&M Program")
                   ,fundingAgency = c("N/A", "N/A")
                   ,fundingNumber = c("N/A", "N/A")
               )
               ,'keywords'= data.frame(
                   keyword = c(
                       'first keyword goes here'
                       ,'second keyword goes here'
                       ,'and so on...'
                   )
               )
           )
            ,'PACKAGE' = list(
                # package-level CONSTANTS
                'DATA_TYPE' = "ongoing"
                ,'DATA_FILES' = list(
                    # data files, plain-language names, and descriptions
                    # e.g., CommonNames.csv -> 'CommonNames'=c('Common Names', "Common and taxonomical names of NCRN forest vegetation", 'temporary_url')
                    'wqp.csv'= c('tbd', "tbd", 'temporary_url')
                    ,'ncrnwater_metadata.csv' = c("tbd", "tbd", 'temporary_url')
                )
                ,'COVERAGE' = list(
                    'geographic' = list(
                        # geographic
                        'TABLE' <- "Plots.csv" # file containing geographic info
                        ,'LATITUDE' <- "Latitude" # column name in 'TABLE' with latitude
                        ,'LONGITUDE' <- "Longitude" # column name in 'TABLE' with longitude
                        ,'SITENAME' <- "Plot_Name" # column name in 'TABLE' with site names
                    )
                    ,'taxonomic' = list(
                        # taxonomic
                        'TABLE' <- "CommonNames.csv" # the file(s) where scientific names are located:
                        ,'FIELD' <- "Latin_Name" # the column where your scientific names are within the data files.
                    )
                )
            )
            ,'ATTRIBUTES' = list(
                  # column names where values are character datatype
                  'Plot_Name'=list('def'='str; site attribute, identifier for a NCRN sampling location', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                  # column names where values are numeric datatype
                  ,'Diameter'=list('def'='float; length of longest lateral straight line that passes through tree-center','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
                  # column names where values are categorical datatype
                  ,'Unit_Code'=list('def'='str; site attribute, abbreviation for a NPS park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                  #column names where values are date, time, or datetype type
                  ,'Sample_Year'=list('def'='date; site visit attribute, the year in which the site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
              )
            ,'CATEGORICALS' = list(
               'Frame' = list( # a column name and the factor levels in that column
                  'Region'= 'Each site was equally-likely to be chosen; site was randomly selected in the National Capital Region irrespective of Park.'
                  ,'Park' ='Each site was not equally-likely to be chosen; selected to increase sampling in some Parks after random site selection for `Region`.'
                  )
              )
              ,'BLANKS' = c('column1','column2') # columns that need their values changed to ''
        )
    )
    return(NCRN)
}
