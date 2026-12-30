# 📈 Do higher profits drive stock prices up?

![SQLite](https://img.shields.io/badge/SQLite-003B57?logo=sqlite&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
![Status](https://img.shields.io/badge/status-completed-brightgreen)

> **Short answer: not always.** Between 2013 and 2015, the sectors with the biggest stock gains were not necessarily the ones with the biggest profit growth.

![Dashboard](dashboard.png)

## 🎯 The challenge

As a newly hired analyst at an asset manager, I had to answer: **which sector won, and did profits keep up with prices?**

## 🔍 Key findings

| Sector | Avg. stock return | Avg. profit change |
|---|---:|---:|
| Health Care | 95.1% | 16.1% |
| Information Technology | 86.9% | 44.8% |
| Consumer Staples | 69.0% | 1.8% |
| Industrials | 55.9% | 49.3% |
| Consumer Discretionary | 54.7% | 453.3% |
| Financials | 50.5% | 28.7% |
| Real Estate | 32.3% | 150.9% |
| Materials | 24.0% | 12.9% |
| Utilities | 22.5% | 3.8% |
| Telecommunications Services | 19.9% | 14.0% |
| Energy | -11.4% | -372.9% |

*Period: 2013–2015.*

- 🏥 **Health Care led** stock returns with modest average profit growth.
- 🛢️ **Energy** was the only sector where both fell sharply.
- ⚠️ **Averages are sensitive to outliers**, so large values such as 453% should be read with care.

### Individual stocks (2010–2016)

| 🚀 Top returns | | ⚡ Highest risk | |
|---|---:|---|---:|
| NFLX | 1520% | FSLR | 4.20% |
| REGN | 1390% | CHK | 4.16% |
| ULTA | 1252% | AAL | 4.00% |

*Risk = average daily high-low range as % of close, stocks with full price history (1,762 trading days).*

## 🧹 Data quality

| Check | Result |
|---|---|
| Companies registered | 505 |
| With prices | 501 |
| With financial statements | 448 |
| With all three | 447 (88.5%) |

The `For Year` column had 173 blanks and a year `1215`, so `Period Ending` was used instead.

## 🛠️ Method

1. **Quality checks** on the three main tables.
2. **Return and risk** per stock, using split-adjusted prices and a self-join.
3. **Sector comparison**, joining prices, financials and company data.
4. **One-screen dashboard** in Excel.

## 📌 Limitations

- Profit change includes only companies **profitable in 2013** (421 companies), so the return and profit groups are not identical.
- Returns are price only (**no dividends**).
- The company list may favor survivors.
- Telecom has very few companies (2 in the profit analysis).
- This shows what happened together, **not cause and effect**. It is not investment advice.

## 📂 Files

| File | Content |
|---|---|
| `*.sql` | Queries, with comments |
| `dashboard_acoes.xlsx` | Data and dashboard |
| `dashboard.png` | Dashboard preview |

**Dataset:** [New York Stock Exchange (Kaggle, dgawlik/nyse)](https://www.kaggle.com/datasets/dgawlik/nyse). Raw data is not included in this repository.

## 👤 Author

**Luis** · [github.com/Luizgarcg](https://github.com/Luizgarcg)
