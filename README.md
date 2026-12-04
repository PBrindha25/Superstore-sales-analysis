# Superstore Sales Analysis

End-to-end analysis of retail sales data using **Python, SQL and Power BI**: data cleaning, business questions in SQL, an interactive dashboard, and a 12-month sales forecast.

## 

## Dashboard

!\[Dashboard](dashboard/dashboard.png)

Power BI dashboard with KPIs (total sales, total profit, profit margin, total orders), monthly sales trend, profit by sub-category, and sales and profit by region. It can be filtered by year and category.

## 

## Dataset

Superstore Sales dataset (Kaggle): 9,994 order lines and 21 columns, covering 2011 to 2014. The data had no missing values or duplicates. Dates were stored as text and were converted to proper date format.

## 

## Tools Used

* **Python** (pandas, matplotlib, statsmodels) for cleaning and forecasting
* **SQLite and SQL** (aggregations, window functions, CASE statements) for analysis
* **Power BI** (DAX measures) for the dashboard
* **Jupyter Notebook**

## 

## Key Findings

1. **Furniture sells a lot but earns little.** Furniture sales ($742K) exceed Office Supplies ($719K), but profit is only $18K (2.5% margin) against $122K (17.0%). Technology leads with $145K profit (17.4% margin).
2. **Sales recovered after a dip.** Sales fell 2.8% in 2012, then grew 29.3% in 2013 and 20.6% in 2014, reaching $734K.
3. **Tables lose the most money.** Tables lost $17.7K on $207K of sales. Bookcases (-$3.5K) and Supplies (-$1.2K) also lose money. Machines have $189K of sales but only $3.4K of profit.
4. **Heavy discounts destroy profit.** Order lines with no discount average $66.90 profit. Discounts over 20% average -$97.18 per line, and those 1,393 lines lost $135K in total, which is about 47% of the company's total profit.
5. **Sales are spread across many customers.** The top 10 customers account for about 6.7% of total sales.
6. **Discounts explain part of the losses.** Tables (26.1% average discount) and Bookcases (21.1%) combine high discounts with losses, and Machines (30.6%) earn almost nothing. However, Binders earn $30K profit despite the highest average discount (37.2%), and Supplies lose money at a low discount (7.7%), so discounting is not the only driver.

## 

## Recommendations

* Cap discounts at about 20%.
* Review discounts and pricing for Tables, Bookcases and Machines first.
* Investigate the costs of Supplies separately, since its losses are not explained by discounts.

## 

## Sales Forecast

!\[Forecast](dashboard/forecast.png)

* **Method:** Holt-Winters exponential smoothing (additive trend and seasonality, 12-month cycle) on monthly sales.
* **Validation:** the model was trained on 2011 to mid-2014 and tested on the last 6 months. **MAPE: 15.8%.**
* **What it shows:** the model captures the yearly seasonal pattern (a strong Q4 peak) but underestimates how fast sales were growing in the most recent months.
* **2015 forecast:** about $\[X] in total sales, \[Y]% versus 2014.
* **Limitation:** with only 4 years of data, the seasonal pattern is based on few cycles, so the forecast should be read as an indicative range, not an exact figure.

## 

## SQL Business Questions

1. Which category earns the most profit?
2. How did sales grow each year?
3. Who are the top 10 customers by sales?
4. Which sub-categories lose money?
5. Do discounts hurt profit?
6. Which sub-categories get the highest average discounts, and do they match the ones losing money?

All queries are in [`sql/business\_questions.sql`](sql/business_questions.sql).

## 

## Project Structure

```
superstore-sales-analysis/
├── data/
│   └── (Superstore.csv, superstore.db)
├── notebooks/
│   ├── 01\_cleaning\_and\_sql.ipynb
│   └── 02\_forecasting.ipynb
├── sql/
│   └── business\_questions.sql
├── dashboard/
│   ├── superstore\_dashboard.pbix
│   ├── dashboard.png
│   └── forecast.png
└── README.md
```

## How to Run

1. Download the Superstore Sales dataset from Kaggle and place it in `data/` as `Superstore.csv`.
2. Run `notebooks/01\_cleaning\_and\_sql.ipynb` to clean the data, build the SQLite database and run the SQL questions. It also exports `data/superstore\_clean.csv`.
3. Run `notebooks/02\_forecasting.ipynb` to build the forecast.
4. Open `dashboard/superstore\_dashboard.pbix` in Power BI Desktop.

## 

## Author

Brindha P

