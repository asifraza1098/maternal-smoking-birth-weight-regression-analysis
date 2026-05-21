# Maternal Smoking and Birth Weight Regression Analysis

## Project Overview
This project analyzes the relationship between maternal smoking and infant birth weight using the `bwght` dataset from the Wooldridge R package. The analysis uses exploratory data analysis, visualizations, and multiple linear regression models to examine how cigarettes smoked per day relate to infant birth weight while controlling for family income, parental education, birth order, infant sex, and race.

## Tools Used
- R
- Wooldridge package
- tidyverse
- ggplot2
- stargazer

## Skills Demonstrated
- Data cleaning and variable creation
- Exploratory data analysis
- Data visualization
- Multiple linear regression
- Model comparison
- Outlier and missing-value checks
- Statistical interpretation and reporting

## Project Files
- `code/maternal_smoking_birth_weight_regression.R` contains the full R analysis code.
- `report/maternal_smoking_birth_weight_report.docx` contains the written project report.

## Dataset
The dataset is loaded directly in R from the Wooldridge package using:

```r
data("bwght")
```

The raw dataset is not included in this repository because it is available through the R package.

## Main Research Question
How is maternal smoking, measured by cigarettes smoked per day, associated with infant birth weight?

## Methods
The project uses descriptive statistics, visual analysis, and three regression models:

1. Simple regression of birth weight on cigarettes smoked per day.
2. Regression with family income and mother's education controls.
3. Expanded regression with additional controls including father's education, birth order, infant sex, and race.

## Author
Asif Raza
