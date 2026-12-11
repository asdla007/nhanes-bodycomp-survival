library(dplyr)
source("R/01_load_cohort.R")

# set standard point
cohort=cohort |> 
  mutate(
    low_muscle=if_else(sex== 1 & almi < 7.26 | sex==2 & almi < 5.45, 1L, 0L),
    high_fat=if_else(sex== 1 & body_fat_pct >= 27 | sex==2 & body_fat_pct >= 38, 1L, 0L),
    bc_type=case_when(
      low_muscle==0 & high_fat==0 ~ 'normal',
      low_muscle==0 & high_fat==1 ~ 'obese',
      low_muscle==1 & high_fat==0 ~ 'sarcopenic',
      low_muscle==1 & high_fat==1 ~ 'sarcopenic_obese'),
    bc_type=factor(bc_type,levels=c('normal','obese','sarcopenic','sarcopenic_obese'))
    )

check.table=cohort |> 
  filter(mult==1) |> 
  count(sex,bc_type)

check.table
nrow(cohort)/5
sum(check.table$n)