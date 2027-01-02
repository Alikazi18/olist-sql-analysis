# Olist E-commerce Analysis

Analysis of the Olist Brazilian e-commerce dataset (9 tables): cleaned and queried in MySQL, then visualised in a 4-page Power BI dashboard.

## Tools
MySQL, Power BI, DAX

## SQL analysis
- Loaded 9 CSV files using `LOAD DATA LOCAL INFILE`
- Cleaned the data column by column
- Added primary and foreign keys and built an ER diagram
- Answered business questions with SQL

| # | Question | Finding |
|---|---|---|
| 1 | How does revenue change by month? | Revenue peaked in Nov 2017 (R$987,765), followed by May 2018 (R$977,545) |
| 2 | Which states bring the most revenue? | SP leads with R$5.07M (38.33% of sales), then RJ with R$1.76M (13.31%) |
| 3 | How many new customers join each month? | Nov 2017 had the most new customers (7,304) |
| 4 | How many customers are one-time vs repeat? | About 97% of customers never return |
| 5 | Does late delivery affect review scores? | Late orders average 2.27 stars vs 4.29 for on-time |
| 6 | Which categories perform best and worst? | Health & Beauty is highest (R$1.23M), Security & Services lowest (R$283) |

### ER Diagram
![ER diagram](er_diagram.png)

## Power BI dashboard
- **Delivery:** 91.9% of orders arrive on time. Late orders spend far longer with the carrier (25.7 vs 7.8 days).
- **Reviews:** Late orders average a 2.6 review score, on-time orders 4.2.
- **Late peaks:** Late rates were highest in Feb–Mar 2018, with another rise in Nov 2017.
- **Sales:** Health & Beauty, Watches & Gifts, and Bed, Bath & Table bring in about 26% of product revenue.
- **Payments:** Credit cards account for about 78% of payment value.
- **Location:** AL (24%) and MA (20%) have the highest late rates. São Paulo city has the most orders.

Download the `.pbix` file from this repository and open it in Power BI Desktop.

## Screenshots

### Products
![Products](Products.png)

### Orders
![Orders](orders.png)

### Delivery
![Delivery](delivery.png)

### Location
![Location](location.png)

## Files
- `Olist_ecomm_proj.sql` - loading, cleaning, keys and analysis
- `er_diagram.png` - table relationships
- `*.png` - dashboard screenshots

### Power BI 
[Download the Power BI file from Google Drive](https://drive.google.com/file/d/1t0Vkq3t3e28vj4aGF_41sx4sCen8IgJV/view?usp=drive_link) and open it in Power BI Desktop.

## Dataset
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
