# Maternal mortality project
#
# How to run:
docker build -t maternal-health .
docker run --rm -v "$(pwd)":/project maternal-health make

all: report.md

# 1. download the raw WHO data
source_data/mmr.csv source_data/family_planning.csv source_data/survey.xlsx &: scripts/download_data.R
	Rscript scripts/download_data.R

# 2. clean it into small tables
clean_data/trends.csv clean_data/countries.csv clean_data/urban_rural.csv clean_data/wealth.csv &: \
		scripts/clean_data.R source_data/mmr.csv source_data/family_planning.csv source_data/survey.xlsx
	Rscript scripts/clean_data.R

# 3. make the report with figures 
report.md: report.Rmd clean_data/trends.csv clean_data/countries.csv \
		clean_data/urban_rural.csv clean_data/wealth.csv
	Rscript -e 'knitr::knit("report.Rmd", "report.md")'
