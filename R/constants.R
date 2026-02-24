

# library(crayon)
warn <- crayon::red$bold
succeed <- crayon::blue$bold
normal <- crayon::bold

GLOBAL_CONSTANTS <- list(
    # constants to re-use in definitions
    DATATYPES = list(
        # EML data types
        'C' = 'character'
        ,'N' = 'numeric'
        ,'G' = 'categorical'
        ,'D' = 'Date'
    )
    ,UNITS = list(
        # EML names for SI units
        'CM' = 'centimeter'
        ,'DG' = 'degree'
        ,'DL' = 'dimensionless'
        ,'PR' = 'percent'
        ,'ME' = 'meter'
        ,'SC' = 'squareCentimeters'
    )
    ,DATETIMEFORMATS = list(
        # EML date and time formats
        'YR4' = 'YYYY' # %Y
        ,'DT8' = 'YYYYMMDD' # %Y%m%d
        ,'MMDDYYYYSLASHES' = 'MM/DD/YYYY' # %m/%d/%Y
        ,'MMDDYYYYDASHES' = 'MM-DD-YYYY' # %m-%d-%Y
        ,'MMDDYYYYNOSPACE' = 'MMDDYYYY' # %m%d%Y
        ,'MMDDYYYHHMMSSSLASHES' = 'MM/DD/YYYY hh:mm:ss, ' # %m/%d/%Y %H:%M:%S
    )
)










