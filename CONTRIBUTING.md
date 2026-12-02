# Contributing

Contributions to `manystates`, whether in the form of issue
identification, data, bug fixes, new code or documentation, are
encouraged and welcome.

Please note that the `manystates` project is released with a
[Contributor Code of
Conduct](https://globalgov.github.io/manystates/CODE_OF_CONDUCT.md). By
contributing to this project, you agree to abide by its terms.

`manystates` is one of the ‘many’ packages. It follows the rules in the
[`{manydata}`
CONTRIBUTING](https://github.com/globalgov/manydata/blob/main/.github/CONTRIBUTING.md).
This file gives only what is different or specific to `manystates`.
Where the two files disagree, this file is the one to correct.

## Contents

Each entry says when to read the section. Update this list whenever a
heading below is added, renamed, or moved.

- [Identifying issues](#identifying-issues): before you report a bug, a
  data error, or ask for a feature
- [Package architecture](#package-architecture)
  - [What belongs here](#what-belongs-here): to decide whether a
    function or dataset belongs here
  - [The `states` datacube](#the-states-datacube): before you read or
    change a dataset
- [Developing](#developing)
  - [Common commands](#common-commands): to load, document, test, or
    check the package
  - [File organization](#file-organization): to find a function, or the
    file for a new one
  - [Console messaging](#console-messaging): before you write an error,
    a warning, or a message
  - [Tests](#tests): before you add a test
  - [Adding or updating a dataset](#adding-or-updating-a-dataset):
    before you add or change data
  - [Changing `code_states()`](#changing-code_states): before you add or
    change a regex pattern
- [Documenting](#documenting)
  - [README and website](#readme-and-website): before you edit the
    README or export a function
  - [`NEWS.md` conventions](#newsmd-conventions): before you write a
    `NEWS.md` entry or a commit message
- [Releasing](#releasing)
  - [Branching and CI](#branching-and-ci): to choose a branch, or to
    read a failed check
  - [Versioning](#versioning): before you open a pull request into
    `main`
  - [Releasing to CRAN](#releasing-to-cran): before a submission to CRAN

## Identifying issues

Use the [issue tracker](https://github.com/globalgov/manystates/issues)
on GitHub. The most useful issues name the state, the dataset, and the
variable, and give the value that is wrong, the value that is correct,
and a source for it. For a function, the most useful issue is a test
that should pass but fails.

Open the issue in the package that holds the problem:

- a state, a date, or a name in `states`, or a pattern in
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md):
  here
- how an `mdate` is parsed, printed, or resolved:
  [`{messydates}`](https://github.com/globalgov/messydates/issues)
- [`consolidate()`](https://www.manydata.ch/reference/consolidate.html),
  `compare_*()`, `call_sources()`, or another function that works on any
  datacube: [`{manydata}`](https://github.com/globalgov/manydata/issues)
- `export_data()` or the templates for data packages:
  [`{manypkgs}`](https://github.com/globalgov/manypkgs/issues)

## Package architecture

### What belongs here

`manystates` holds data on states and state-like entities, and the
functions that need to know what a state is.

- Datasets: lists of states and state-like entities, with their dates
  and attributes.
- `code_*()`: functions that find or code states,
  e.g. [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md).
- `generate_*()` and `syllabise_*()`: functions that make fictional
  state names.

A function that works on any datacube goes in
[manydata](https://www.manydata.ch/). A function for dates goes in
[messydates](https://globalgov.github.io/messydates/). Do not copy a
function from another ‘many’ package: call it with `::` and declare the
package in `DESCRIPTION`.

### The `states` datacube

`states` is a datacube: a named list of datasets on states. It holds
`GGO`, `ISD`, and `GW`.

- **The key is `stateID`.** Every dataset has `stateID`, `StateName`,
  `Begin`, and `End`. `stateID` is a three-letter code. For a current
  state it is the ISO 3166-1 alpha-3 code. For other states it is a code
  that is not reserved in ISO 3166. The tests of
  [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
  check that no reserved code is assigned.
- **Source keys stay.** Keep every identifier that the source gives in
  its own variable, e.g. `cowID` and `cowNR`.
- **Dates are `mdate` objects from
  [messydates](https://globalgov.github.io/messydates/).** Keep the
  imprecision and uncertainty of the source, e.g. `..1816-01-01` for a
  state that existed before 1816. Do not resolve a date to a precise one
  in the data. In package code and vignettes, give `FUN` when you call
  [`as.Date()`](https://rdrr.io/r/base/as.Date.html) on `Begin` or
  `End`. From [messydates](https://globalgov.github.io/messydates/)
  1.4.0, [`as.Date()`](https://rdrr.io/r/base/as.Date.html) on an
  imprecise date without `FUN` gives an error.
- **A key does not change once it is released.** Where a key must
  change, record the old and the new key in `NEWS.md`, and say so in the
  pull request. `{manytreaties}`, `{manyios}`, and user analyses join on
  `stateID`.

## Developing

### Common commands

Run these from an R console with the working directory set to the
package root. Use a UTF-8 locale,
e.g. `LANG=en_US.UTF-8 Rscript -e "devtools::document()"`.

- Load for development: `devtools::load_all()`
- Make docs and NAMESPACE again after you edit roxygen comments:
  `devtools::document()`
- Run all tests: `devtools::test()`
- Run one test file: `devtools::test(filter = "code_states")`
- Full package check (as in CI): `devtools::check()`
- Lint:
  [`lintr::lint_package()`](https://lintr.r-lib.org/reference/lint.html)
- Style: `styler::style_pkg()`
- Spell check:
  [`spelling::spell_check_package()`](https://docs.ropensci.org/spelling/reference/spell_check_package.html)
- Code coverage:
  [`covr::package_coverage()`](https://covr.r-lib.org/reference/package_coverage.html)
- Build the website locally:
  [`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html)

Use the native pipe `|>` in package code, not `%>%`.

### File organization

| File | Contains |
|----|----|
| `R/manystates-states.R` | the documentation of the `states` datacube |
| `R/code_states.R` | [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md) and its `countryRegex` table of patterns |
| `R/generate_states.R` | [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md), [`syllabise_states()`](https://globalgov.github.io/manystates/reference/generate_states.md), and their helpers |
| `R/manystates-package.R` | the package documentation and re-exports |
| `R/zzz.R` | the startup message |
| `R/sysdata.rda` | internal data, e.g. the syllables and modifiers for [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md) |
| `data-raw/states/<dataset>/` | the source files, `.bib` file, and `prepare-<dataset>.R` script of each dataset |
| `next/` | data and scripts that are not released yet; not built into the package |

### Console messaging

The functions in `manystates` give no errors, warnings, or messages
today, apart from the startup message in `R/zzz.R`. Do not add a
dependency for messages until a function needs one.

Where a function needs an error, a warning, or a message, use
[cli](https://cli.r-lib.org), as [manydata](https://www.manydata.ch/)
does:
[`cli::cli_abort()`](https://cli.r-lib.org/reference/cli_abort.html),
[`cli::cli_warn()`](https://cli.r-lib.org/reference/cli_abort.html), or
[`cli::cli_inform()`](https://cli.r-lib.org/reference/cli_abort.html).
[cli](https://cli.r-lib.org) is always installed with
[manydata](https://www.manydata.ch/), but R CMD check needs every
package that the code calls with `::` to be in `DESCRIPTION`, so add
`cli` to `Imports` at the same time. Name the object or variable, give
the likely cause, and say what to do next. See the
[manydata](https://www.manydata.ch/) CONTRIBUTING for the inline classes
to use.

### Tests

This package uses `testthat` (edition 3).

- Name a test file `test-<R file>.R`, e.g. `test-code_states.R`.
- Name the test file of a dataset `test-states_<dataset>.R`,
  e.g. `test-states_GW.R`. `manypkgs::export_data()` writes a first
  version of this file.
- Each dataset test checks that the dataset has `stateID`, `StateName`,
  `Begin`, and `End`, that `Begin` and `End` are `mdate`, and that no
  missing value is written as text, e.g. `"n/a"`.
- `test-code_states.R` checks every `StateName` in every dataset of
  `states`. A new dataset is tested there without a new test.
- Do not call GitHub or other services in a test.

### Adding or updating a dataset

1.  Open an issue that names the source, its version, and its licence.
    Do not add a dataset whose licence does not let us redistribute it
    under CC BY 4.0.
2.  Put the source files and a `.bib` file in
    `data-raw/states/<dataset>/`.
3.  Write `data-raw/states/<dataset>/prepare-<dataset>.R` in the three
    stages of the template: collect, correct, and connect. Take the
    details of a source from the source, not from memory, and say in a
    comment where each comes from.
4.  Code `stateID` with
    [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md)
    where the source gives no code, and check each match by hand.
5.  Make `Begin` and `End` with
    [`messydates::as_messydate()`](https://globalgov.github.io/messydates/reference/coerce_to.html).
    Use `messydates::tag_before()` and `messydates::tag_after()` for
    open start and end dates.
6.  Export the dataset with
    `manypkgs::export_data(<dataset>, datacube = "states", URL = "<source URL>")`.
7.  Add the dataset to `R/manystates-states.R`, and run
    `manydata::compare_dimensions(states)` and
    `manydata::compare_overlap(states)` to check how it fits with the
    other datasets.
8.  Add a `## Data` entry to `NEWS.md`.

An update must not drop observations or variables without a `NEWS.md`
entry.

### Changing `code_states()`

The patterns are in the `countryRegex` table at the end of
`R/code_states.R`, with one row for each `stateID`, in alphabetical
order under a `## <letter> ####` heading.
`data-raw/states/countryregex.csv` is an old copy; do not edit it.

- Add a pattern for each new name or spelling that a dataset or a text
  gives.
- Test a new pattern against the names of every dataset in `states`:
  each name must match one `stateID` only.
- Prefer a short, specific pattern with a negative lookahead over a long
  list of spellings, e.g. a pattern for Korea that does not match North
  Korea.
- [`manydata::code_extend()`](https://www.manydata.ch/reference/code_extend.html)
  can suggest new terms from a text corpus. Check each suggestion by
  hand before you add it.

## Documenting

### README and website

`README.md` is generated from `README.Rmd`. Edit `README.Rmd` and knit
it again with `devtools::build_readme()`. Do not edit `README.md`
directly.

The website is made by pkgdown from
[pkgdown/\_pkgdown.yml](https://globalgov.github.io/pkgdown/_pkgdown.yml),
and is deployed when changes reach `main`. Every exported function must
be in a `reference:` section of `_pkgdown.yml`, or the website build
fails.

### `NEWS.md` conventions

Group each version’s changes under these `##` headings, in this order:

| Heading | For |
|----|----|
| `## Package` | dependencies, build, website, workflows, and this file |
| `## Data` | the `states` datacube and its datasets |
| `## Functions` | [`code_states()`](https://globalgov.github.io/manystates/reference/code_states.md), [`generate_states()`](https://globalgov.github.io/manystates/reference/generate_states.md), and other functions |

Each heading appears at most once in each version. Write each bullet as
in the [manydata](https://www.manydata.ch/) CONTRIBUTING: start with a
verb such as `Added`, `Fixed`, `Improved`, `Changed`, or `Removed`, put
no full stop at the end, and cite the issue, e.g. `(closes #21)`. Name a
dataset as `states$GW`. Update `NEWS.md` in the same pull request as the
change, since the release notes on GitHub are taken from it.

## Releasing

### Branching and CI

- `main` is the release branch; `develop` is the working branch. Work on
  `develop`, and open a pull request from `develop` into `main` to
  release.
- Pull requests into `main` start
  [prchecks.yml](https://globalgov.github.io/manystates/workflows/prchecks.yml):
  R CMD check on macOS, Windows, and Linux, a binary build, code
  coverage, lintr, a spell check, a reverse-dependency check, and pull
  request metadata checks. The metadata checks need the `DESCRIPTION`
  version to be bumped, the pull request title to name the new version,
  and the pull request description to group its changes under `##`
  headings, as in `NEWS.md`.
- Merges into `main` start
  [pushrelease.yml](https://globalgov.github.io/manystates/workflows/pushrelease.yml):
  a check, a tag from the `DESCRIPTION` version, a GitHub release with
  binaries, and the pkgdown website. Every merge into `main` is a GitHub
  release, but not every GitHub release goes to CRAN.
- No workflow runs on a pull request comment, because a comment trigger
  can run with a write token for any commenter. Run
  `devtools::document()` and `styler::style_pkg()` locally, and commit
  the result.

### Versioning

The package uses [semantic versioning](https://semver.org):
Major.Minor.Patch.

- Bump the patch version for fixes, and for data changes that keep every
  `stateID`.
- Bump the minor version for a new dataset, a removed or renamed
  function or variable, or a changed `stateID`.
- Make sure that the `Version` in `DESCRIPTION` equals the newest
  heading in `NEWS.md`.

### Releasing to CRAN

Follow the steps in the [manydata](https://www.manydata.ch/)
CONTRIBUTING. In addition:

1.  Check `manystates` against the newest CRAN releases of
    [manydata](https://www.manydata.ch/) and
    [messydates](https://globalgov.github.io/messydates/). Where
    `manystates` needs a newer version, raise the version in
    `DESCRIPTION`, e.g. `messydates (>= 1.2.0)`, and wait for that
    version to be on CRAN.
2.  Check that `data/states.rda` was saved with the
    [messydates](https://globalgov.github.io/messydates/) version that
    `DESCRIPTION` requires.
3.  Keep the size of the built package under 5 MB. Data that is larger
    goes in a separate package or a download function.
