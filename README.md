# Restaurant Google Ratings and 2 p.m. Lunch Crowds

## Research question

Is a restaurant’s Google star rating related to the number of people inside at 2 p.m.?

## Data and measurement

I analyzed 28 restaurant observations from Quaker Bridge Mall and TCNJ’s Campus Town. The restaurants were chosen because they were accessible, making this a convenience sample. I analyzed the data but did not personally collect it.

- Each row in the dataset represents one restaurant visit.
- `lunch` is the number of people inside the restaurant at 2 p.m., excluding employees. Counting at the same time makes the visits easier to compare. It measures how busy the restaurant was at that moment.
- `star_rating` is the restaurant’s Google rating out of five stars. The ratings were looked up after the visits and recorded with decimals.
- All 28 observations had both a headcount and a Google rating, so I included all 28 in the analysis.
- The two entries named DoneRight Doner Kebab represent different locations. One had 27 people at 2 p.m., and the other had 13.

## Files

- `data.csv` contains the restaurant observations.
- The `.R` file contains the code that creates the descriptive statistics table, runs the linear regression, and produces the graphs.

## How to run the analysis

1. On the GitHub repository page, click **Code**, then **Download ZIP**.
2. Extract the ZIP and keep the R script and `data.csv` in the same folder.
3. Open RStudio. Choose **Session > Set Working Directory > Choose Directory** and select the folder containing both files.
4. If the `readr` package is not installed, type `install.packages("readr")` in the Console and press Enter.
5. Open the `.R` file. Click the arrow next to **Source** and choose **Source with Echo**.
6. In the Console, look for Table 1, the regression results, and the 95% confidence interval for the slope.
7. In the Plots pane, use the back arrow to see all three graphs: the scatterplot of Google rating by headcount, the residual plot, and the histogram of residuals.

## Expected result

The regression uses the 2 p.m. headcount to predict Google star rating. The slope is about −0.0116 stars per person, and the p-value is .201. In this sample, restaurants with 10 more people had a predicted rating about 0.12 stars lower. The evidence was too weak to conclude that lunch crowd size and Google rating have a linear relationship.
