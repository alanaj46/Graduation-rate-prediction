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
3. Select all code (Ctrl+A or Cmd+A)
4. Run it (Ctrl+Enter or Cmd+Enter)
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