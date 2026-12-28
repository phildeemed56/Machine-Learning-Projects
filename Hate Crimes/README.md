# Hate Crime Forecasting Using Random Forest

## Project Overview

This project applies Random Forest regression to historical hate crime incident data spanning 1991–2022 to predict annual offender counts for 2023 across three offense categories: Simple Assault, Intimidation, and Aggravated Assault.

Completed during my graduate studies in Applied Economics and Data Intelligence at the University of Nevada, Las Vegas, the project demonstrates the application of machine learning techniques through exploratory data analysis, data preprocessing, predictive modeling, model performance evaluation, and visualization.

## Project Objectives

- Identify the three leading hate crime offense categories based on historical total offender counts.
- Transform incident-level data into annual analytical datasets.
- Develop separate Random Forest regression models for each selected offense category.
- Evaluate model performance using Mean Squared Error (MSE).
- Generate predictions of annual offender counts for 2023.
- Visualize historical trends and model-generated predictions.

## Dataset

The project uses the `hate_crime.csv` dataset, containing historical hate crime incident records spanning 1991–2022.

The dataset contains information on incident dates, reporting years, geographic regions, reporting agencies, offense categories, offender counts, victim counts, incident locations, and bias motivations.

The primary variables used in this analysis are:

| Variable | Description |
|---|---|
| `data_year` | Year in which the incident was reported |
| `offense_name` | Classification of the hate crime offense |
| `total_offender_count` | Reported number of offenders associated with an incident |
| `yearly_offender_count` | Aggregated annual offender count derived during preprocessing |

The three leading offense categories were identified by aggregating total offender counts across the historical dataset.

| Offense Category | Total Offender Count (1991–2022) |
|---|---:|
| Simple Assault | 65,440 |
| Intimidation | 63,191 |
| Aggravated Assault | 42,291 |

## Methodology

### 1. Exploratory Data Analysis and Preprocessing

- Imported and examined the historical dataset.
- Identified the three offense categories with the highest total offender counts.
- Filtered the dataset to retain the selected offense categories.
- Aggregated offender counts by reporting year and offense category.
- Prepared predictor and target variables for model development.

### 2. Training and Testing Data Partition

The annual observations for each offense category were partitioned into training and testing datasets using the `createDataPartition()` function from the `caret` package.

- Training proportion: approximately 80%
- Testing proportion: approximately 20%
- Random seed: 42
- Predictor variable: Year
- Target variable: Annual offender count

### 3. Random Forest Model Development

Three independent Random Forest regression models were developed using the `randomForest` package in R.

Each model consists of 100 decision trees and is trained on the historical annual observations for its respective offense category.

The models are stored separately to preserve their individual predictions and evaluation results:

- `simple_assault_model`
- `intimidation_model`
- `aggravated_assault_model`

A fixed random seed is used during data partitioning and model training to support computational reproducibility.

### 4. Model Performance Evaluation

Model performance is evaluated using Mean Squared Error (MSE), which measures the average squared difference between observed and predicted values in the testing dataset.

A lower MSE indicates smaller squared prediction errors on the corresponding evaluation dataset.

The evaluation results for each offense category are retained independently and presented in a consolidated results table.

### 5. Prediction and Visualization

The trained models generate predicted annual offender counts for 2023.

Predictions are dynamically incorporated into the analytical dataset rather than manually entered, ensuring that the results and visualization reflect the outputs generated during model execution.

The final visualization presents:

- Historical annual offender counts from 1991–2022.
- Trends across the three selected offense categories.
- Model-generated predictions for 2023, represented by triangular markers.
- Numerical labels displaying the predicted offender counts.

## Results

The project generates a consolidated results table containing the Mean Squared Error and predicted annual offender count for each offense category.

The original July 2024 analysis projected a decline in annual offender counts across all three selected offense categories in 2023 relative to 2022.

The predictions represent model-generated estimates rather than confirmed observed outcomes for 2023.

## Tools and Technologies

### Programming Language

- R

### R Packages

| Package | Purpose |
|---|---|
| `tidyverse` | Data manipulation, transformation, and analysis |
| `dplyr` | Data filtering, grouping, and aggregation |
| `randomForest` | Random Forest regression |
| `caret` | Training and testing data partitioning |
| `ggplot2` | Data visualization |

### Analytical Techniques

- Exploratory Data Analysis
- Data Preprocessing
- Data Aggregation
- Random Forest Regression
- Predictive Modeling
- Model Performance Evaluation
- Data Visualization

## Repository Structure

```text
hate-crime-forecasting-random-forest/
├── README.md
├── hate_crime_forecasting_random_forest.R
├── hate_crime.csv
└── hate_crime_forecasting_random_forest.pdf
```

## Running the Project

### Prerequisites

- R
- RStudio (recommended)

### Instructions

1. Clone or download this repository.
2. Ensure that `hate_crime.csv` is located in the project directory.
3. Open `hate_crime_forecasting_random_forest.R` in RStudio.
4. Set the working directory to the project directory.
5. Execute the script from beginning to end.

The script automatically checks for the required R packages and installs any missing dependencies.

Upon successful execution, the script displays the model evaluation results, predicted annual offender counts, consolidated results table, and final visualization.

## Methodological Limitations and Future Improvements

The project demonstrates the application of Random Forest regression to historical data. However, several methodological considerations provide opportunities for further investigation:

- **Temporal validation:** The analysis uses randomized training and testing partitions. Chronological partitioning or rolling-window validation would provide a more appropriate assessment of forecasting performance.
- **Feature selection:** The year is the sole predictor. Incorporating additional explanatory variables could improve model specification and predictive capability.
- **Extrapolation:** Conventional Random Forest regression has limited ability to extrapolate beyond the predictor range observed during training.
- **Data quality:** Investigating missing values, reporting inconsistencies, and changes in reporting practices could provide insight into their effects on predictive reliability.
- **Model comparison:** Comparing Random Forest regression with statistical forecasting methods and baseline models could provide a more comprehensive assessment of predictive performance.
- **External validation:** Comparing predicted offender counts with observed 2023 data would provide an additional assessment of forecasting accuracy.

## Conclusion

This project demonstrates the application of machine learning to historical hate crime data through data preprocessing, Random Forest regression, model evaluation, and visualization.

The analysis strengthened my understanding of the importance of data preparation, model specification, reproducibility, and appropriate validation procedures in developing reliable predictive models.

## Author

**Philip Mensah**

Master of Science in Applied Economics and Data Intelligence  
University of Nevada, Las Vegas

**Original Project Completion Date:** July 30, 2024
