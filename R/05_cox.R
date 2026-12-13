library(dplyr)
library(survey)
library(survival)
library(gtsummary)
source("R/02_bodycomp_type.R")

# cox data
cox_data <- cohort |>
  filter(mult == 1) |>
  mutate(
    sex = factor(sex, levels = c(1, 2), labels = c("Male", "Female")),
    race = factor(race, levels = c(1:5), labels = c("Mexican American", "Other Hispanic", "Non-Hispanic White", "Non-Hispanic Black", "Other")),
    pir_cat = case_when(
      is.na(indfmpir) ~ "Missing",
      indfmpir < 1.3 ~ "<1.3",
      indfmpir < 3.5 ~ "1.3-3.5",
      TRUE ~ ">=3.5"
    ),
    pir_cat = factor(pir_cat, levels = c(">=3.5", "1.3-3.5", "<1.3", "Missing"))
  )

table(cox_data$pir_cat, useNA = "ifany")

# make design
des <- svydesign(ids = ~psu, strata = ~stra, weights = ~wt8yr, nest = TRUE, data = cox_data)

# calculating cox
model1 <- svycoxph(Surv(fu_month, death) ~ bc_type, design = des)
model2 <- svycoxph(Surv(fu_month, death) ~ bc_type + age + sex + race + pir_cat, design = des)

tbl_regression(model1, exponentiate = TRUE)
tbl_regression(model2, exponentiate = TRUE)
