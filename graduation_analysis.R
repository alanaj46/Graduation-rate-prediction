# ============================================================
# Black Student Graduation Rate Prediction
# Data: IPEDS 2024
# Models: Mean Baseline, Ridge Regression, Random Forest
# ============================================================

# ---- 1. Load Libraries ----
library(tidyverse)
library(glmnet)
library(randomForest)

# ---- 2. Load Data ----
data <- read.csv("universities.csv")

# ---- 3. Clean Data ----
clean <- data %>%
  filter(HD2024.Level.of.institution == "Four or more years") %>%
  filter(HD2024.Control.of.institution != "Private for-profit") %>%
  drop_na(DRVGR2024.Graduation.rate..Black..non.Hispanic)

# Convert text columns to binary numeric values
clean$HBCU <- ifelse(clean$HD2024.Historically.Black.College.or.University == "Yes", 1, 0)
clean$Public <- ifelse(clean$HD2024.Control.of.institution == "Public", 1, 0)

# Define features and target variable
features <- c("HBCU",
              "Public",
              "COST1_2024.In.state.average.tuition.for.full.time.undergraduates",
              "COST1_2024.Out.of.state.average.tuition.for.full.time.undergraduates",
              "DRVEF2024.Total..enrollment",
              "DRVEF2024.Percent.of.total.enrollment.that.are.Black.or.African.American")

target <- "DRVGR2024.Graduation.rate..Black..non.Hispanic"

# Remove rows with missing feature values
clean <- clean %>%
  drop_na(all_of(features))

# Confirm dataset size
nrow(clean)

# ---- 4. Split Data 80/20 ----
set.seed(1)
trainIndex <- sample(1:nrow(clean), 0.8 * nrow(clean))
train <- clean[trainIndex, ]
test <- clean[-trainIndex, ]

# Confirm split
nrow(train)
nrow(test)

# ---- 5. Baseline Model (Mean Predictor) ----
mean_prediction <- mean(train$DRVGR2024.Graduation.rate..Black..non.Hispanic)
baseline_predictions <- rep(mean_prediction, nrow(test))
baseline_MAE <- mean(abs(baseline_predictions - test$DRVGR2024.Graduation.rate..Black..non.Hispanic))
baseline_RMSE <- sqrt(mean((baseline_predictions - test$DRVGR2024.Graduation.rate..Black..non.Hispanic)^2))

# ---- 6. Ridge Regression ----
train_x <- as.matrix(train[, features])
train_y <- train[, target]
test_x <- as.matrix(test[, features])
test_y <- test[, target]

ridge_model <- cv.glmnet(train_x, train_y, alpha = 0)
ridge_predictions <- predict(ridge_model, newx = test_x, s = "lambda.min")
ridge_MAE <- mean(abs(ridge_predictions - test_y))
ridge_RMSE <- sqrt(mean((ridge_predictions - test_y)^2))

# ---- 7. Random Forest ----
rf_model <- randomForest(x = train[, features],
                         y = train[, target],
                         ntree = 500)
rf_predictions <- predict(rf_model, newdata = test[, features])
rf_MAE <- mean(abs(rf_predictions - test_y))
rf_RMSE <- sqrt(mean((rf_predictions - test_y)^2))

# ---- 8. Results ----
cat("Baseline MAE:", baseline_MAE, "\n")
cat("Baseline RMSE:", baseline_RMSE, "\n")
cat("Ridge MAE:", ridge_MAE, "\n")
cat("Ridge RMSE:", ridge_RMSE, "\n")
cat("Random Forest MAE:", rf_MAE, "\n")
cat("Random Forest RMSE:", rf_RMSE, "\n")

# ---- 9. Feature Importance ----
importance(rf_model)
varImpPlot(rf_model)

# ---- 10. Predict NC A&T ----
ncat <- clean[clean$institution.name == "North Carolina A & T State University", features]
ncat_prediction <- predict(rf_model, newdata = ncat)
cat("NC A&T Predicted Graduation Rate:", ncat_prediction, "\n")
cat("NC A&T Actual Graduation Rate: 58%\n")