library(dplyr)
library(survey)
library(gtsummary)
source("R/02_bodycomp_type.R")

# data filter
t1_data <- cohort |>
  filter(mult == 1) |>
  mutate(
    sex = factor(sex, levels = c(1, 2), labels = c("Male", "Female")),
    race = factor(race, levels = 1:5, labels = c("Mexican American", "Other Hispanic", "Non-Hispanic White", "Non-Hispanic Black", "Other"))
  )

# make design
des <- svydesign(
  ids = ~psu,
  strata = ~stra,
  weights = ~wt8yr,
  nest = TRUE,
  data = t1_data
)

# make weighted_summary
tbl_svysummary(
  data = des,
  by = bc_type,
  include = c(age, sex, race, indfmpir, bmi, bmi_cat, body_fat_pct, almi, death, fu_month),
  statistic = list(
    all_continuous() ~ "{mean} ({sd})",
    all_categorical() ~ "{n_unweighted} ({p}%)"
  ),
  missing_stat = "{N_miss_unweighted}"
) |>
  add_overall() |>
  modify_header(all_stat_cols() ~ "**{level}**<br>N = {n_unweighted}") |>
  add_p()
