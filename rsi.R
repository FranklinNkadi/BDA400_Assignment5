# BDA400 Assignment 5 | Franklin Nkadi
check_period <- function(p) {
  if(length(p)!=1 || !is.numeric(p) || !is.finite(p) || p<1 || p!=floor(p)) stop("Period must be a positive integer")
}
check_data <- function(x) {
  if(!is.numeric(x) || !length(x) || any(!is.finite(x))) stop("Data must be a nonempty finite numeric vector")
}
rsi <- function(data, period) {
  check_period(period); check_data(data)
  n <- length(data); rsi_values <- rep(NA_real_,n)
  if(n<=period) return(rsi_values)
  changes <- diff(data); gains <- pmax(changes,0); losses <- pmax(-changes,0)
  avg_gain <- mean(gains[seq_len(period)]); avg_loss <- mean(losses[seq_len(period)])
  for(i in (period+1):n) {
    avg_gain <- (avg_gain*(period-1)+gains[i-1])/period
    avg_loss <- (avg_loss*(period-1)+losses[i-1])/period
    rsi_values[i] <- if(avg_loss==0) {if(avg_gain==0) 50 else 100} else 100-100/(1+avg_gain/avg_loss)
  }
  rsi_values
}
