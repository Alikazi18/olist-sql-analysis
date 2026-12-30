# Olist E-commerce SQL Analysis

End-to-end analysis of the Olist Brazilian e-commerce dataset (9 tables) in MySQL.

## What I did
- Loaded 9 CSV files using `LOAD DATA LOCAL INFILE`
- Cleaned the data column by column
- Added primary and foreign keys and built an ER diagram
- Answered business questions with SQL

## Questions and findings
| # | Question | Finding |
|---|---|---|
| 1 | How does revenue change by month? | Revenue peaked in Nov 2017 (R$987,765), followed by May 2018 (R$977,545) |
| 2 | Which states bring the most revenue? | SP leads with R$5.07M (38.33% of sales), then RJ with R$1.76M (13.31%) |
| 3 | How many new customers join each month? | Nov 2017 had the most new customers (7,304) |
| 4 | How many customers are one-time vs repeat? | About 97% of customers never return |
| 5 | Does late delivery affect review scores? | Late orders average 2.27 stars vs 4.29 for on-time |
| 6 | Which categories perform best and worst? | Health & Beauty is highest (R$1.23M), Security & Services lowest (R$283) |

## Files
- `Olist_ecomm_proj.sql` - loading, cleaning, keys and analysis
- `er_diagram.png` - table relationships

## Dataset
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
