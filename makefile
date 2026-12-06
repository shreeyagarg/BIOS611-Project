maternalmortality.md

source_data/mmr.csv source_data/family_planning.csv source_data/adolescent_births.csv \
source_data/anaemia_pregnant.csv source_data/hidr_dhs.xlsx &: scripts/download_data.R
	Rscript scripts/download_data.R


derived_data/region_trends.csv derived_data/countries.csv \
derived_data/sba_urban_rural.csv derived_data/sba_wealth.csv &: scripts/clean_data.R \
source_data/mmr.csv source_data/family_planning.csv source_data/adolescent_births.csv \
source_data/anaemia_pregnant.csv source_data/hidr_dhs.xlsx
Rscript scripts/clean_data.R


figures/fig1_region_trends.png: scripts/fig1_region_trends.R derived_data/region_trends.csv
	Rscript scripts/fig1_region_trends.R

figures/fig2_risk_factors.png: scripts/fig2_risk_factors.R derived_data/countries.csv
	Rscript scripts/fig2_risk_factors.R

figures/fig3_urban_rural.png: scripts/fig3_urban_rural.R derived_data/sba_urban_rural.csv
	Rscript scripts/fig3_urban_rural.R

figures/fig4_wealth.png: scripts/fig4_wealth.R derived_data/sba_wealth.csv
	Rscript scripts/fig4_wealth.R


  maternalmortality.md: maternalmortality.Rmd figures/fig1_region_trends.png figures/fig2_risk_factors.png \
		figures/fig3_urban_rural.png figures/fig4_wealth.png \
		derived_data/region_trends.csv derived_data/countries.csv \
		derived_data/sba_urban_rural.csv derived_data/sba_wealth.csv
	Rscript -e 'knitr::knit("maternalmortality.Rmd", "maternalmortality.Rmd")'
