# Body Composition Phenotypes and All-Cause Mortality in U.S. Adults (NHANES 1999–2006)
> **Preliminary results** (single imputation; smoking and comorbidities not yet adjusted). Updates planned.
Adults with low muscle mass had higher long-term mortality than those with normal body composition, even after adjusting for age, sex, race/ethnicity, and income.

## Data and cohort
- NHANES 1999–2006 with DXA, linked to the NCHS Public-Use Linked Mortality File.
- Adults aged 20+ with valid DXA, follow-up, height, and weight: **16,475**.
- Cohort flow: 41,474 → 20,311 (age ≥20) → 20,290 → 16,656 (DXA) → 16,653 (follow-up >0) → 16,508 (height) → 16,475 (weight).

## Methods
- Body composition type (Baumgartner criteria)
  - Low muscle: ALMI < 7.26 kg/m² (men), < 5.45 kg/m² (women)
  - High fat: body fat ≥ 27% (men), ≥ 38% (women)
  - Groups: normal, obese, sarcopenic, sarcopenic obese
- Survey design: PSU, strata, and 8-year MEC weights (`survey`).
- Weighted Kaplan–Meier curves and log-rank test.
- Weighted Cox models: Model 1 (type only), Model 2 (+ age, sex, race/ethnicity, income-to-poverty ratio).
- Income missing (7.8%) kept as a "Missing" category.
- Current results use DXA imputation 1 of 5.

## Results
| Group | n | Deaths (weighted %) | HR Model 1 | HR Model 2 (95% CI) |
|---|---|---|---|---|
| Normal | 4,814 | 9.1 | 1.00 | 1.00 |
| Obese | 9,175 | 19 | 2.18 | 1.14 (1.02–1.27) |
| Sarcopenic | 1,271 | 23 | 2.77 | 1.77 (1.47–2.12) |
| Sarcopenic obese | 1,215 | 40 | 5.65 | 1.38 (1.21–1.59) |

![Weighted Kaplan–Meier survival by body composition type](figures/km_bc_type.png)

- 20-year survival: about 87% / 75% / 68% / 50%; weighted log-rank p < 0.001.
- Adjustment shrank all hazard ratios, mostly due to age differences.
- After adjustment, the sarcopenic group had the highest risk.

## Limitations
- Single imputation only (5-imputation pooling planned).
- Body fat cutoffs were sample medians, not clinical standards.
- 145 participants without height excluded; they were older and had higher mortality.
- Observational data: associations, not causation.

## Repository structure
- `sql/`: raw → staging → analysis tables (PostgreSQL)
- `R/`: 01 load, 02 body composition type, 03 Table 1, 04 KM, 05 Cox
- `docs/`: decisions, data dictionary, AI usage

## Next steps
- Pool all 5 DXA imputations (Rubin's rules).
- Add smoking status and baseline comorbidities (cancer, cardiovascular disease) as covariates.
- Check the proportional hazards assumption.
- Sensitivity analyses: exclude deaths in the first 2 years, exclude participants with baseline comorbidities, and apply EWGSOP2 muscle cutoffs.