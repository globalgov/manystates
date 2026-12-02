# Test that the datasets in states can be consolidated into one

test_that("shared variables have one type in all datasets", {
  vars <- unique(unlist(lapply(states, names)))
  shared <- vars[vapply(vars, function(v)
    sum(vapply(states, function(d) v %in% names(d), logical(1))) > 1,
    logical(1))]
  for (v in shared) {
    types <- unique(unlist(lapply(states, function(d)
      if (v %in% names(d)) class(d[[v]])[1])))
    expect_length(types, 1)
  }
})

test_that("states can be consolidated with mdate rules", {
  cons <- suppressMessages(
    manydata::consolidate(states, resolve = c(Begin = "min", End = "max")))
  expect_true(all(c("stateID", "Begin", "End") %in% names(cons)))
  # No state is lost; a state can have one row for each period
  expect_setequal(unique(cons$stateID),
                  unique(unlist(lapply(states, `[[`, "stateID"))))
  expect_s3_class(cons$Begin, "mdate")
  expect_s3_class(cons$End, "mdate")
})
