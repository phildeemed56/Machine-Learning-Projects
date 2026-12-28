# ============================================================
# Project: Hate Crime Forecasting Using Random Forest
# Author: Philip Mensah
# Original Completion Date: July 30, 2024
# ============================================================
#
# Description:
# This project applies Random Forest regression to historical
# hate crime incident data spanning 1991–2022 to predict annual
# offender counts for 2023 across three offense categories:
# Simple Assault, Intimidation, and Aggravated Assault.
#
# The analysis involves exploratory data analysis, data
# preprocessing, predictive modeling, model evaluation,
# and visualization.
# ============================================================


# ============================================================
# 1. LOAD REQUIRED LIBRARIES
# ============================================================

required_packages <- c("tidyverse", "randomForest", "caret")

# Identify and install missing packages
missing_packages <- required_packages[
  !required_packages %in% installed.packages()[, "Package"]
]

if (length(missing_packages) > 0) {
  install.packages(missing_packages)
}

# Load required libraries
library(tidyverse)
library(randomForest)
library(caret)


# ============================================================
# 2. IMPORT AND EXPLORE THE DATASET
# ============================================================

data <- read.csv("hate_crime.csv")

# Preview the dataset
head(data)


# ============================================================
# 3. DATA PREPROCESSING AND AGGREGATION
# ============================================================

# Identify the top three offenses based on total offender counts
top_offenses <- data %>%
  group_by(offense_name) %>%
  summarize(
    total_offender_count = sum(total_offender_count, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_offender_count)) %>%
  slice_head(n = 3)

print(top_offenses)


# Extract the names of the top three offenses
top_offenses_names <- top_offenses$offense_name

print(top_offenses_names)


# Filter the dataset to include only the selected offenses
filtered_data <- data %>%
  filter(offense_name %in% top_offenses_names)

head(filtered_data)


