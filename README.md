# Macro-Event Regression & Hypothesis Testing

## Overview
Financial markets are deeply interconnected with global events, but deploying predictive algorithms requires rigorous statistical validation first. 

This project tests a 30,000-row synthetic market dataset to evaluate if engineered macroeconomic indicators (geopolitical tension, sentiment, and central bank policy) possess true predictive power over intraday volatility, or if they represent random noise.

## Data Architecture & Feature Engineering
The raw data was ingested into a local PostgreSQL database. Using SQL, categorical features were engineered (e.g. grouping raw Geopolitical Risk Scores into 'High Tension' and 'Stable' tiers) to prepare the independent variables for statistical modelling and isolate potential trigger events.

## Analytical Approach (Hypothesis Testing)
An automated API pipeline (via RPostgres) was established to pull the engineered features into R. A multiple linear regression model `lm()` was deployed to test the correlation between the macro-events and volatility ranges.

**Statistical Findings:**
The model successfully proved the Null Hypothesis. The regression summary yielded p-values far exceeding the 0.05 threshold of significance (e.g. Geopolitical Risk p=0.910, Economic News p=0.972). Furthermore, the Multiple R-squared value confirmed the model explained 0% of the variance. 

Visualising the data via faceted `ggplot2` scatter plots confirmed a completely uniform distribution with flat trendlines. This rigorous testing successfully identified the dataset as containing zero correlated variables, preventing the deployment of a flawed predictive algorithm.

## Technical Skills Highlighted
* **SQL:** Feature Engineering, Categorical Binning (`CASE WHEN`), Relational Database Management.
* **R:** Multiple Linear Regression, P-Value & R-Squared Interpretation, `ggplot2` Faceted Visualisation.
* **Quantitative Research:** Hypothesis testing, Null Hypothesis validation, Model evaluation.

## How to Run Locally
1. Execute the `.sql` script in a PostgreSQL environment to build the tables and engineer the categorical features.
2. Open `macro_regression_model.R` in RStudio.
3. Update the database password and execute the script. The console will output the statistical regression summary, and the plot window will render the flat linear trendlines confirming the null hypothesis.
