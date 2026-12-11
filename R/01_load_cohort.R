library(DBI)
library(RPostgres)
library(dplyr)

con <- dbConnect(
  Postgres(),
  dbname   = "nhanes",
  host     = "localhost",
  port     = 5432,
  user     = "postgres",
  password = Sys.getenv("PGPASSWORD")
)

cohort <- dbGetQuery(con, "SELECT * FROM analysis.cohort_dxa;")

nrow(cohort)              # 82540
n_distinct(cohort$seqn)   # 16653
str(cohort)

dbDisconnect(con)