# Aggregate offender counts by offense category and year
yearly_counts <- filtered_data %>%
  group_by(offense_name, data_year) %>%
  summarize(
    yearly_offender_count = sum(total_offender_count, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(offense_name, data_year)

print(yearly_counts)


# ============================================================
# 4. RANDOM FOREST MODEL: SIMPLE ASSAULT
# ============================================================

# Extract annual offender counts for Simple Assault
SimAssault_count <- yearly_counts %>%
  filter(offense_name == "Simple Assault")

print(SimAssault_count)


# Prepare the predictor variable (X) and target variable (y)
X <- SimAssault_count$data_year
y <- SimAssault_count$yearly_offender_count


# Convert to a data frame for modeling
data_model <- data.frame(X, y)


# Partition the data into training and testing sets
# Approximately 80% training and 20% testing
set.seed(42)

train_index <- createDataPartition(
  y,
  p = 0.8,
  list = FALSE
)

train_data <- data_model[train_index, ]
test_data <- data_model[-train_index, ]


# Separate predictor and target variables
X_train <- train_data$X
y_train <- train_data$y

X_test <- test_data$X
y_test <- test_data$y


# Train the Random Forest regression model using 100 trees
set.seed(42)

simple_assault_model <- randomForest(
  y ~ X,
  data = train_data,
  ntree = 100
)


# Generate predictions on the testing dataset
y_pred <- predict(
  simple_assault_model,
  newdata = data.frame(X = X_test)
)


# Evaluate model performance using Mean Squared Error
simple_assault_mse <- mean((y_test - y_pred)^2)

print(paste(
  "Mean Squared Error for Simple Assault:",
  simple_assault_mse
))


# Predict the annual offender count for 2023
year_2023 <- data.frame(X = 2023)

simple_assault_prediction <- predict(
  simple_assault_model,
  year_2023
)

print(paste(
  "Predicted annual offender count for Simple Assault in 2023:",
  round(simple_assault_prediction)
))


# ============================================================
# 5. RANDOM FOREST MODEL: INTIMIDATION
# ============================================================

# Extract annual offender counts for Intimidation
intimidation_count <- yearly_counts %>%
  filter(offense_name == "Intimidation")

print(intimidation_count)


# Prepare the predictor variable (X) and target variable (y)
X <- intimidation_count$data_year
y <- intimidation_count$yearly_offender_count


# Convert to a data frame for modeling
data_model <- data.frame(X, y)


# Partition the data into training and testing sets
set.seed(42)

train_index <- createDataPartition(
  y,
  p = 0.8,
  list = FALSE
)

train_data <- data_model[train_index, ]
test_data <- data_model[-train_index, ]


# Separate predictor and target variables
X_train <- train_data$X
y_train <- train_data$y

X_test <- test_data$X
y_test <- test_data$y


# Train the Random Forest regression model using 100 trees
set.seed(42)

intimidation_model <- randomForest(
  y ~ X,
  data = train_data,
  ntree = 100
)


# Generate predictions on the testing dataset
y_pred <- predict(
  intimidation_model,
  newdata = data.frame(X = X_test)
)


# Evaluate model performance using Mean Squared Error
intimidation_mse <- mean((y_test - y_pred)^2)

print(paste(
  "Mean Squared Error for Intimidation:",
  intimidation_mse
))


# Predict the annual offender count for 2023
year_2023 <- data.frame(X = 2023)

intimidation_prediction <- predict(
  intimidation_model,
  year_2023
)

print(paste(
  "Predicted annual offender count for Intimidation in 2023:",
  round(intimidation_prediction)
))


# ============================================================
# 6. RANDOM FOREST MODEL: AGGRAVATED ASSAULT
# ============================================================

# Extract annual offender counts for Aggravated Assault
aggravated_count <- yearly_counts %>%
  filter(offense_name == "Aggravated Assault")

print(aggravated_count)


# Prepare the predictor variable (X) and target variable (y)
X <- aggravated_count$data_year
y <- aggravated_count$yearly_offender_count


# Convert to a data frame for modeling
data_model <- data.frame(X, y)


# Partition the data into training and testing sets
set.seed(42)

train_index <- createDataPartition(
  y,
  p = 0.8,
  list = FALSE
)

train_data <- data_model[train_index, ]
test_data <- data_model[-train_index, ]


# Separate predictor and target variables
X_train <- train_data$X
y_train <- train_data$y

X_test <- test_data$X
y_test <- test_data$y


# Train the Random Forest regression model using 100 trees
set.seed(42)

aggravated_assault_model <- randomForest(
  y ~ X,
  data = train_data,
  ntree = 100
)


# Generate predictions on the testing dataset
y_pred <- predict(
  aggravated_assault_model,
  newdata = data.frame(X = X_test)
)


# Evaluate model performance using Mean Squared Error
aggravated_assault_mse <- mean((y_test - y_pred)^2)

print(paste(
  "Mean Squared Error for Aggravated Assault:",
  aggravated_assault_mse
))


# Predict the annual offender count for 2023
year_2023 <- data.frame(X = 2023)

aggravated_assault_prediction <- predict(
  aggravated_assault_model,
  year_2023
)

print(paste(
  "Predicted annual offender count for Aggravated Assault in 2023:",
  round(aggravated_assault_prediction)
))


# ============================================================
# 7. PREPARE THE 2023 PREDICTIONS
# ============================================================

# Create the Simple Assault prediction record
SimAssault_new <- data.frame(
  offense_name = "Simple Assault",
  data_year = 2023,
  yearly_offender_count = round(simple_assault_prediction)
)

SimAssault_count <- rbind(
  SimAssault_count,
  SimAssault_new
)

print(SimAssault_count)


# Create the Intimidation prediction record
int_new <- data.frame(
  offense_name = "Intimidation",
  data_year = 2023,
  yearly_offender_count = round(intimidation_prediction)
)

intimidation_count <- rbind(
  intimidation_count,
  int_new
)

print(intimidation_count)


# Create the Aggravated Assault prediction record
agg_new <- data.frame(
  offense_name = "Aggravated Assault",
  data_year = 2023,
  yearly_offender_count = round(aggravated_assault_prediction)
)

aggravated_count <- rbind(
  aggravated_count,
  agg_new
)

print(aggravated_count)


# Combine the predictions for all three offense categories
pred_new <- bind_rows(
  SimAssault_new,
  int_new,
  agg_new
)

print(pred_new)


# Combine historical observations and 2023 predictions
yearly_counts2023 <- bind_rows(
  yearly_counts,
  pred_new
) %>%
  arrange(offense_name, data_year)

print(yearly_counts2023)


# ============================================================
# 8. CONSOLIDATED MODEL RESULTS
# ============================================================

# Create a summary table of model evaluation and predictions
model_results <- data.frame(
  offense_name = c(
    "Simple Assault",
    "Intimidation",
    "Aggravated Assault"
  ),
  mean_squared_error = c(
    simple_assault_mse,
    intimidation_mse,
    aggravated_assault_mse
  ),
  predicted_offender_count_2023 = round(c(
    simple_assault_prediction,
    intimidation_prediction,
    aggravated_assault_prediction
  ))
)

print(model_results)


# ============================================================
# 9. VISUALIZE HISTORICAL TRENDS AND 2023 PREDICTIONS
# ============================================================

# Historical observations are represented by lines and circles.
# Model-generated predictions are represented by triangles.

results_plot <- ggplot(
  yearly_counts,
  aes(
    x = data_year,
    y = yearly_offender_count,
    color = offense_name,
    group = offense_name
  )
) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  geom_point(
    data = pred_new,
    shape = 17,
    size = 3
  ) +
  geom_text(
    data = pred_new,
    aes(label = round(yearly_offender_count)),
    vjust = -0.7,
    show.legend = FALSE
  ) +
  labs(
    title = "Historical Hate Crime Offender Counts and 2023 Predictions",
    subtitle = "1991–2022: Historical observations | Triangles: 2023 predictions",
    x = "Year",
    y = "Annual Offender Count",
    color = "Offense Category"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5)
  )

print(results_plot)