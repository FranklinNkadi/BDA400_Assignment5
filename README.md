# BDA400 Assignment 5 - Franklin Nkadi

Base R only. Open the extracted directory as the working directory in RStudio or Posit Cloud.

```r
source("load_indicators.R")
source("test_indicators.R")
```

For historical analysis place the original Assignment 1 dataset in this directory as stocks.csv (columns symbol,date,open,high,low,close,volume; ISO dates), then run `source("analyze_stocks.R")` or `Rscript analyze_stocks.R stocks.csv`. Each symbol is processed separately. The example rules are illustrative, not a tested trading strategy. The code includes daily/weekly aggregation, date and price source selection, RSI/SMA filtering and MACD crossing rules.

- **SMA**: Equal-weight mean of each complete window; output length n-period+1.
- **EMA**: Seeds the first value with the first price and updates using 2/(period+1).
- **MACD**: Subtracts long EMA from short EMA, then smooths the difference and calculates the histogram.
- **Standard deviation**: Uses population variance with denominator n, not sample variance.
- **Linear regression**: Uses the exact start and end indices in the supplied pseudocode and ordinary least squares. The inclusive start can yield length+1 points; invalid or degenerate windows are rejected.
- **RSI**: Initializes gains and losses with zeros and follows the specified Wilder update starting at period+1 (including the last seed change again, as in the handout). Flat prices return 50; zero loss with a positive gain returns 100.
- **Stochastic RSI**: Normalizes using the full available RSI range as in the pseudocode, then applies two SMA smoothings. Leading missing values are preserved; a zero range is undefined (NA). This full-series normalization is descriptive and should not be used for historical backtesting.
- **Crossover**: Returns character labels None, Up and Down, as in the pseudocode rather than the conflicting Boolean description.
- **Crossunder**: Returns character labels None, True and False as specified in the pseudocode. Missing comparisons do not trigger signals.

## Verification and submission
Included assertions passed in Posit Cloud on November 27, 2026. Historical data exported from Franklin's Assignment 2 project contains 1,255 observations across five symbols. The supplied output has 52 BUY, 51 SELL and 1,152 HOLD labels. No records meet the combined RSI < 30 and close > SMA20 filter. Initial NA values are indicator warm-up values. The instructor test suite has not been supplied. Upload to GitHub and add the actual repository URL to the cover page. AI assisted in drafting code and documentation; Franklin should review independently.
