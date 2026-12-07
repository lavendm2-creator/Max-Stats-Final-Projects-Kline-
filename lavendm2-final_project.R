library(readr)

# Set your working directory to the folder containing data.csv.
# On ELSA, you can uncomment the next line:
# setwd("/courses/STA145/lavendm2")
data <- read_csv("data.csv")

# Check the number of rows and columns, variable names, and summary.
dim(data)
names(data)
summary(data)

# Table 1: descriptive statistics for the 28 restaurant visits.
# All 28 visits have both a headcount and a Google rating.
table_1 <- data.frame(
  Variable = c("Google stars", "People at 2 p.m."),
  Mean = c(mean(data$star_rating), mean(data$lunch)),
  SD = c(sd(data$star_rating), sd(data$lunch)),
  Minimum = c(min(data$star_rating), min(data$lunch)),
  Maximum = c(max(data$star_rating), max(data$lunch))
)
print(table_1)

# Linear regression: use the 2 p.m. headcount to predict Google rating.
linear_model <- lm(star_rating ~ lunch, data = data)
summary(linear_model)

# Calculate the 95% confidence interval for the slope.
# With 28 visits and 2 estimated coefficients, there are 26 degrees
# of freedom. The corresponding 95% t critical value is 2.0555.
slope_table <- summary(linear_model)$coefficients
slope <- slope_table["lunch", "Estimate"]
margin <- 2.0555 * slope_table["lunch", "Std. Error"]
print(c(lower = slope - margin, upper = slope + margin))

# Figure 1: plot headcount on the x-axis and Google rating on the y-axis.
plot(data$lunch, data$star_rating,
     xlab = "People at 2 p.m.",
     ylab = "Google rating (stars)",
     main = "Google Rating by 2 p.m. Headcount")

# Add the fitted regression line.
abline(linear_model)

# Add dashed quadrant lines at the mean of each variable.
meanx <- mean(data$lunch)
meany <- mean(data$star_rating)
abline(v = meanx, col = "black", lty = 2)
abline(h = meany, col = "black", lty = 2)

# Check linearity and equal spread.
# Look for a curve or a change in the spread of points around zero.
residuals <- linear_model$residuals
plot(data$lunch, residuals,
     xlab = "People at 2 p.m.",
     ylab = "Residual (stars)",
     main = "Residuals by 2 p.m. Headcount")
abline(h = 0)

# Check normality: look for an approximately bell-shaped distribution.
hist(residuals,
     xlab = "Residual (stars)",
     main = "Histogram of Residuals")

# Independence depends on how the visits were collected.
# Independence is uncertain because nearby restaurants may share the same lunch rush.
