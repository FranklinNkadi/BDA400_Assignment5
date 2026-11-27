# BDA400 Assignment 5 | Franklin Nkadi
check_period <- function(p) {
  if(length(p)!=1 || !is.numeric(p) || !is.finite(p) || p<1 || p!=floor(p)) stop("Period must be a positive integer")
}
check_data <- function(x) {
  if(!is.numeric(x) || !length(x) || any(!is.finite(x))) stop("Data must be a nonempty finite numeric vector")
}
stdev <- function(data) {
  check_data(data)
  mean_value <- sum(data)/length(data)
  sqrt(sum((data-mean_value)^2)/length(data))
}