NETWORK_CONSTANTS <- list(
    # reprex:
    # 'NCRN' = list( # network code
    #     'WATER' = list( # name of protocol, NO SPACES!
    #         'CORE' = list( # for EMLassemblyline::template_core_metadata()
    #               'abstract'="project abstract goes here"
    #            ,'additional_info'="project description goes here"
    #            ,'methods'="text or url for methods"
    #            ,'personnel' = data.frame(
    #                givenName = c("John", 'Jane')
    #                ,middleInitial = c("P", 'B')
    #                ,surName = c("Doe", 'Smith')
    #                ,organizationName = c("National Park Service", 'Another workplace)
    #                ,electronicMailAddress = c("john_doe@nps.gov", 'jane_smith@workplace.com')
    #                ,userId = c("N/A", "N/A")
    #                ,role = c("Quantitative Ecologist", "Creator")
    #                ,projectTitle = c("National Capital Region Network I&M Program", "National Capital Region Network I&M Program")
    #                ,fundingAgency = c("N/A", "N/A")
    #                ,fundingNumber = c("N/A", "N/A")
    #            )
    #            ,'keywords'= data.frame(
    #                keyword = c(
    #                    'first keyword goes here'
    #                    ,'second keyword goes here'
    #                    ,'and so on...'
    #                )
    #            )
    #        )
    #         ,'PACKAGE' = list(
    #             # package-level CONSTANTS
    #             'DATA_TYPE' = "ongoing"
    #             ,'DATA_FILES' = list(
    #                 # data files, plain-language names, and descriptions
    #                 # e.g., CommonNames.csv -> 'CommonNames'=c('Common Names', "Common and taxonomical names of NCRN forest vegetation", 'temporary_url')
    #                 'wqp.csv'= c('tbd', "tbd", 'temporary_url')
    #                 ,'ncrnwater_metadata.csv' = c("tbd", "tbd", 'temporary_url')
    #             )
    #             ,'COVERAGE' = list(
    #                 'geographic' = list(
    #                     # geographic
    #                     'TABLE' <- "Plots.csv" # file containing geographic info
    #                     ,'LATITUDE' <- "Latitude" # column name in 'TABLE' with latitude
    #                     ,'LONGITUDE' <- "Longitude" # column name in 'TABLE' with longitude
    #                     ,'SITENAME' <- "Plot_Name" # column name in 'TABLE' with site names
    #                 )
    #                 ,'taxonomic' = list(
    #                     # taxonomic
    #                     'TABLE' <- "CommonNames.csv" # the file(s) where scientific names are located:
    #                     ,'FIELD' <- "Latin_Name" # the column where your scientific names are within the data files.
    #                 )
    #             )
    #         )
    #         ,'ATTRIBUTES' = list(
    #               # column names where values are character datatype
    #               'Plot_Name'=list('def'='str; site attribute, identifier for a NCRN sampling location', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
    #               # column names where values are numeric datatype
    #               ,'Diameter'=list('def'='float; length of longest lateral straight line that passes through tree-center','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
    #               # column names where values are categorical datatype
    #               ,'Unit_Code'=list('def'='str; site attribute, abbreviation for a NPS park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
    #               #column names where values are date, time, or datetype type
    #               ,'Sample_Year'=list('def'='date; site visit attribute, the year in which the site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
    #           )
    #         ,'CATEGORICALS' = list(
    #            'Frame' = list( # a column name and the factor levels in that column
    #               'Region'= 'Each site was equally-likely to be chosen; site was randomly selected in the National Capital Region irrespective of Park.'
    #               ,'Park' ='Each site was not equally-likely to be chosen; selected to increase sampling in some Parks after random site selection for `Region`.'
    #               )
    #           )
    #           ,'BLANKS' = c('column1','column2') # columns that need their values changed to ''
    #     )
    # )
    'NCRN' = list(
        'WATER' = list(
            'CORE' = list()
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
            ,'ATTRIBUTES' = list()
            ,'CATEGORICALS' = list()
            ,'BLANKS' = c()
        )
        ,'FORESTVEGETATION' = list(
            'CORE' = list(
                'abstract'="This dataset represents the forest vegetation monitoring from 2006-2024 collected by the National Capital Region Network (NCRN) Inventory and Monitoring Program. Data was collected from over 400 forest plots randomly scattered throughout the NCRN. Each of the plots was monitored a single time within a four-year return cycle. Data related to forest structure and plant community composition is reported for the region as a whole and each individual park. This data includes information about: Trees, Shrubs, Herbaceous Vegetation, Vines, and Conditions including Pests and Diseases."
                ,'additional_info'="The vital sign selection process of the NPS Inventory and Monitoring Program (I&M) identified forest vegetation monitoring as a critical need for the parks of the National Capital Region Network (NCRN). This data set provides much needed baseline information on the forests in the NCRN, particularly in terms of community structure and composition."
                ,'methods'="https://irma.nps.gov/DataStore/Reference/Profile/2301672"
                ,'personnel' = data.frame(
                    givenName = c("John", "Andrejs", "Lindsay", "Charles", "Charles", "Charles","John", "Andrejs")
                    ,middleInitial = c("P", "J", "M", "A", "A", "A","P", "J")
                    ,surName = c("Schmit", "Brolis", "Ashley", "Wainright", "Wainright", "Wainright","Schmit", "Brolis")
                    ,organizationName = c("National Park Service", "National Park Service", "National Park Service", "National Park Service", "National Park Service", "National Park Service","National Park Service", "National Park Service")
                    ,electronicMailAddress = c("john_schmit@nps.gov", "andrejs_brolis@nps.gov", "lindsay_ashley@nps.gov", "charles_wainright@nps.gov", "charles_wainright@nps.gov", "charles_wainright@nps.gov","john_schmit@nps.gov", "andrejs_brolis@nps.gov")
                    ,userId = c("N/A", "N/A", "N/A", "N/A", "N/A", "N/A", "N/A", "N/A")
                    ,role = c("Quantitative Ecologist", "Biologist", "Biological Science Technician", "Creator", "Data Manager", "Contact", "Creator", "Creator")
                    ,projectTitle = c("National Capital Region Network I&M Program", "National Capital Region Network I&M Program", "National Capital Region Network I&M Program", "National Capital Region Network I&M Program", "National Capital Region Network I&M Program", "National Capital Region Network I&M Program","National Capital Region Network I&M Program", "National Capital Region Network I&M Program")
                    ,fundingAgency = c("N/A", "N/A", "N/A", "N/A", "N/A", "N/A", "N/A", "N/A")
                    ,fundingNumber = c("N/A", "N/A", "N/A", "N/A", "N/A", "N/A", "N/A", "N/A")
                )
                ,'keywords'= data.frame(
                    keyword = c(
                        'Coarse Woody Debris'
                        ,'CWD'
                        ,'Exotic Plants'
                        ,'Foliage Conditions'
                        ,'Forest'
                        ,'Forest Ecology'
                        ,'Forest Floor'
                        ,'Forest Monitor'
                        ,'Forest Pathogens'
                        ,'Forest Pests'
                        ,'Forest Vegetation'
                        ,'Herbaceous'
                        ,'Herbs'
                        ,'I&M'
                        ,'IMD'
                        ,'Invasive Plants'
                        ,'Inventory and Monitoring Division'
                        ,'Monitoring'
                        ,'National Capital Area'
                        ,'National Capital Region'
                        ,'National Capital Region Network'
                        ,'National Park Service'
                        ,'NCA'
                        ,'NCR'
                        ,'NCRN'
                        ,'NPS'
                        ,'Plot Floor'
                        ,'Quadrat Conditions'
                        ,'Saplings'
                        ,'Seedlings'
                        ,'Shrub Seedlings'
                        ,'Shrubs'
                        ,'Stems'
                        ,'Tag History'
                        ,'Tree Sapling Conditions'
                        ,'Trees'
                        ,'Vegetation'
                        ,'Vines'
                    )
                    # ,keywordThesaurus = c() # exclude this column unless you have thesaurus values
                )
            )
            ,'PACKAGE' = list(
                # package-level CONSTANTS
                'DATA_TYPE' = "ongoing"
                ,'DATA_FILES' = list(
                    # data files, plain-language names, and descriptions
                    # e.g., CommonNames.csv -> 'CommonNames'=c('Common Names', "Common and taxonomical names of NCRN forest vegetation", 'temporary_url')
                    'CommonNames.csv'= c('Common Names', "Common and taxonomical names of NCRN forest vegetation", 'temporary_url')
                    ,'CWD.csv' = c("Coarse Woody Debris", "NCRN coarse woody debris data", 'temporary_url')
                    ,"Cycles.csv" = c('Cycles',"Cycle start and end years", 'temporary_url')
                    ,"Events.csv" = c('Events',"NCRN event locations and dates, site descriptions, and data tracker", 'temporary_url')
                    ,'Foliage_Conditions.csv' = c("Foliage Conditions", "NCRN foliage identity and condition", 'temporary_url')
                    ,"Herbs.csv"=c('Herbs',"NCRN herb identity and cover", 'temporary_url')
                    ,"Plot_Floor.csv"=c('Plot Floor',"NCRN forest vegetation plot floor cover data", 'temporary_url')
                    ,"Plots.csv"=c('Plots',"NCRN forest vegetation plot locations and coordinates", 'temporary_url')
                    ,"Quadrat_Conditions.csv"=c('Quadrat Conditions', "NCRN forest quadrat floor cover data", 'temporary_url')
                    ,"Saplings.csv"=c('Saplings',"NCRN sapling identity, distribution, and condition", 'temporary_url')
                    ,"Seedlings.csv"=c('Seedlings',"NCRN seedling identity, distribution, and height", 'temporary_url')
                    ,"Shrub_Seedlings.csv"=c('Shrub Seedlings', "NCRN shrub seedling identity, distribution, and height", 'temporary_url')
                    ,"Shrubs.csv"=c('Shrubs', "NCRN shrub identity, distribution, and condition", 'temporary_url')
                    ,"Stems.csv"=c('Stems', "NCRN stem identity, distribution, and condition", 'temporary_url')
                    ,"Tag_History.csv"=c('Tag History', "NCRN forest vegetation tag location and history", 'temporary_url')
                    ,"Tree_Sapling_Conditions.csv"=c('Tree Sapling Conditions', 'NCRN tree sapling identity, distribution, and condition', 'temporary_url')
                    ,"Trees.csv"=c('Trees', "NCRN tree identity, distribution, and condition", 'temporary_url')
                    ,"Vines.csv"=c('Vines', 'NCRN vine identity, distribution, and host data', 'temporary_url')
                )
                ,'COVERAGE' = list(
                    'GEOGRAPHIC' = list(
                        # geographic
                        'TABLE' = "Plots.csv" # file containing geographic info
                        ,'LATITUDE' = "Latitude" # column name in 'TABLE' with latitude
                        ,'LONGITUDE' = "Longitude" # column name in 'TABLE' with longitude
                        ,'SITENAME' = "Plot_Name" # column name in 'TABLE' with site names
                    )
                    ,'TAXONOMIC' = list(
                        # taxonomic
                        'TABLE' = "CommonNames.csv" # the file(s) where scientific names are located:
                        ,'FIELD' = "Latin_Name" # the column where your scientific names are within the data files.
                    )
                    ,'TEMPORAL' = list(
                        'STARTDATE' = NA
                        ,'ENDDATE' = NA
                    )
                )
            )
            ,'ATTRIBUTES' = list(
                # data model
                # 'columnName'=list('def'='data type; description of column', 'cls'=[C, N, G, D], 'unit'=NA or [CM, DG, DL], 'dt'=NA or [YR4, MMDDYYYYSLASHES, MMDDYYYYDASHES])

                # column names where values are character datatype
                'Plot_Name'=list('def'='str; site attribute, identifier for a NCRN sampling location', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'TSN'=list('def'='int; taxon attribute, taxonomic serial number from the Integrated Taxonomic Information System (ITIS)','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Cycle'=list('def'='int; site visit attribute, a round of sampling in which each Panel is visited, one Cycle is usually four years','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'CYCLE'=list('def'='int; site visit attribute, a round of sampling in which each Panel is visited, one Cycle is usually four years','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Panel'=list('def'='int; site attribute, a subset of monitoring sites where one panel is about one-fourth of the total number of sites','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'GRTS_Order'=list('def'='int; site attribute, generalized random tessellation stratified order number, a site identifier', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'TaxonCode'=list('def'='int; NCRN taxonomic id','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'PLANTS_Code'=list('def'='str; taxon attribute, abbreviation for taxon','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Order'=list('def'='str; taxon attribute, taxonomic order','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Family'=list('def'='str; taxon attribute, taxonomic family','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Genus'=list('def'='str; taaxon attribute, taxonomic genus','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Subspecies'=list('def'='str; taxon attribute, taxonomic subspecies','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Latin_Name'=list('def'='str; taxon attribute, scientific name for taxon','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Common'=list('def'='str; taxon attribute, common name for taxon','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Species'=list('def'='str; taxon attribute, taxonomic species','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Exotic'=list('def'='bool; taxon attribute, is the taxon monitored by NCRN as an exotic', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Sensitive'=list('def'='bool; is the taxon monitored by NCRN as sensitive', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Notes'=list('def'='str; notes about a plant or site visit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Quadrat_Notes'=list('def'='str; notes about a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'CWD_Notes'=list('def'='str; notes about coarse woody debris or a site visit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Host_Tag'=list('def'='int; the tag number of the tree hosting the vine', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Host_Latin_Name'=list('def'='str; the taxonomic Latin name of the tree hosting the vine', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Host_Status'=list('def'='str; the life-cycle status of the tree hosting the vine', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Status'=list('def'='str; the life-cycle status of the sapling', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Habit'=list('def'='str; indicates the sub-protocol used to monitor the plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Condition'=list('def'='str; describes how and where the vine affects the host tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Tag'=list('def'='int; the tag number identifying an individual plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Name'=list('def'='str; the name of a group of sampling panels', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Protocol'=list('def'='str; the NCRN forest vegetation monitoring protocol version(major version . minor version . revision) under which this site visit occurred', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'DeerImpactDescription'=list('def'='str; text indicating the magnitude of deer browse','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'DataProcessingLevelDefn'=list('def'='str; text describing the quality-control status of a record', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Quadrat_Number'=list('def'='str; identifier for a quadrat at a site in form azimuth-distance from plot center', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'County'=list('def'='str; site attribute, the county in which the site exists', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'State'=list('def'='str; site attribute, the state or territory in which the site exists', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Location_Notes'=list('def'='str; site attribute, notes about a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Unit_Notes'=list('def'='str; site attribute, notes about a NPS administrative unit or park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Sapling_Notes'=list('def'='str; notes about a sapling', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'TreeVigorDescription'=list('def'='str; text describing the health of the tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'VigorClassDescription'=list('def'='str; text describing the health of the plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']]) # saplings
                ,'VigorDescription'=list('def'='str; text describing the health of the plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']]) # shrubs
                ,'Class'=list('def'='str; designates which procedure NCRN used to monitor the plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'Unit_Note'=list('def'='str; notes about the NPS administrative or Park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'X1'=list('def'='str; the status of a tag at a point in its history', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'X2'=list('def'='str; the status of a tag at a point in its history', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'X3'=list('def'='str; the status of a tag at a point in its history', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'X4'=list('def'='str; the status of a tag at a point in its history', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'X5'=list('def'='str; the status of a tag at a point in its history', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'RareSpecies'=list('def'='bool; flag that indicates whether a rare species of concern was observed during this site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])

                # column names where values are numeric datatype
                ,'Transect_Azimuth'=list('def'='int; horizontal compass bearing for a transect at a site','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']])
                ,'Diameter'=list('def'='float; length of longest lateral straight line that passes through tree-center','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
                # ,'Distance'=list('def'='', 'cls'= NA, 'unit'=NA)
                ,'Equiv_Live_DBH_cm'=list('def'='float; plant live stem equivalent diameter at breast height', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
                ,'Equiv_Dead_DBH_cm'=list('def'='float; plant dead stem equivalent diameter at breast height', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
                ,'Azimuth'=list('def'='int; horizontal compass bearing for a transect at a site','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']])
                ,'Percent_Afflicted'=list('def'='float; the percentage of a plant\'s foliage affected by a foliage condition', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Cover'=list('def'='int; the percentage of the quadrat floor covered by this taxon', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Trees'=list('def'='float; percent of plot floor covered by trees at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Rock'=list('def'='float; percent of plot floor covered by rocks at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Bryophytes'=list('def'='float; percent of plot floor covered by bryophytes at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Coarse_Woody_Debris'=list('def'='float; percent of plot floor covered by coarse woody debris at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Fine_Woody_Debris'=list('def'='float; percent of plot floor covered by fine woody debris at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Other'=list('def'='float; percent of plot floor covered by another material at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Grasses'=list('def'='float; percent of plot floor covered by grasses at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Sedges'=list('def'='float; percent of plot floor covered by sedges at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Herbs'=list('def'='float; percent of plot floor covered by herbs at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Percent_Ferns'=list('def'='float; percent of plot floor covered by ferns at a quadrat', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['PR']])
                ,'Latitude'=list('def'='float; decimal degree North latitude for a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']])
                ,'Longitude'=list('def'='float; decimal degree East longitude for a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']])
                ,'Slope'=list('def'='int; rate of change indicating the steepness of a slope', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']]) # is this actually degrees or is it percent?
                ,'Aspect'=list('def'='int; compass direction indicating the orientation of a slope', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']])
                ,'UTM_18N_NAD83_X'=list('def'='int; x-direction zone 18N universal transverse mercator coordinate for a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DL']])
                ,'UTM_18N_NAD83_Y'=list('def'='int; y-direction zone 18N universal transverse mercator coordinate for a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DL']])
                ,'Event_Count'=list('def'='int; count of sampling site visits that have occurred at a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DL']])
                ,'StemsLive'=list('def'='int; count of live stems on a sapling', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DL']])
                ,'Microplot_Number'=list('def'='int; the decimal-degree azimuth for a microplot, which serves as its identifier at a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DG']])
                ,'Height'=list('def'='float; height in centimeters of the plant from ground-level to the top of the plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
                ,'DBH'=list('def'='float; diameter at breast height of a stem in centimeters', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['CM']])
                ,'Stems'=list('def'='int; count of stems on a tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['DL']])
                ,'Distance'=list('def'='float; plant distance from plot-center in meters', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['ME']])
                ,'SumDeadBasalArea_cm2'=list('def'='float; plant dead stem basal area in square centimeters', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['SC']])
                ,'SumLiveBasalArea_cm2'=list('def'='float; plant dead stem basal area in square centimeters', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['N']], 'unit'=GLOBAL_CONSTANTS[['UNITS']][['SC']])

                # column names where values are categorical datatype
                ,'Unit_Code'=list('def'='str; site attribute, abbreviation for a NPS park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Unit_Group'=list('def'='str; site attribute, abbreviation for an area within a NPS park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Subunit_Code'=list('def'='str; site attribute, abbreviation for an area within a NPS park unit', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Frame'=list('def'='str; site attribute, groups sites to account for varying sampling effort among spatial scales','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Decay_Class'=list('def'='int; qualitative description of how advanced the decay is for a plant where 1 is low-decay and 5 is high-decay','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Woody'=list('def'='bool; taxon attribute, indicates whether the taxon was monitored by NCRN as woody','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Herbaceous'=list('def'='bool; taxon attribute, indicates whether the taxon was monitored by NCRN as herbaceous','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'TargetedHerbaceous'=list('def'='bool; taxon attribute, NCRN records percent-cover for this taxon','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Tree'=list('def'='bool; taxon attribute, indicates whether the taxon was monitored by NCRN as a tree','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Vine'=list('def'='bool; taxon attribute, indicates whether the taxon was monitored by NCRN as a vine','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Shrub'=list('def'='bool; taxon attribute, indicates whether the taxon was monitored by NCRN as a shrub','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Hollow'=list('def'='bool; indicates whether the tree was hollow','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'PicturesTaken'=list('def'='bool; site visit attribute, indicates whether digital photos were taken to document site conditions','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'CWDCheck360'=list('def'='bool; indicates whether the field crew completed the coarse woody debris procedure at azimuth 360 degrees','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'CWDCheck240'=list('def'='bool; indicates whether the field crew completed the coarse woody debris procedure at azimuth 240 degrees','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'CWDCheck120'=list('def'='bool; indicates whether the field crew completed the coarse woody debris procedure at azimuth 120 degrees','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Deer_Impact'=list('def'='int; number indicating the magnitude of deer browse','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'InvasiveEarlyDetect'=list('def'='bool; flag that indicates whether an invasive species of concern was observed during this site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                # ,'RareSpecies'=list('def'='bool; flag that indicates whether a rare species of concern was observed during this site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'PlotMaintReqd'=list('def'='bool; flag that indicates whether maintenance was not required at this site','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Verified'=list('def'='bool; site visit attribute, flag that indicates whether a second round of quality-control was completed for this site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Certified'=list('def'='bool; site visit attribute, flag that indicates whether a third round of quality-control was completed for this site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Rock_Cover'=list('def'='str; bins of percentages of plot floor covered by rocks','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Bare_Soil_Cover'=list('def'='str; bins of percentages of plot floor covered by bare soil','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Trampled'=list('def'='str; bins of percentages of plot floor trampled','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'DataProcessingLevelID'=list('def'='int; number indicating the furthest level of quality control that the record has recieved','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'DataProcessingLevelCode'=list('def'='str; abbreviation indicating the furthest level of quality control that the record has recieved','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'DataProcessingLevel'=list('def'='str; text indicating the furthest level of quality control that the record has recieved','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Condition_Description'=list('def'='str; a foliage condition affecting a plant','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Browse'=list('def'='bool; nullable, indicates whether a targeted herbaceous species was browsed by deer', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Browsable'=list('def'='bool; nullable, indicates whether a seedling at a quadrat was browsable by deer', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Browsed'=list('def'='bool; nullable, indicates whether a seedling at a quadrat was browsed by deer', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Location_Status'=list('def'='str; text indicating the most-recent status of a sampling site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'StateAbbrev'=list('def'='str; two-letter abbreviation indicating the state or territory in which the sampling site exists', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'DBH_Check'=list('def'='bool; indicates whether the diameter at breast height was double-checked in the field for quality assurance', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'VinesChecked'=list('def'='bool; indicates whether the sapling was checked for the presence of vines', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'ConditionsChecked'=list('def'='bool; indicates whether the sapling was checked for the presence of conditions and pests', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'FoliageChecked'=list('def'='bool; indicates whether the sapling was checked for the presence of foliage conditions', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'FoliageConditionsChecked'=list('def'='bool; indicates whether the sapling was checked for the presence of foliage conditions', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'SaplingVigor'=list('def'='int; numeric code that indicates the health of a sapling', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'TreeVigor'=list('def'='int; numeric code that indicates the health of a tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'VigorClass'=list('def'='str; text describing the health of the sapling', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'TreeVigorClass'=list('def'='str; text describing the health of the tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Crown_Class'=list('def'='int; numeric code that indicates canopy condition of the tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Crown_Description'=list('def'='str; text describing the canopy condition of the tree', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Pest'=list('def'='bool; indicates whether pests were observed on the plant', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Tag_Status'=list('def'='str; designates whether NCRN monitors the plant at the time the data package was produced', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])
                ,'Live'=list('def'='bool; numeric code that indicates whether the stem is alive', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['G']])

                # column names where values are date, time, or datetype type
                ,'Sample_Year'=list('def'='date; site visit attribute, the year in which the site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
                ,'Event_Year'=list('def'='date; site visit attribute, the year in which the site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
                ,'Sample_Year'=list('def'='date; site visit attribute, the year in which the site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
                ,'YearStart'=list('def'='date; site visit attribute, the earliest year in this cycle','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
                ,'YearEnd'=list('def'='date; site visit attribute, the latest year in this cycle','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
                ,'Date'=list('def'='date; site visit attribute, the date on which the site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['DT8']])
                ,'Event_Date'=list('def'='datetime; site visit attribute, the date or datetime at which a sampling site visit occurred','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['MMDDYYYHHMMSSSLASHES']])
                ,'Verified_Date'=list('def'='datetime; site visit attribute, the date or datetime at which a second round of quality-control was completed for a site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['MMDDYYYHHMMSSSLASHES']])
                ,'Certified_Date'=list('def'='datetime; site visit attribute, the date or datetime at which a third round of quality-control was completed for a site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['MMDDYYYHHMMSSSLASHES']])
                ,'Install_Date'=list('def'='datetime; site attribute, the date or datetime on which a site was established for sampling','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['MMDDYYYHHMMSSSLASHES']])
                ,'Retire_Date'=list('def'='datetime; site attribute, the date or datetime on which a site was removed from sampling','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['MMDDYYYHHMMSSSLASHES']])
                ,'DataProcessingLevelDate'=list('def'='datetime; site visit attribute, the date or datetime at which the furthest round of quality-control was completed for a site visit','cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['MMDDYYYHHMMSSSLASHES']])
                ,'Event_Date_Txt'=list('def'='date; site visit attribute, the date or datetime at which a sampling site visit occurred', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['DT8']])
                ,'Event_Earliest'=list('def'='date; site visit attribute, the date of the first sampling visit to a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['DT8']])
                ,'Earliest_Event'=list('def'='date; site visit attribute, the date of the first sampling visit to a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])
                ,'Event_Latest'=list('def'='date; site visit attribute, the date of the most recent sampling visit to a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['DT8']])
                ,'Latest_Event'=list('def'='date; site visit attribute, the date of the most recent sampling visit to a site', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['D']], 'dt'=GLOBAL_CONSTANTS[['DATETIMEFORMATS']][['YR4']])

                # constants that apply for every file
                ,'MISSINGVALUECODE' ='is blank or NA'
                ,'MISSINGVALUECODEEXPLANATION' = 'nullable field was left blank'

                # delete these once queries are updated
                # they're only here to get rid of errors so we can work on the catvars
                ,'Quadrat_Data_ID'=list('def'='str; a placeholder', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'l_Unit_Code'=list('def'='str; a placeholder', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
                ,'usys_temp_qdf_Unit_Code'=list('def'='str; a placeholder', 'cls'=GLOBAL_CONSTANTS[['DATATYPES']][['C']])
            )
            ,'CATEGORICALS' = list(
                'Frame' = list(
                    'Region'= 'Each site was equally-likely to be chosen; site was randomly selected in the National Capital Region irrespective of Park.'
                    ,'Park' ='Each site was not equally-likely to be chosen; selected to increase sampling in some Parks after random site selection for `Region`.'
                )
                ,'Decay_Class' = list(
                    '1' = "Bark: firmly attached; Color: fresh, not weathered; Surface: bark; Consistency: solid; Shape: unchanged; Small branches: present; Moss: absent; Sapwood: sound"
                    ,'2' = "Bark: not firmly attached; Color: weathered; Surface: Hard wood or decaying bark; Consistency: solid; Shape: unchanged; Small branches: may be present; Moss: absent; Sapwood: may be decayed or sound"
                    ,'3' = "Bark: absent; Color: bleached or brown depending on type of rot; Surface: soft wood; Consistency: firm but will compress or shred; Shape: unchanged; Small branches: absent; Moss: absent; Sapwood: decayed"
                    ,'4' = "Bark: absent; Color: bleached or brown depending on type of rot; Surface: spongy or chunky powdered wood; Consistency: not a solid piece, but some solid pieces remain, will crush; Shape: may be oval; Small branches: absent; Moss: present; Sapwood: very decyaed"
                    ,'5' = "Bark: absent; Color: bleached or brown depending on type of rot; Surface: powdered wood; Consistency: powdery or chunky; Shape: flattened; Small branches: absent; Moss: present; Sapwood: not discernable"
                )
                ,'Rock_Cover'=list(
                    '<1'='Forest floor cover is less than 1% rock'
                    ,'1-5'='Forest floor cover is 1 to 5% rock'
                    ,'5-25'='Forest floor cover is 5 to 25% rock'
                    ,'25-50'='Forest floor cover is 25 to 50% rock'
                    ,'50-75'='Forest floor cover is 50 to 75% rock'
                    ,'75-100'='Forest floor cover is 75 to 100% rock'
                )
                ,'Tree' = list(
                    '0' = 'NCRN does not monitor this taxon as a tree'
                    ,'1' = 'NCRN monitors this taxon as a tree'
                )
                ,'Woody' = list(
                    '0' = 'NCRN does not monitor this taxon as a tree'
                    ,'1' = 'NCRN monitors this taxon as a tree'
                )
                ,'Herbaceous' = list(
                    '0' = 'NCRN does not monitor this taxon as a herbaceous plant'
                    ,'1' = 'NCRN monitors this taxon as a herbaceous plant'
                )
                ,'TargetedHerbaceous' = list(
                    '0' = 'NCRN does not monitor this taxon as a targeted herbaceous plant'
                    ,'1' = 'NCRN monitors this taxon as a targeted herbaceous plant'
                )
                ,'Vine' = list(
                    '0' = 'NCRN does not monitor this taxon as a vine'
                    ,'1' = 'NCRN monitors this taxon as a vine'
                )
                ,'Shrub' = list(
                    '0' = 'NCRN does not monitor this taxon as a shrub'
                    ,'1' = 'NCRN monitors this taxon as a shrub'
                )
                ,'Hollow' = list(
                    '0' = 'The plant was not hollow'
                    ,'1' = 'The plant was hollow'
                )
                ,'PicturesTaken' = list(
                    '0' = 'Pictures were not taken to document site conditions'
                    ,'1' = 'Pictures were taken to document site conditions'
                )
                ,'CWDCheck360' = list(
                    '0' = 'the field crew did not complete the coarse woody debris procedure at azimuth 360 degrees'
                    ,'1' = 'the field crew completed the coarse woody debris procedure at azimuth 360 degrees'
                )
                ,'CWDCheck240' = list(
                    '0' = 'the field crew did not complete the coarse woody debris procedure at azimuth 240 degrees'
                    ,'1' = 'the field crew completed the coarse woody debris procedure at azimuth 240 degrees'
                )
                ,'CWDCheck120' = list(
                    '0' = 'the field crew did not complete the coarse woody debris procedure at azimuth 120 degrees'
                    ,'1' = 'the field crew completed the coarse woody debris procedure at azimuth 120 degrees'
                )
                ,'InvasiveEarlyDetect' = list(
                    '0' = 'No invasive species of concern were observed during this site visit'
                    ,'1' = 'One or more invasive species of concern were observed during this site visit'
                )
                ,'RareSpecies' = list(
                    '0' = 'No rare species of concern were observed during this site visit'
                    ,'1' = 'One or more rare species of concern were observed during this site visit'
                )
                ,'PlotMaintReqd' = list(
                    '0' = 'Maintenance was not required at this site'
                    ,'1' = 'Maintenance was  required at this site'
                )
                ,'Verified' = list(
                    '0' = 'A second round of quality-control was not completed for this site visit'
                    ,'1' = 'A second round of quality-control was completed for this site visit'
                )
                ,'Certified' = list(
                    '0' = 'A third round of quality-control was not completed for this site visit'
                    ,'1' = 'A third round of quality-control was completed for this site visit'
                )
                ,'Browse' = list(
                    '0' = 'Targeted herbaceous species was not browsed by deer'
                    ,'1' = 'Targeted herbaceous species was browsed by deer'
                )
                ,'Browsable' = list(
                    '0' = 'Seedling was not browseable by deer'
                    ,'1' = 'Seedling was browseable by deer'
                    ,'No' = 'Seedling was not browseable by deer'
                    ,'Yes' = 'Seedling was browseable by deer'
                    ,'unk' = 'It was not clear whether the seedling was browsable by dear'
                )
                ,'Browsed' = list(
                    '0' = 'Seedling was not browsed by deer'
                    ,'1' = 'Seedling was browsed by deer'
                    ,'No' = 'Seedling was not browsed by deer'
                    ,'Yes' = 'Seedling was browsed by deer'
                    ,'unk' = 'It was not clear whether the seedling was browsed by dear'
                )
                ,'Pests' = list(
                    '0' = 'Pests were not observed on the plant'
                    ,'1' = 'Pests were observed on the plant'
                )
                ,'Live' = list(
                    '0' = 'The stem was not alive'
                    ,'1' = 'The stem was alive'
                )
                ,'Deer_Impact' = list(
                    '-1' = 'Not measured'
                    ,'1' = 'Very Low Impact'
                    ,'2' = 'Low Impact'
                    ,'3' = 'Moderate Impact'
                    ,'4' = 'High Impact'
                    ,'5' = 'Very High Impact'
                )
                ,'Plot_Floor' = list(
                    '<1' = 'less than 1 percent'
                    ,'1-5' = '1 to 5 percent'
                    ,'5-25' = '5 to 25 percent'
                    ,'25-50' = '25 to 50 percent'
                    ,'50-75' = '50 to 75 percent'
                    ,'75-100' = '75 to 100 percent'
                )
                ,'Bare_Soil_Cover' = list(
                    '<1' = 'less than 1 percent'
                    ,'1-5' = '1 to 5 percent'
                    ,'5-25' = '5 to 25 percent'
                    ,'25-50' = '25 to 50 percent'
                    ,'50-75' = '50 to 75 percent'
                    ,'75-100' = '75 to 100 percent'
                )
                ,'Trampled' = list(
                    '<1' = 'less than 1 percent'
                    ,'1-5' = '1 to 5 percent'
                    ,'5-25' = '5 to 25 percent'
                    ,'25-50' = '25 to 50 percent'
                    ,'50-75' = '50 to 75 percent'
                    ,'75-100' = '75 to 100 percent'
                )
                ,'DataProcessingLevelID' = list(
                    '1' = 'Raw: Data in their state of original collection, either in the form of paper or electronic field forms, electronic sensor files, or digital media (photo, video, or audio). These data generally have been collected following some QA procedures, but have not undergone any QC procedures.'
                    ,'2' = 'Provisional: Data that have undergone all planned QA procedures, have been entered into the system of record, and have passed verification procedures to ensure that data in the system of record match source data (field forms, sensor data files, etc.). Provisional data have not undergone all QC procedures.'
                    ,'3' = 'Accepted: Data that have undergone all QA and QC procedures as defined in a published protocol and associated SOPs. Used in cases where a Quality Assurance Plan (QAP) has not been developed and approved.'
                    ,'4' = 'Pre-Certified: Data within a system of record that have undergone defined minimum levels of QC as defined in the Quality Assurance Plan (QAP), rendering the data suitable for use for a limited set of designated or defined purposes only. The QC procedures that have been performed are communicated clearly to the end user. In general, this status should only be used in cases where data are routinely used to support park management decisions before certification can be completed.'
                    ,'5' = 'Certified: Data have been through all QC procedures as outlined in the published protocol and the associated published Quality Assurance Plan (QAP). Data either meet the documented quality standards, or data that do not meet the standards are appropriately identified at the observation level; procedures for data collection, processing, and transformation have been documented in appropriate metadata formats; data are suitable for use.'
                )
                ,'DataProcessingLevelCode' = list(
                    'R' = 'Raw: Data in their state of original collection, either in the form of paper or electronic field forms, electronic sensor files, or digital media (photo, video, or audio). These data generally have been collected following some QA procedures, but have not undergone any QC procedures.'
                    ,'P' = 'Provisional: Data that have undergone all planned QA procedures, have been entered into the system of record, and have passed verification procedures to ensure that data in the system of record match source data (field forms, sensor data files, etc.). Provisional data have not undergone all QC procedures.'
                    ,'A' = 'Accepted: Data that have undergone all QA and QC procedures as defined in a published protocol and associated SOPs. Used in cases where a Quality Assurance Plan (QAP) has not been developed and approved.'
                    ,'PC' = 'Pre-Certified: Data within a system of record that have undergone defined minimum levels of QC as defined in the Quality Assurance Plan (QAP), rendering the data suitable for use for a limited set of designated or defined purposes only. The QC procedures that have been performed are communicated clearly to the end user. In general, this status should only be used in cases where data are routinely used to support park management decisions before certification can be completed.'
                    ,'C' = 'Certified: Data have been through all QC procedures as outlined in the published protocol and the associated published Quality Assurance Plan (QAP). Data either meet the documented quality standards, or data that do not meet the standards are appropriately identified at the observation level; procedures for data collection, processing, and transformation have been documented in appropriate metadata formats; data are suitable for use.'
                )
                ,'DataProcessingLevel' = list(
                    'Raw' = 'Raw: Data in their state of original collection, either in the form of paper or electronic field forms, electronic sensor files, or digital media (photo, video, or audio). These data generally have been collected following some QA procedures, but have not undergone any QC procedures.'
                    ,'Provisional' = 'Provisional: Data that have undergone all planned QA procedures, have been entered into the system of record, and have passed verification procedures to ensure that data in the system of record match source data (field forms, sensor data files, etc.). Provisional data have not undergone all QC procedures.'
                    ,'Accepted' = 'Accepted: Data that have undergone all QA and QC procedures as defined in a published protocol and associated SOPs. Used in cases where a Quality Assurance Plan (QAP) has not been developed and approved.'
                    ,'Pre-Certified' = 'Pre-Certified: Data within a system of record that have undergone defined minimum levels of QC as defined in the Quality Assurance Plan (QAP), rendering the data suitable for use for a limited set of designated or defined purposes only. The QC procedures that have been performed are communicated clearly to the end user. In general, this status should only be used in cases where data are routinely used to support park management decisions before certification can be completed.'
                    ,'Certified' = 'Certified: Data have been through all QC procedures as outlined in the published protocol and the associated published Quality Assurance Plan (QAP). Data either meet the documented quality standards, or data that do not meet the standards are appropriately identified at the observation level; procedures for data collection, processing, and transformation have been documented in appropriate metadata formats; data are suitable for use.'
                )
                ,'Condition_Description' = list(
                    'Holes' = 'Holes are present in plant leaves.'
                    ,'Other' = 'Another condition was observed for this plant and described elsewhere in the site visit.'
                    ,'Small leaves' = 'A condition in which plant leaves do not reach their full size.'
                    ,'Chlorosis' = 'A condition in which plant leaves produce insufficient chlorophyll; pale, yellow or yellow-white leaves.'
                    ,'Wilting' = 'A condition in which plant leaves or stems droop or are limp.'
                    ,'Necrosis' = 'A condition in which plant cells die prematurely; brown or black spots.'
                )
                ,'Location_Status' = list(
                    'Active' = 'NCRN monitors this site at the time the data package was published'
                    ,'Proposed' = 'NCRN intends to begin monitoring the site at the time the data package was published'
                    ,'Retired' = 'NCRN stopped monitoring this site on or before the data package was published'
                )
                ,'StateAbbrev' = list(
                    'MD'='Maryland'
                    ,'DC'='District of Columbia'
                    ,'VA'='Virginia'
                    ,'WV'='West Virginia'
                )
                ,'DBH_Check'=list(
                    '0'='Sapling diameter at breast height was not double-checked for quality assurance'
                    ,'1'='Sapling diameter at breast height not double-checked for quality assurance'
                )
                ,'VinesChecked'=list(
                    '0'='The sapling was not checked for the presence of vines'
                    ,'1'='The sapling was checked for the presence of vines'
                )
                ,'ConditionsChecked'=list(
                    '0'='The sapling was not checked for the presence of conditions and pests'
                    ,'1'='The sapling was checked for the presence of conditions and pests'
                )
                ,'FoliageChecked'=list(
                    '0'='The sapling was not checked for the presence of foliage conditions'
                    ,'1'='The sapling was checked for the presence of foliage conditions'
                )
                ,'FoliageConditionsChecked'=list(
                    '0'='The sapling was not checked for the presence of foliage conditions'
                    ,'1'='The sapling was checked for the presence of foliage conditions'
                )
                ,'Pest'=list(
                    '0'='The plant was not checked for the presence of pests'
                    ,'1'='The plant was checked for the presence of pests'
                )
                ,'SaplingVigor'=list(
                    '0'='Sapling vigor not recorded'
                    ,'1'='Healthy: in reasonably good health with <10% missing/damaged crown, branch or twig mortality, discoloration, or dwarfed leaves present'
                    ,'2'='Light Decline: Branch mortality, twig dieback, foliage discoloration, and/or dwarfed leaves are present on 10 to 25% of the plant'
                    ,'3'='Moderate Decline: Branch mortality, twig dieback, foliage discoloration and/or dwarfed leaves on 26 to 50% of the plant'
                    ,'4'='Severe Decline: More than half of the crown is missing, damaged, or contains branch mortality, dieback, discoloration or leaf dwarfing, but foliage still present to indicate that the plant is alive'
                    ,'5'='Functionally Dead: Majority of the crown branches are missing, dead, or leaf-less and/or phloem under bark has brown streaks'
                )
                ,'TreeVigor'=list(
                    '0'='Tree vigor not recorded'
                    ,'1'='Tree appears to be in reasonably good health with <10% missing/damaged crown, branch or twig mortality, discoloration, or dwarfed leaves present.'
                    ,'2'='Less than 25% of the crown is missing or damaged. Branch mortality, twig dieback, foliage discoloration, and/or dwarfed leaves are present on 10 to 25% of the crown.'
                    ,'3'='Branch mortality, twig dieback, foliage discoloration and/or dwarfed leaves on 26 to 50% of the crown. Between 26 and 50% of the crown is missing or damaged.'
                    ,'4'='More than half of the crown is missing, damaged, or contains branch mortality, dieback, discoloration or leaf dwarfing, but foliage still present to indicate that the tree is alive.'
                    ,'5'='There may be a few epicormic shoots on the bole, but the vast majority of the crown branches are missing or dead and leaf-less. Phloem under bark has brown streaks.'
                )
                ,'TreeVigorClass'=list(
                    'Healthy'='Tree appears to be in reasonably good health with <10% missing/damaged crown, branch or twig mortality, discoloration, or dwarfed leaves present.'
                    ,'Light Decline'='Less than 25% of the crown is missing or damaged. Branch mortality, twig dieback, foliage discoloration, and/or dwarfed leaves are present on 10 to 25% of the crown.'
                    ,'Moderate Decline'='Branch mortality, twig dieback, foliage discoloration and/or dwarfed leaves on 26 to 50% of the crown. Between 26 and 50% of the crown is missing or damaged.'
                    ,'Severe Decline'='More than half of the crown is missing, damaged, or contains branch mortality, dieback, discoloration or leaf dwarfing, but foliage still present to indicate that the tree is alive.'
                    ,'Functionally Dead'='There may be a few epicormic shoots on the bole, but the vast majority of the crown branches are missing or dead and leaf-less. Phloem under bark has brown streaks.'
                )
                ,'VigorClass'=list(
                    'Healthy'='Tree appears to be in reasonably good health with <10% missing/damaged crown, branch or twig mortality, discoloration, or dwarfed leaves present.'
                    ,'Light Decline'='Less than 25% of the crown is missing or damaged. Branch mortality, twig dieback, foliage discoloration, and/or dwarfed leaves are present on 10 to 25% of the crown.'
                    ,'Moderate Decline'='Branch mortality, twig dieback, foliage discoloration and/or dwarfed leaves on 26 to 50% of the crown. Between 26 and 50% of the crown is missing or damaged.'
                    ,'Severe Decline'='More than half of the crown is missing, damaged, or contains branch mortality, dieback, discoloration or leaf dwarfing, but foliage still present to indicate that the tree is alive.'
                    ,'Functionally Dead'='There may be a few epicormic shoots on the bole, but the vast majority of the crown branches are missing or dead and leaf-less. Phloem under bark has brown streaks.'
                )
                ,'Crown_Class'=list(
                    '1'='Open-grown: Crown has received full sunlight from above and all sides through most of its life, particularly during early development.'
                    ,'2'='Dominant: Crown extends above canopy, receiving full light from above and some light from sides. Taller than the average tree in stand and has well-developed crown.'
                    ,'3'='Co-dominant: Crown at the general level of the canopy, receiving full light from above but little direct light from sides.'
                    ,'4'='Intermediate: Tree is shorter than co-dominant trees but with a crown that extends into the general canopy. Crown receives little direct light from above and none from the side.'
                    ,'5'='Overtopped: Crown is entirely below the general level of the canopy and receives no direct sunlight.'
                    ,'6'='Light Gap Exploiter: Tree which receives full sunlight from above and is in a light gap in the canopy but is shorter than the surrounding canopy.'
                    ,'7'='Edge Tree: Tree below canopy height, but receives direct sunlight due to its position on the edge of the forest.'
                )
                ,'Crown_Class'=list(
                    'Open-grown'='Crown has received full sunlight from above and all sides through most of its life, particularly during early development.'
                    ,'Dominant'='Crown extends above canopy, receiving full light from above and some light from sides. Taller than the average tree in stand and has well-developed crown.'
                    ,'Co-dominant'='Crown at the general level of the canopy, receiving full light from above but little direct light from sides.'
                    ,'Intermediate'='Tree is shorter than co-dominant trees but with a crown that extends into the general canopy. Crown receives little direct light from above and none from the side.'
                    ,'Overtopped'='Crown is entirely below the general level of the canopy and receives no direct sunlight.'
                    ,'Light Gap Exploiter'='Tree which receives full sunlight from above and is in a light gap in the canopy but is shorter than the surrounding canopy.'
                    ,'Edge Tree'='Tree below canopy height, but receives direct sunlight due to its position on the edge of the forest.'
                )
                ,'Crown_Description'=list(
                    'Open-grown'='Crown has received full sunlight from above and all sides through most of its life, particularly during early development.'
                    ,'Dominant'='Crown extends above canopy, receiving full light from above and some light from sides. Taller than the average tree in stand and has well-developed crown.'
                    ,'Co-dominant'='Crown at the general level of the canopy, receiving full light from above but little direct light from sides.'
                    ,'Intermediate'='Tree is shorter than co-dominant trees but with a crown that extends into the general canopy. Crown receives little direct light from above and none from the side.'
                    ,'Overtopped'='Crown is entirely below the general level of the canopy and receives no direct sunlight.'
                    ,'Light Gap Exploiter'='Tree which receives full sunlight from above and is in a light gap in the canopy but is shorter than the surrounding canopy.'
                    ,'Edge Tree'='Tree below canopy height, but receives direct sunlight due to its position on the edge of the forest.'
                )
                ,'Tag_Status'=list(
                    'Tree'='NCRN tagged this plant and monitors it as a tree'
                    ,'Sapling'='NCRN tagged this plant and monitors it as a sapling'
                    ,'Inactive (In Field)'='NCRN tagged this plant but no longer monitors it and the tag is still in the field'
                    ,'Inactive (Lost)'='NCRN tagged this plant but no longer monitors it and the disposition of the tag is unknown'
                    ,'Retired (In Office)'='NCRN tagged this plant but no longer monitors it and the tag is in the office'
                )
                ,'Unit_Code'=list(
                    'ANTI'='Antietam National Battlefield'
                    ,'CATO'='Catoctin Mountain Park'
                    ,'CHOH'='Chesapeake and Ohio Canal National Historical Park'
                    ,'GWMP'='George Washington Memorial Parkway'
                    ,'HAFE'='Harpers Ferry National Historical Park'
                    ,'MANA'='Manassas National Battlefield Park'
                    ,'MONO'='Monocacy National Battlefield'
                    ,'NACE'='National Capital Parks-East'
                    ,'PRWI'='Prince William Forest Park'
                    ,'ROCR'='Rock Creek Park'
                    ,'WOTR'='Wolf Trap National Park for the Performing Arts'
                )
                ,'Subunit_Code'=list(
                    'na'='none'
                    ,'ANAC'='Anacostia Park'
                    ,'BAEA'='Bald Eagle Hill'
                    ,'BAWA'='Baltimore Washington Parkway'
                    ,'FOCI'='Fort Circle Parks'
                    ,'FODU'='Fort Dupont'
                    ,'FOMA'='Fort Mahan'
                    ,'FOWA'='Fort Washington'
                    ,'GOMI'='Gold Mine Tract'
                    ,'GREE'='Greenbelt Park'
                    ,'GRFA'='Great Falls Park'
                    ,'KEPA'='Kenilworth Park'
                    ,'OXHI'='Oxon Cove Park and Oxon Hill Run'
                    ,'PISC'='Piscataway Park'
                    ,'SHEP'='Shepard Parkway'
                    ,'SUIT'='Suitland Parkway'
                    ,'THIS'='Theodore Roosevelt Island'
                    ,'TURU'='Turkey Run'
                )
                ,'Unit_Group'=list(
                    'ANTI'='Antietam National Battlefield'
                    ,'BOHE'='HAFE- Bolivar Heights'
                    ,'BRUN'='CHOH- Brunswick Region'
                    ,'CATO'='Catoctin Mountain Park'
                    ,'CUMB'='CHOH- Cumberland Region'
                    ,'GREE'='NACE- Greenbelt Park'
                    ,'LOHE'='HAFE- Loudon Heights'
                    ,'MAHE'='HAFE- Maryland Heights'
                    ,'MANA'='Manassas National Battlefield Park'
                    ,'MONO'='Monocacy National Battlefield'
                    ,'NACE'='National Capital Parks-East'
                    ,'PISC'='NACE- Piscataway Park'
                    ,'POGO'='CHOH GWMP- Potomac Gorge'
                    ,'PRWI'='Prince William Forest Park'
                    ,'ROCR'='Rock Creek Park'
                    ,'SHHI'='HAFE- Short Hill'
                    ,'SHIS'='HAFE- Island'
                    ,'TIDE'='GWMP- Tidal Areas'
                    ,'WILL'='CHOH- Williamsburg Region'
                    ,'WOTR'='Wolf Trap National Park for the Performing Arts'
                )
            )
            ,'BLANKS' =  c( # columns to blank-out
                'RareSpecies'
                ,'Quadrat_Notes'
                ,'Location_Notes'
                ,'CWD_Notes'
                ,'Unit_Note'
                ,'Sapling_Notes'
                ,'Notes'
            )
        )
        ,'BSS' = list(
            'CORE' = list()
            ,'PACKAGE' = list(
                # package-level CONSTANTS
                'DATA_TYPE' = "ongoing"
                ,'DATA_FILES' = list(
                    # data files, plain-language names, and descriptions
                    # e.g., CommonNames.csv -> 'CommonNames'=c('Common Names', "Common and taxonomical names of NCRN forest vegetation", 'temporary_url')
                    'wqp.csv'= c('Common Names', "Common and taxonomical names of NCRN forest vegetation", 'temporary_url')
                    ,'ncrnwater_metadata.csv' = c("Coarse Woody Debris", "NCRN coarse woody debris data", 'temporary_url')
                )
                # geographic
                ,'DATA_COORDINATES_TABLE' <- "tbd"
                ,'DATA_LATITUDE' <- "tbd"
                ,'DATA_LONGITUDE' <- "tbd"
                ,'DATA_SITENAME' <- "tbd"
                # taxonomic
                ,'DATA_TAXA_TABLES' <- "CommonNames.csv" # the file(s) where scientific names are located:
                ,'DATA_TAXA_FIELDS' <- "Latin_Name" # the column where your scientific names are within the data files.
            )
            ,'ATTRIBUTES' = list()
            ,'CATEGORICALS' = list()
            ,'BLANKS' = c()
        )
        ,'AMPHIBIANS' = list(
            'CORE' = list()
            ,'ATTRIBUTES' = list()
            ,'CATEGORICALS' = list()
            ,'BLANKS' = c()
        )
        ,'BIRDS' = list(
            'CORE' = list()
            ,'ATTRIBUTES' = list()
            ,'CATEGORICALS' = list()
            ,'BLANKS' = c()
        )
    )
)
