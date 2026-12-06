maternalmortality.md

How to run (from this folder):
#   docker build -t maternal-health .
#   docker run --rm -v "$(pwd)":/project maternal-health make

# 1. download WHO data
source_data/mmr.csv source_data/family_planning.csv source_data/survey.xlsx &: scripts/download_data.R
	Rscript scripts/download_data.R


# 2. clean data
derived_data/trends.csv derived_data/countries.csv derived_data/urban_rural.csv derived_data/wealth.csv &: \
		scripts/clean_data.R source_data/mmr.csv source_data/family_planning.csv source_data/survey.xlsx
	Rscript scripts/clean_data.R

# 3. make report 
report.md: report.Rmd derived_data/trends.csv derived_data/countries.csv \
		derived_data/urban_rural.csv derived_data/wealth.csv
	Rscript -e 'knitr::knit("report.Rmd", "report.md")'
