# NVIDIA (NVDA): how did the price behave over one year?

A small, reproducible analysis in R of NVIDIA's daily share price from 28 Nov 2025 to 27 Nov 2026
(251 trading days, data from Yahoo Finance). It answers two questions:

1. How much did the price move over the year?
2. What was the average daily change?

The full write-up is in [`NVDA_Case_Study_Report.pdf`](NVDA_Case_Study_Report.pdf).

## Results

| Question | Answer |
|---|---|
| Price move (first close 177.00 USD, last close 150.49 USD) | **-26.51 USD (-14.98 %)** |
| Average daily change (250 daily changes) | **-0.106 USD per day (-0.014 % per day)** |
| Average size of a day, ignoring up or down | 4.02 USD (2.09 %) |
| Up days / down days | 122 / 128 |
| Highest / lowest close | 239.24 USD (6 Oct 2026) / 125.53 USD (20 Nov 2026) |

The average day hardly moves (about 11 cents down), but a typical day moves about 38 times more than that.
The year's fall is also concentrated: the price was down only 1.8 % until 11 Nov 2026, and about
88 % of the whole fall happened in the last 11 trading days (12 to 27 Nov 2026).

## How it is calculated

Everything uses the daily closing price.

```
price move           = last price - first price
percent move         = price move / first price x 100
daily change         = today's price - yesterday's price
average daily change = sum of all daily changes / number of daily changes
                     = price move / number of daily changes        (-26.51 / 250 = -0.106)
```

The daily changes add up to the total price move (the steps in between cancel out), which is why
the two forms of the average daily change are equal. "Average size of a day" is the same average after
dropping the minus signs.

## Company announcements in the last 11 trading days

NVIDIA made several announcements in this period. Three of them, all from NVIDIA itself:

| Date (2026) | Announcement | Price move |
|---|---|---|
| 12 Nov | [CEO resigns, interim CEO named](https://www.sec.gov/Archives/edgar/data/0001045810/000104581026000082/nvidiaannouncesceotransiti.htm) (the [Form 8-K](https://www.sec.gov/Archives/edgar/data/0001045810/000104581026000082/nvda-20261111.htm) dates the board's acceptance to 11 Nov) | opened 13.1 % below the previous close, closed 4.3 % lower |
| 17 Nov | [Third-quarter results](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-third-quarter-fiscal-2027), published after the US market closed | next trading day closed 2.9 % lower |
| 23 Nov | [Board reinstates the CEO](https://nvidianews.nvidia.com/news/nvidia-board-reinstates-jensen-huang-as-president-ceo-and-board-director) | opened 33.1 % above the previous close, closed 31.5 % higher |

The analysis shows **when** the price moved, not **why**. These events overlap with each other
(and with the wider market), so the data cannot say which one moved the price.

## Run it

1. Install R and RStudio. In R, run `install.packages("quantmod")` once.
2. Double-click `nvda-stock-case-study.Rproj` so RStudio starts in the right folder.
3. Open `R/01_price_move.R` and click **Source**. The output should be:

```
Trading days: 251
Price move: -26.51 USD (-14.98 %)
Average daily change: -0.106 USD (-0.014 % per day)
Average size of a day: 4.02 USD
Up days: 122 | Down days: 128
```

`R/02_charts.R` draws two charts (the price over the year, and the daily change with up days in green and
down days in red) and saves them in a `charts/` folder.
Without internet, use the commented `read.csv(...)` lines at the top of each script to read the saved data instead.

## Repository contents

```
├── NVDA_Case_Study_Report.pdf   the full report
├── R/
│   ├── 01_price_move.R          answers both questions (about 35 lines)
│   └── 02_charts.R              draws the two charts
├── data/NVDA_yahoo_1y.csv       saved copy of the Yahoo Finance prices (Open, High, Low, Close, Adj Close, Volume)
└── nvda-stock-case-study.Rproj  RStudio project file
```

## Data notes and limits

* Source: [Yahoo Finance, NVDA historical prices](https://finance.yahoo.com/quote/NVDA/history). The date
  window is fixed, so the results do not change. Yahoo Finance data is for personal and educational use.
* `data/NVDA_yahoo_1y.csv` is a snapshot taken on 28 Nov 2026. The 251 rows cover every trading day in the
  window, and a sample of rows was re-checked against Yahoo Finance on 29 Nov 2026.
* `Close` is adjusted for stock splits but not for dividends. Using the dividend-adjusted close (`Adj Close`)
  gives a price move of -14.78 % instead of -14.98 %.
* The results depend on the chosen start and end dates: measured from the 6 Oct 2026 peak, the fall to the
  lowest close is 47.5 %.
* The two charts inside the report PDF were drawn with Python (matplotlib); `R/02_charts.R` draws R versions.
* One company over one year says nothing about other stocks or future prices. This is not investment advice.

## License

The code (the R scripts) is under the [MIT License](LICENSE). The Yahoo Finance data, NVIDIA's documents and
the logos in the report belong to their owners and are not covered by it.
