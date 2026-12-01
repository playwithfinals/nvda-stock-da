# Two charts for the NVDA case study:
#   1. the closing price over the year
#   2. the change from the day before (up days green, down days red)
# They show on screen and are also saved as PNG files in the charts/ folder.

library(quantmod)
# One fixed year of daily prices (28 Nov 2025 to 27 Nov 2026), so the results never change
getSymbols("NVDA", src = "yahoo", from = "2025-11-28", to = "2026-11-28")
df <- data.frame(Date = index(NVDA), Close = as.numeric(Cl(NVDA)))
# No internet? Use: df <- read.csv("data/NVDA_yahoo_1y.csv"); df$Date <- as.Date(df$Date)

dir.create("charts", showWarnings = FALSE)
n <- nrow(df)
daily_change <- diff(df$Close)

# Chart 1: the price over the year ----------------------------------------
draw_price <- function() {
  plot(df$Date, df$Close, type = "l", col = "#1F4E79", lwd = 2,
       xlab = "", ylab = "Share price (US dollars)",
       main = "NVIDIA (NVDA): closing price, 28 Nov 2025 to 27 Nov 2026")
  hi <- which.max(df$Close)
  lo <- which.min(df$Close)
  mark <- c(1, hi, lo, n)
  points(df$Date[mark], df$Close[mark], pch = 19,
         col = c("black", "darkgreen", "purple", "red"))
  text(df$Date[1],  df$Close[1],  "You buy here", pos = 1)
  text(df$Date[hi], df$Close[hi], "Highest",      pos = 3)
  text(df$Date[lo], df$Close[lo], "Lowest",       pos = 4)
  text(df$Date[n],  df$Close[n],  "Price now",    pos = 3)
}
draw_price()                                                     # show it on screen
png("charts/price.png", width = 1600, height = 800, res = 200)   # and save it
draw_price()
invisible(dev.off())

# Chart 2: the change from the day before ----------------------------------
draw_daily <- function() {
  plot(df$Date[-1], daily_change, type = "h", lwd = 2,
       col = ifelse(daily_change > 0, "darkgreen", "red"),
       xlab = "", ylab = "Change from the day before (US dollars)",
       main = "NVDA: daily change in the closing price")
  abline(h = mean(daily_change), lty = 2)                                   # the average day
  abline(h = c(-1, 1) * mean(abs(daily_change)), lty = 3, col = "grey40")   # a typical day
  legend("bottomleft", bty = "n", lty = c(2, 3), col = c("black", "grey40"),
         legend = c("average day (almost zero)", "typical size of a day"))
}
draw_daily()
png("charts/daily.png", width = 1600, height = 800, res = 200)
draw_daily()
invisible(dev.off())
