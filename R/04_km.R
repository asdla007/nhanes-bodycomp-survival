library(dplyr)
library(survey)
library(survival)
source("R/02_bodycomp_type.R")

# data filtering
km_data <- cohort |>
  filter(mult == 1)

# make design
des <- svydesign(
  ids = ~psu,
  strata = ~stra,
  weights = ~wt8yr,
  nest = TRUE,
  data = km_data
)

# calcultaing KM
dir.create("figures", showWarnings = FALSE)
png("figures/km_bc_type.png", width = 1600, height = 1200, res = 200)

km_fit <- svykm(Surv(fu_month, death) ~ bc_type, design = des)

# plotting
plot(km_fit, pars = list(col = 1:4), xlab = "Follow-up (Months)", ylab = "Survival probability")
legend("bottomleft", legend = levels(km_data$bc_type), col = 1:4, lty = 1)
svylogrank(Surv(fu_month, death) ~ bc_type, design = des)

dev.off()
