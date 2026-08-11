# Black Student Graduation Rate Prediction

## Project Overview
This project predicts Black student six-year graduation rates across 
four-year universities in the United States using IPEDS data. 
Three models are compared: a mean predictor baseline, 
Ridge Regression, and Random Forest.

## How to Run
1. Download graduation_analysis.R and universities.csv and place 
   them in the same folder
2. Open graduation_analysis.R in RStudio
3. Select all code 
4. Run it
5. Results will print in the console and a feature importance 
   plot will appear

## Required Packages
Install these before running:
install.packages("tidyverse")
install.packages("glmnet")
install.packages("randomForest")

## Data Source
IPEDS, U.S. Department of Education
https://nces.ed.gov/ipeds

## Expected Output
- Baseline MAE: ~18.61
- Ridge Regression MAE: ~13.09
- Random Forest MAE: ~12.02
- Feature importance plot
- NC A&T prediction: ~38%

## Key Findings
Feature importance results show that tuition cost is a much stronger predictor of graduation rates than whether an institution is a Historically Black College/University (HBCU) or a Predominately White Institution (PWI). This suggests that universities that charge more in tuition have more money to invest in resources and support systems to help black students be successful. 

