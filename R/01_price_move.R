# NVIDIA (NVDA): how much did the price move in a year,
# and what was the average daily change?
#
# How to run: open this file in RStudio and click "Source"
# (or run it line by line with Ctrl+Enter).

# install.packages("quantmod")   # run once if you don't have it yet
library(quantmod)

# 1. Get the data ---------------------------------------------------------
# One fixed year of daily prices (28 Nov 2025 to 27 Nov 2026), so the results never change
getSymbols("NVDA", src = "yahoo", from = "2025-11-28", to = "2026-11-28")
df <- data.frame(Date = index(NVDA), Close = as.numeric(Cl(NVDA)))

# No internet? Use the saved copy of the same data instead:
# df <- read.csv("data/NVDA_yahoo_1y.csv")
# df$Date <- as.Date(df$Date)

n <- nrow(df)
cat(sprintf("Trading days: %d\n", n))

# 2. Q1: how much did the price move? -------------------------------------
first <- df$Close[1]
last  <- df$Close[n]
move     <- last - first          # in dollars
move_pct <- move / first * 100    # in percent
cat(sprintf("Price move: %.2f USD (%.2f %%)\n", move, move_pct))

# 3. Q2: what was the average daily change? -------------------------------
daily_change <- diff(df$Close)                           # today minus yesterday, in dollars
daily_pct    <- daily_change / head(df$Close, -1) * 100  # the same, in percent
cat(sprintf("Average daily change: %.3f USD (%.3f %% per day)\n",
            mean(daily_change), mean(daily_pct)))
cat(sprintf("Average size of a day: %.2f USD\n", mean(abs(daily_change))))  # ignoring up or down

# 4. Up days vs down days -------------------------------------------------
cat(sprintf("Up days: %d | Down days: %d\n", sum(daily_change > 0), sum(daily_change < 0)))
