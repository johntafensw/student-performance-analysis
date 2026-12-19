
# Project: Student Performance Analysis
# Author: Bo
# Purpose: Analyse student test scores

# 1. Create dataset
students <- data.frame(
  Student_ID = 1:10,
  Gender = c("F", "M", "F", "M", "F",
             "M", "F", "M", "F", "M"),
  Study_Hours = c(2, 3, 5, 4, 6, 2, 7, 5, 3, 6),
  Test_Score = c(55, 60, 75, 68, 85,
                 58, 90, 78, 65, 88)
)

# 2. Descriptive statistics
mean_score <- mean(students$Test_Score)
sd_score <- sd(students$Test_Score)

cat("Average test score:", mean_score, "\n")
cat("Standard deviation:", sd_score, "\n")

# 3. Correlation analysis
correlation <- cor(
  students$Study_Hours,
  students$Test_Score
)

cat("Correlation:", correlation, "\n")

# 4. Linear regression
model <- lm(Test_Score ~ Study_Hours, data = students)

summary(model)

# 5. Visualisation
plot(
  students$Study_Hours,
  students$Test_Score,
  main = "Study Hours and Test Scores",
  xlab = "Study Hours",
  ylab = "Test Score",
  pch = 19
)

abline(model, col = "red", lwd = 2)
# 6. Calculate average study hours
mean_study_hours <- mean(students$Study_Hours)

cat("Average study hours:", mean_study_hours, "\n")
