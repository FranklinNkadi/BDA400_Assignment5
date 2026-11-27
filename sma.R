# BDA400 Assignment 5 | Franklin Nkadi
check_period <- function(p) {
  if(length(p)!=1 || !is.numeric(p) || !is.finite(p) || p<1 || p!=floor(p)) stop("Period must be a positive integer")
}
check_data <- function(x) {
  if(!is.numeric(x) || !length(x) || any(!is.finite(x))) stop("Data must be a nonempty finite numeric vector")
}
sma <- function(data, period) {
  check_period(period)
  if (!is.numeric(data)) stop("Data must be numeric")
  if (length(data) < period) stop("Data length should be greater than or equal to the period")
  vapply(seq_len(length(data)-period+1), function(i) mean(data[i:(i+period-1)]), numeric(1))
}
