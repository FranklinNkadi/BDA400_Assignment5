# BDA400 Assignment 5 | Franklin Nkadi
check_period <- function(p) {
  if(length(p)!=1 || !is.numeric(p) || !is.finite(p) || p<1 || p!=floor(p)) stop("Period must be a positive integer")
}
check_data <- function(x) {
  if(!is.numeric(x) || !length(x) || any(!is.finite(x))) stop("Data must be a nonempty finite numeric vector")
}
linreg <- function(regressionSource, regressionLength, regressionOffset) {
  check_data(regressionSource); check_period(regressionLength)
  n <- length(regressionSource)
  if (regressionLength>n) stop("regressionLength cannot be greater than the number of elements in regressionSource")
  if (length(regressionOffset)!=1 || !is.numeric(regressionOffset) || !is.finite(regressionOffset) || regressionOffset<0 || regressionOffset!=floor(regressionOffset) || regressionOffset>=regressionLength) stop("Invalid regressionOffset")
  start_index <- max(1,n-regressionLength+regressionOffset)
  end_index <- min(n,n-regressionOffset)
  if (end_index<=start_index) stop("Regression requires at least two points")
  y <- regressionSource[start_index:end_index]; x <- seq_along(y)
  slope <- sum((x-mean(x))*(y-mean(y)))/sum((x-mean(x))^2)
  intercept <- mean(y)-slope*mean(x)
  list(slope=slope, intercept=intercept, predicted_values=slope*x+intercept)
}
