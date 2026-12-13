# Google Star Ratings and Restaurant Headcounts at 2 p.m.

Max Lavender | STA 145 | Final Project Replication Package

## Research question

Is a restaurant’s Google star rating related to the number of people present at 2 p.m.?

## Data and methods

I collected data from a convenience sample of restaurants I could visit in person, including restaurants at Quaker Bridge Mall. Each row in `data.csv` represents one restaurant visit. I recorded a headcount and a Google star rating for all 28 visits, so I included all 28 in the analysis.

I measured how busy each restaurant was by counting the people present at 2 p.m. and recording the total in `lunch`. Each person counted as one. Using the same time for every visit gave me a consistent point of comparison. The count captures one moment during the day, and restaurant size affects what that count means. For example, 20 people could fill a small café and leave many seats open in a larger restaurant.

I measured restaurant ratings using the Google star rating displayed for each restaurant. I recorded the rating out of five stars, including the decimal, in `star_rating`.

Both variables are quantitative. I used simple linear regression with `lunch` as the predictor and `star_rating` as the outcome. The slope estimates how much the predicted Google rating changes for each additional person present at 2 p.m. Because I used a convenience sample, the findings apply most directly to the visits I observed.

## Repository files

| File | Contents |
|---|---|
| `data.csv` | Restaurant visit data used in the analysis. |
| `lavendm2-final_project.R` | R script that reads the data and reproduces the tables, regression output, and graphs. |
| `README.md` | Description of the data, measures, and steps for reproducing the analysis. |

## How to reproduce the analysis

1. On the repository’s main GitHub page, select **Code → Download ZIP** and extract the ZIP file.
2. Open `lavendm2-final_project.R` in RStudio. Keep `data.csv` in the same folder as the script.
3. In RStudio, select **Session → Set Working Directory → To Source File Location**. This lets R find `data.csv`.
4. If this is your first time using the `readr` package, run `install.packages("readr")` in the R console.
5. Run the following command in the console to execute the entire script and display the results:

```r
source("lavendm2-final_project.R", echo = TRUE)
```

## What the script produces

- **Data checks.** The console displays the dataset dimensions, column names, and summary.
- **Table 1.** The console displays the mean, standard deviation, minimum, and maximum for Google star rating and 2 p.m. headcount.
- **Regression results.** The console displays the estimated slope, its p-value, and the model’s R-squared. It then prints the lower and upper limits of the 95% confidence interval for the slope.
- **Figure 1.** A scatterplot shows headcount on the x-axis and Google star rating on the y-axis. The solid line shows the fitted regression. The dashed lines divide the plot at the mean headcount and mean rating.
- **Assumption checks.** A residual plot helps assess linearity and equal spread. A histogram helps assess whether the residuals are approximately normally distributed. Independence depends on how the visits were collected. Restaurants in the same mall may share a lunch rush.

The graphs appear in RStudio’s **Plots** pane. Use the back arrow in that pane to see the earlier graphs.

## Results

The estimated slope was −0.0116 stars per additional person. In this sample, a difference of 10 people corresponded to a predicted rating about 0.12 stars lower. The 95% confidence interval for the slope ranged from −0.0299 to 0.0066 stars per person, and the p-value was .201. At the .05 significance level, these visits provided insufficient evidence of a linear relationship between 2 p.m. headcount and Google star rating.
