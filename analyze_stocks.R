source("load_indicators.R")
args <- commandArgs(trailingOnly=TRUE)
path <- if(length(args)) args[1] else "stocks.csv"
if(!file.exists(path)) stop("Supply the historical CSV from Assignment 1")
raw <- read.csv(path,stringsAsFactors=FALSE)
names(raw) <- tolower(names(raw))
if(!"symbol" %in% names(raw) && "ticker" %in% names(raw)) names(raw)[names(raw)=="ticker"] <- "symbol"
required <- c("symbol","date","open","high","low","close","volume")
stopifnot(all(required %in% names(raw)))
raw$date <- as.Date(raw$date); stopifnot(!anyNA(raw[required]))
stopifnot(!anyDuplicated(raw[c("symbol","date")]))
for(col in required[3:7]) stopifnot(is.numeric(raw[[col]]),all(is.finite(raw[[col]])))
stock_frames <- split(raw,raw$symbol)
filter_stock <- function(d,start=min(d$date),end=max(d$date),timeframe="daily") {
  d <- d[d$date>=as.Date(start) & d$date<=as.Date(end),]; d <- d[order(d$date),]
  if(timeframe=="weekly" && nrow(d)) {
    weeks <- split(d,format(d$date,"%Y-%U"))
    d <- do.call(rbind,lapply(weeks,function(w) data.frame(symbol=w$symbol[1],date=tail(w$date,1),open=w$open[1],high=max(w$high),low=min(w$low),close=tail(w$close,1),volume=sum(w$volume))))
  } else if(!timeframe %in% c("daily","weekly")) stop("Use daily or weekly")
  d
}
compute <- function(d,price_source="close") {
  d <- filter_stock(d); x <- d[[price_source]]; n <- length(x)
  if(n<20) return(NULL)
  d$sma20 <- c(rep(NA_real_,19),sma(x,20)); d$ema12 <- ema(x,12)
  m <- macd(x,12,26,9); d$macd <- m$macd_line; d$signal <- m$signal_line; d$histogram <- m$histogram
  d$rsi14 <- rsi(x,14); s <- stoch_rsi(x,14,3,3)
  d$stoch_k <- c(rep(NA_real_,2),s$k_line); d$stoch_d <- c(rep(NA_real_,4),s$d_line)
  d$stdev20 <- c(rep(NA_real_,19),vapply(20:n,function(i) stdev(x[(i-19):i]),numeric(1)))
  d$regression_slope <- c(rep(NA_real_,19),vapply(20:n,function(i) linreg(x[seq_len(i)],19,0)$slope,numeric(1)))
  up <- crossover(d$macd,d$signal); down <- crossunder(d$macd,d$signal)
  d$rule <- ifelse(up=="Up","BUY",ifelse(down=="True","SELL","HOLD"))
  d
}
results <- do.call(rbind,lapply(stock_frames,compute))
if(is.null(results)) stop("No symbol has at least 20 rows")
write.csv(results,"indicator_results.csv",row.names=FALSE)
write.csv(subset(results,!is.na(rsi14) & rsi14<30 & close>sma20),"filtered_stocks.csv",row.names=FALSE)
