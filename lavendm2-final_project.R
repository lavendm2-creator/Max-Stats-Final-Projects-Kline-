library(readr)

# Set your working directory to the folder containing data.csv.
# On ELSA, uncomment the next line if your files are in this folder:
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

# Use the 2 p.m. headcount to predict Google star rating.
linear_model <- lm(star_rating ~ lunch, data = data)
summary(linear_model)

# Calculate the 95% confidence interval for the slope.
# With 28 visits and 2 estimated coefficients, there are 26 degrees
# of freedom. The 95% t critical value is approximately 2.0555.
slope_table <- summary(linear_model)$coefficients
slope <- slope_table["lunch", "Estimate"]
margin <- 2.0555 * slope_table["lunch", "Std. Error"]

print(c(lower = slope - margin, upper = slope + margin))

# UPDATED PLOTTING SECTION -------------------------------------------

# Diagnostic plot: check linearity and equal spread.
# Each residual is the actual rating minus the predicted rating.
residuals <- linear_model$residuals

plot(data$lunch, residuals,
     xlab = "People at 2 p.m.",
     ylab = "Residual (stars)",
     main = "Residuals by 2 p.m. Headcount")

# Draw a horizontal line at zero on the diagnostic plot.
abline(h = 0)

# Figure 1: Google rating by 2 p.m. headcount.
# This plot starts a new graph.
plot(data$lunch, data$star_rating,
     xlab = "People at 2 p.m.",
     ylab = "Google rating (stars)",
     main = "Figure 1. Google Rating by 2 p.m. Headcount")

# Draw the fitted regression line.
abline(linear_model)

# Draw dashed quadrant lines at the mean headcount and mean rating.
meanx <- mean(data$lunch)
meany <- mean(data$star_rating)

abline(v = meanx, col = "black", lty = 2)
abline(h = meany, col = "black", lty = 2)

# Figure 2: histogram for checking whether residuals are
# approximately bell-shaped. Each bar counts visits in a residual range.
hist(residuals,
     xlab = "Residual (stars)",
     ylab = "Frequency",
     main = "Figure 2. Histogram of Residuals")

# Independence depends on how the visits were collected.
# Nearby restaurants may share the same lunch rush.
