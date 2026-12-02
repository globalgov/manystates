# Changelog

## manystates 1.1.0

### Package

- Updated `prchecks.yml` and `pushrelease.yml` to the
  [manydata](https://www.manydata.ch/) workflows
  - PRs into `main` also run lintr, spelling, revdep, and metadata
    checks
  - Releases are tagged with the `DESCRIPTION` version, with notes from
    NEWS
  - The revdep check fails when a package cannot be downloaded or
    checked
  - Releases run only after every build, and a rerun reuses its own tag
- Removed `prcommands.yml`, as a comment trigger can run with a write
  token
- Updated CONTRIBUTING with the rules specific to
  [manystates](https://globalgov.github.io/manystates/)
- Renamed the dataset test files to `test-states_<dataset>.R`
- Changed the preparation scripts to use the native pipe `|>`
- Removed trailing spaces, tabs, and blank end lines from the R files

### Data

- Fixed the `states` help page, which described `HUGGO` in place of
  `GGO`
- Changed `states` to be saved with
  [messydates](https://globalgov.github.io/messydates/) 1.2.0
  - `Begin` and `End` are now of class `c("mdate", "vctrs_vctr")`
  - `states$GGO` Italy begins `-0752`, not `-0753`, in ISO 8601
    numbering
  - `states$ISD` uncertain years print as, e.g., `?0800`, not `0800?`
- Fixed the ISD and GW preparation scripts for
  [messydates](https://globalgov.github.io/messydates/) 1.2.0
  - The ISD script lost uncertain dates, and now uses `tag_uncertain()`
  - Both use the `tag_*()` functions in place of the deprecated names
- Updated the GGO codebook to explain years before the common era
- Changed shared `states` variables to one type, so
  `consolidate(states)` works
  - `Latitude` and `Longitude` in `states$ISD` are decimal degrees, not
    text
  - `cowNR` is integer in `states$ISD` (was double) and `states$GW` (was
    text)
- Renamed `states$ISD$Region` to `ISD_Region`, as it holds a numeric ISD
  code
- Fixed the 217 `states$ISD` rows that had no `Begin` date
  - The ISD script lost `Begin` where `EStart_Am` was missing
  - `Begin` is uncertain only where the date that it uses is ambiguous
- Fixed `states$GGO` capital coordinates in 44 rows of 35 states
  - 24 pointed at a place of the same name elsewhere, e.g. Monaco at
    Munich
  - 20 pointed at a country centre, e.g. the Dominican Republic
- Fixed `states$GGO` capital names
  - St. Vincent and the Grenadines is Kingstown, not Saint-Pierre
  - Kosovo is Pristina, not Kosovo
  - Texas (1836) is Columbia, not Colombia
  - Zululand (1829) is uMgungundlovu, with emaKhosini as `CapitalAlt`
- Fixed the Benin Empire and Dahomey in `states$ISD`, which were coded
  `BEN`
  - The Benin Empire is `BNE` and begins `~1180..1201`, not `?1473`
  - Dahomey is `DAH`, and is renamed the Kingdom of Dahomey

### Functions

- Fixed
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  to code the Benin Empire as `BNE` and Dahomey as `DAH`
  - “Dahomey” alone is still `BEN`, the name of Benin from 1960 to 1975

## manystates 1.0.3

CRAN release: 2025-10-20

### Package

- Improved README to reveal generated state names

### Functions

- Fixed
  [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
  to avoid generation failure on rare edge cases
- Improved
  [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
  to avoid preposition repetitions, prepositions beginning or ending
  state names, and other issues
- Note that
  [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
  no longer uses the Markov chain approach advertised in the previous
  version, but generates more realistic names overall
- Improved
  [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
  to include modifying prefixes according to real-world distributions

## manystates 1.0.2

CRAN release: 2025-10-14

### Package

- Fixed DESCRIPTION Description

### Functions

- Fixed lack of return documentation for
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)

## manystates 1.0.1

### Package

- Fixed README and DESCRIPTION issues

## manystates 1.0.0

### Package

- Dropped unnecessary dependencies for CRAN submission
- Added more description of included data and functions to the README
  (closed [\#78](https://github.com/globalgov/manystates/issues/78))
- Added funding details to the README
- Package still under development but considered stable (closed
  [\#76](https://github.com/globalgov/manystates/issues/76))
- Fixed code coverage
- Updated CITATION

### Data

- Improved `states$GW`
  - Fixed GW preparation script so that `$stateID` is coded correctly
  - Added `$StateNameAlt` from secondary labels in parentheses
- Improved `states$ISD`
  - Updated ISD to version 2.2
  - Fixed ISD preparation script so that `$Begin` and `$End` are coded
    correctly
- Improved `states$GGO`
  - Renamed from `states$HUGGO` to reflect new name of the dataset
  - Simplified GGO preparation script by exporting and working on clean
    csv
  - Fixed current states ending as 9999-12-31 (closed
    [\#85](https://github.com/globalgov/manystates/issues/85))
  - Removed ~64 duplicated or overlapping records (closed
    [\#84](https://github.com/globalgov/manystates/issues/84))
  - Added details on many states (closed
    [\#83](https://github.com/globalgov/manystates/issues/83), thanks
    [@myevrard](https://github.com/myevrard))
  - Added a codebook vignette for `states$GGO` (closed
    [\#87](https://github.com/globalgov/manystates/issues/87))

### Functions

- Improved
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  - Now uses [stringi](https://stringi.gagolewski.com/) exclusively
  - Fixed Burgundy (BOU) identification in
    [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
    (fixed [\#79](https://github.com/globalgov/manystates/issues/79))
  - Fixed various negative lookup bugs in regex patterns for e.g. Korea
  - Added 172 new regex patterns to
    [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  - Added tests for
    [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
    that cover all datasets in `states`
  - Added tests to make sure that no ISO reserved codes assigned
  - Added tests to make sure that all states identified uniquely
- Improved
  [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
  - Now uses [stringi](https://stringi.gagolewski.com/) exclusively
  - Added
    [`syllabise_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
    for splitting state names into syllables
  - Improved state name generation algorithm to be based off of a Markov
    chain of syllables
  - Improved state name generation algorithm to better match the length
    distribution of real state names
  - Added checks to avoid generating existing, duplicate, or awkward
    state names
  - Added tests for
    [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
- Added `filter_datacube()` in [manydata](https://www.manydata.ch/) to
  filter the state system by a given year (closed
  [\#77](https://github.com/globalgov/manystates/issues/77))

## manystates 0.3.1

### Package

- Moved
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  function from `{manypkgs}` to be user-facing
- Added
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  to website
- Improved regex matches for
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
- Added tests for
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)

### Data

- Closed [\#72](https://github.com/globalgov/manystates/issues/72) by
  adding version 2 of `states$ISD`
- Closed [\#64](https://github.com/globalgov/manystates/issues/64) by
  filling in missing state names in `states$HUGGO`

## manystates 0.3.0

### Package

- Added package startup message
- Updated references from database to datacube
- Updated website, linking to manytreaties and manyigos
- Updated github workflows

### Data

- Updated `states`
  - Renamed `states$HUGGO_STATES` to `states$HUGGO`
  - Improved `states$HUGGO` by adding missing state names
  - Improved `states$HUGGO` by adding missing latitude/longitudes, where
    possible
  - Improved country coding in `states$ICOW`
  - Added `stateID` for datasets without this variable using
    `manypkgs::code_states()` (closes
    [\#71](https://github.com/globalgov/manystates/issues/71))
  - Renamed `Beg` variable `Begin` in all datasets (closes
    [\#67](https://github.com/globalgov/manystates/issues/67))
  - Fixed RATRULES citation
  - Dropped economic freedom dataset (closes
    [\#66](https://github.com/globalgov/manystates/issues/66))
  - Reordered variables so that shared variables lead datasets
- Updated `contiguity`
  - Rearranged `contiguity` variables
  - Renamed `contiguity$HUGGO_CONT` to `contiguity$HUGGO`
  - Renamed `contiguity$COW_DIRCONT` to `contiguity$COW`
  - Dropped additional variables in `contiguity$HUGGO` as duplicates of
    `states$HUGGO`
- Updated related tests
- Improved variable mapping explanation (closes
  [\#68](https://github.com/globalgov/manystates/issues/68))
- Improved dataset documentation by making it computational
- Dropped `leaders` and `regimes`

### Functions

- Dropped `extract_cshapes()`
- Dropped `extract_vdem()`

## manystates 0.2.0

### Package

- Closed [\#61](https://github.com/globalgov/manystates/issues/61) by
  updating functions to import [Varieties of
  Democracy](https://github.com/vdeminstitute) data from the Github
  package with standardised variable names.
- Updated `import_vdem()`, `import_vparty()`, and `import_cshapes()`
  function by fixing CMD warnings and notes.
- Closed [\#54](https://github.com/globalgov/manystates/issues/54) by
  moving
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  to `{manypkgs}` for consistency across packages.
- Added first draft of vignette to publicize
  [manystates](https://globalgov.github.io/manystates/) data.
- Updated pkgdown.yml file

### Data

- Closed [\#57](https://github.com/globalgov/manystates/issues/57) by
  replacing GNEVAR datasets with HUGGO datasets for handcoded data in
  `states`, `leaders`, and `contiguity` databases.
- Added some missing state names (`StateName` variable) and regions
  (`Region` variable) in `HUGGO_STATES` dataset.

## manystates 0.1.1

### Functions

- Added
  [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md)
  for generating lists of fictional state names

## manystates 0.1.0

### Package

- Updated regex for
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  to more accurately match and translate states’ names.
- Updated workflow files to include package caching.
- Re-rendered documentation using `messydates::mreport()`.
- Added `{cshapes}` and `{vdemdata}` dependencies

### Data

- Added data across databases
  - Closed [\#9](https://github.com/globalgov/manystates/issues/9) by
    adding ICOW datasets to `states` database.
  - Closed [\#24](https://github.com/globalgov/manystates/issues/24) by
    adding Economic Freedom datasets to `economics` database.
  - Closed [\#25](https://github.com/globalgov/manystates/issues/25) by
    adding Freedom House data to `regimes` database.
  - Closed [\#48](https://github.com/globalgov/manystates/issues/48) by
    adding data on states’ ratification rules to `ratrules` database.
  - Closed [\#49](https://github.com/globalgov/manystates/issues/49) by
    adding Colonial Relations data from ICOW dataset to `colsrels`
    database.
  - Closed [\#50](https://github.com/globalgov/manystates/issues/50) by
    adding self-coded data on the latitude and longitude of state
    capitals as `GNEVAR_STATES` dataset in `states` database.
  - Closed [\#51](https://github.com/globalgov/manystates/issues/51) by
    adding contiguity and regions data from FAO and ICOW in `contiguity`
    database.
- Changed class for date variables (`Beg` and `End`) from `messydt` to
  `mdate` using
  [`messydates::as_messydate()`](https://globalgov.github.io/messydates/reference/coerce_to.html)
  in preparation scripts across databases.

## manystates 0.0.6

### Package

- Fixed [\#43](https://github.com/globalgov/manystates/issues/43) by
  extending the regex pattern matching process of
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
- Changed the package name from `{qStates}` to
  [manystates](https://globalgov.github.io/manystates/)
