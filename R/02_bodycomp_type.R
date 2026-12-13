library(dplyr)
source("R/01_load_cohort.R")

# set standard point
cohort <- cohort |>
  mutate(
    low_muscle = if_else(sex == 1 & almi < 7.26 | sex == 2 & almi < 5.45, 1L, 0L),
    high_fat = if_else(sex == 1 & body_fat_pct >= 27 | sex == 2 & body_fat_pct >= 38, 1L, 0L),
    bmi_cat = case_when(
      bmi < 18.5 ~ "underweight",
      bmi < 25 ~ "normal",
      bmi < 30 ~ "overweight",
      bmi >= 30 ~ "obese"
    ),
    bmi_cat = factor(bmi_cat, levels = c("normal", "underweight", "overweight", "obese")),
    bc_type = case_when(
      low_muscle == 0 & high_fat == 0 ~ "normal",
      low_muscle == 0 & high_fat == 1 ~ "obese",
      low_muscle == 1 & high_fat == 0 ~ "sarcopenic",
      low_muscle == 1 & high_fat == 1 ~ "sarcopenic_obese"
    ),
    bc_type = factor(bc_type, levels = c("normal", "obese", "sarcopenic", "sarcopenic_obese"))
  )

cohort |>
  filter(mult == 1) |>
  count(sex, bc_type)

cohort |>
  filter(mult == 1) |>
  count(bmi_cat)

cohort |>
  filter(mult == 1, is.na(bmi)) |>
  count(is.na(weight_kg))
