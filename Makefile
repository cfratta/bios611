SHELL := /bin/bash -l

PHONY: clean

clean:
	rm derived_data/*
	rm logs/*
	rm figures/*

# This cleans the nuforc data for the analysis
final_project/derived_data/final_data_clean.csv:\
  final_project/source_data/incidents_metro.csv final_data_clean.R
	Rscript final_data_clean.R
	
final_project/figures/figure1.png:\
  final_project/derived_data/incidents_metro.csv figure1_incidents_other_client.R
	Rscript figure1_incidents_other_client.R
	
final_project/figures/figure2_month.png:\
  final_project/derived_data/incidents_metro.csv figure2_month.R
	Rscript figure2_month.R
	
final_project/figures/figure3_incidents_location.png:\
	derived_data/ranked_regioned.csv derived_data/line_data.csv figure3_incidents_location.R
	Rscript figure3_incidents_location.R
	
final_project/figures/figure4_incidents_ligne.png:\
	derived_data/ranked_regioned.csv derived_data/line_data.csv figure4_incidents_ligne.R
	Rscript figure4_incidents_ligne.R
	
full_report_final.html: full_report_final.Rmd final_project/figures/figure1.png final_project/figures/figure2_month.png final_project/figures/figure3_incidents_location.png final_project/figures/figure4_incidents_ligne.png final_project/derived_data/final_data_clean.csv:\
	Rscript -e 'rmarkdown::render("full_report_final.Rmd", knit_root_dir = getwd(), output_file = "full_report_final.html", output_dir = ".")'