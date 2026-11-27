# BDA400 Assignment 5 | Franklin Nkadi
check_period <- function(p) {
  if(length(p)!=1 || !is.numeric(p) || !is.finite(p) || p<1 || p!=floor(p)) stop("Period must be a positive integer")
}
check_data <- function(x) {
  if(!is.numeric(x) || !length(x) || any(!is.finite(x))) stop("Data must be a nonempty finite numeric vector")
}
stoch_rsi <- function(data, period, k_period, d_period) {
  check_period(k_period); check_period(d_period)
  r <- rsi(data,period); valid <- r[is.finite(r)]
  k_values <- rep(NA_real_,length(r))
  if(length(valid)>0 && max(valid)>min(valid)) k_values <- (r-min(valid))/(max(valid)-min(valid))
  smooth <- function(x,p) if(length(x)<p) numeric(0) else sma(x,p)
  k_line <- smooth(k_values,k_period)
  d_line <- smooth(k_line,d_period)
  list(k_line=k_line,d_line=d_line)
}
