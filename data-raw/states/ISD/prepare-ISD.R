# ISD Preparation Script

# This is a template for importing, cleaning, and exporting data
# ready for the many packages universe

# Stage one: Collecting data
# ISD <- readxl::read_excel("data-raw/states/ISD/ISD+V2.xlsx")
# ISD <- readxl::read_excel("data-raw/states/ISD/isd_2_2_update.xlsx")
ISD <- readr::read_csv("data-raw/states/ISD/isd_2_2_update_reversedates.csv",
                        na= c("", "NA", "-9"))

# Stage two: Correcting data
# Converts "D M S H" text, e.g. "48 51 24 N", to signed decimal degrees.
# Stops on any value in another form, so that no coordinate is lost silently.
dms_to_decimal <- function(x) {
  parts <- stringi::stri_match_first_regex(
    stringi::stri_trim_both(x),
    "^(\\d+(?:\\.\\d+)?) (\\d+(?:\\.\\d+)?) (\\d+(?:\\.\\d+)?) ([NSEWnsew])$")
  bad <- !is.na(x) & is.na(parts[, 1])
  if (any(bad)) stop("Coordinates not in 'D M S H' form: ",
                     paste(unique(x[bad]), collapse = ", "))
  deg <- as.numeric(parts[, 2]); min <- as.numeric(parts[, 3])
  sec <- as.numeric(parts[, 4])
  if (any(min >= 60 | sec >= 60, na.rm = TRUE))
    stop("Coordinates with minutes or seconds of 60 or more: ",
         paste(unique(x[which(min >= 60 | sec >= 60)]), collapse = ", "))
  sign <- ifelse(toupper(parts[, 5]) %in% c("S", "W"), -1, 1)
  round(sign * (deg + min / 60 + sec / 3600), 5)
}

# In this stage you will want to correct the variable names and
# formats of the 'ISD' object until the object created
# below (in stage three) passes all the tests.
ISD <- tibble::as_tibble(ISD) |>
  # standardizing State Name
  dplyr::mutate(StateName = stringi::stri_trans_totitle(as.character(StateName))) |>
  manydata::transmutate(StateNameAlt = stringi::stri_trans_totitle(as.character(OtherName))) |>
  # standardizing ID vars
  dplyr::rename(cowNR = COWNum, cowID = COWID) |>
  # ISD gives a numeric region code, not a region name as states$GGO does,
  # so it keeps its own name, like ISD_Category
  dplyr::rename(ISD_Region = Region) |>
  # COW numbers are whole numbers; integer as in states$GW
  dplyr::mutate(cowNR = as.integer(cowNR)) |>
  # standardizing coordinates
  # ISD gives degrees, minutes, and seconds as text, e.g. "48 51 24 N".
  # These are converted to decimal degrees, with north and east positive,
  # to match states$GGO.
  dplyr::mutate(Latitude = dms_to_decimal(Latitude),
                Longitude = dms_to_decimal(Longitude)) |>
  # ISD's "Dahomey" is the Fon kingdom (1715-1894), coded DAH. The name
  # "Dahomey" alone codes as BEN, since the Republic of Benin had that name
  # from 1960 to 1975.
  dplyr::mutate(StateName = dplyr::if_else(StateName == "Dahomey",
                                           "Kingdom of Dahomey", StateName)) |>
  dplyr::mutate(stateID = code_states(StateName)) |>
  # standardizing Begin and End dates
  # Begin is the extended start date (EStart) where there is one, else Start.
  # Its ambiguity flag is the flag of the date that is used. A missing flag
  # is not ambiguous: `%in% 1` gives FALSE for NA, where `== 1` gives NA.
  dplyr::mutate(Begin_Am = dplyr::if_else(!is.na(EStart), EStart_Am, Start_Am) %in% 1) |>
  manydata::transmutate(Begin = messydates::as_messydate(dplyr::coalesce(as.character(EStart),
                                                                         as.character(Start)))) |>
  # Ambiguous dates (`*_Am == 1`) are tagged as uncertain for the whole date,
  # e.g. "1815?", and the last date of the data is left open, "2016-12-31..".
  # `ifelse()` works on character vectors here, since it drops the mdate class.
  dplyr::mutate(Begin = messydates::as_messydate(
                  ifelse(Begin_Am,
                         as.character(messydates::tag_uncertain(Begin, component = "date")),
                         as.character(Begin))),
                End = messydates::as_messydate(End),
                End = messydates::as_messydate(
                  ifelse(End_Am %in% 1,
                         as.character(messydates::tag_uncertain(End, component = "date")),
                         as.character(End))),
                StateName = stringi::stri_replace_all_regex(StateName, "/", ", "),
                End = messydates::as_messydate(
                  ifelse(as.character(End) == "2016-12-31",
                         as.character(messydates::tag_after(End)),
                         as.character(End)))) |>
  # The Benin Empire begins with the first Oba, Eweka I, about 1180 to 1201.
  # ISD gives "?1473", the last year of Oba Ewuare in the usual king list.
  # Oral tradition dates Eweka I to about 1180, the king lists to about 1200,
  # and Britannica dates the kingdom from about 1201. So Begin is the
  # approximate range "~1180..1201".
  dplyr::mutate(Begin = messydates::as_messydate(
                  ifelse(stateID == "BNE", "~1180..1201", as.character(Begin)))) |>
  # Dropping unnecessary columns
  dplyr::relocate(stateID, StateName, Begin, End, StateNameAlt,
                  Latitude, Longitude, StartType, EndType, cowID, cowNR) |>
  dplyr::select(-dplyr::matches("Destination"), -Begin_Am) |>
  # Arrange observations
  dplyr::arrange(Begin, stateID)

# manydata and manypkgs include several other
# functions that should help cleaning and
# standardizing your data.
# Please see the vignettes or website for more details.
# Stage three: Connecting data
# Next run the following line to make ISD available within the package.
manypkgs::export_data(ISD, datacube = "states",
                      URL = "http://www.ryan-griffiths.com/data")
# This function also does two additional things.
# First, it creates a set of tests for this object to ensure adherence
# to certain standards. You can hit Cmd-Shift-T (Mac) or Ctrl-Shift-T (Windows)
# to run these tests locally at any point. Any test failures should be pretty
# self-explanatory and may require you to return to stage two and further clean,
# standardize, or wrangle your data into the expected format.
# Second, it also creates a documentation file for you to fill in.
# Please make sure that you cite any sources appropriately and fill in as
# much detail about the variables etc as possible.
