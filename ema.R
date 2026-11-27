# BDA400 Assignment 5 | Franklin Nkadi
check_period <- function(p) {
  if(length(p)!=1 || !is.numeric(p) || !is.finite(p) || p<1 || p!=floor(p)) stop("Period must be a positive integer")
}
check_data <- function(x) {
  if(!is.numeric(x) || !length(x) || any(!is.finite(x))) stop("Data must be a nonempty finite numeric vector")
}
ema <- function(data, period) {
  check_period(period); check_data(data)
  alpha <- 2/(period+1)
  ema_values <- numeric(length(data)); ema_values[1] <- data[1]
  if (length(data)>1) for(i in 2:length(data)) {
    ema_values[i] <- (data[i]-ema_values[i-1])*alpha+ema_values[i-1]
  }
  ema_values
}
