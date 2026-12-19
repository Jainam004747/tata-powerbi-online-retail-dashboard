# Tata Online Retail Dashboard in Power BI

I built this project while completing the **Tata Group Data Visualisation: Empowering Business with Effective Insights** job simulation on Forage (December 2026). The CEO and CMO of an online retail store asked four business questions. I cleaned about 540,000 sales records in Power Query, built a data model with DAX, and answered each question with a visual in Power BI.

![Question 1: monthly revenue in 2011](screenshots/q1-monthly-revenue-2011.jpg)

## Business questions

| # | Asked by | Question | Visual |
|---|---|---|---|
| 1 | CEO | How did revenue change month by month in 2011, and what are the seasonal trends? | Line chart |
| 2 | CMO | Which 10 countries (excluding the UK) bring the most revenue, and how much quantity do they buy? | Clustered bar chart |
| 3 | CMO | Who are the top 10 customers by revenue? | Column chart, sorted highest first |
| 4 | CEO | Which regions (excluding the UK) have the highest demand, to plan expansion? | Filled map shaded by quantity |

## Tools

- Power BI Desktop
- Power Query (M) for loading and cleaning
- DAX for the date table, calculated column and measures

## Data

`data/Online Retail.xlsx`: 541,909 sales lines from 1 Dec 2010 to 9 Dec 2011 for a UK-based online gift retailer. Columns: InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country.

Source: Chen, D. (2015). *Online Retail* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33 (CC BY 4.0). Forage provided it for this simulation.

## Data cleaning (Power Query)

Every step is an Applied Step, so the cleaning can be checked and repeated. Full code: [`code/power-query-cleaning.m`](code/power-query-cleaning.m)

| Step | Why |
|---|---|
| Set data types (InvoiceNo as text, Quantity whole number, UnitPrice decimal, InvoiceDate date/time) | Cancelled invoices start with "C", so InvoiceNo cannot be a number |
| Remove exact duplicate rows | Duplicates inflate revenue and quantity |
| Remove cancelled orders (InvoiceNo starts with "C") | Report gross sales |
| Check quantity is at least 1 | Removes returns (negative quantities), as the brief asks |
| Check unit price is not below 0 | Removes prices entered in error, as the brief asks |
| Add Revenue = Quantity x UnitPrice | The data has no revenue column |
| Add Month Start and InvoiceDay | Keeps December 2010 and December 2011 apart; date-only key for the date table |

![Power Query applied steps](screenshots/power-query-applied-steps.jpg)

## Data model (DAX)

Full code: [`code/dax-model.dax`](code/dax-model.dax)

- **Date table** from 1 Dec 2010 to 31 Dec 2011, marked as the date table, related many-to-one to `InvoiceDay`
- **Customer** text column so customer IDs show as categories instead of being summed
- **Measures:** Total Revenue, Total Quantity, Total Orders, Total Customers, Avg Order Value, Revenue Excl UK, Quantity Excl UK, Revenue Known Customers, Revenue MoM %

`KEEPFILTERS` in the "Excl UK" measures keeps the chart's own country filter, so the UK simply drops out of the country visuals.

## Visuals and findings

### Question 1: Monthly revenue in 2011 (CEO)
![Question 1](screenshots/q1-monthly-revenue-2011.jpg)

Revenue stayed fairly flat in the first half of the year, with dips in February and April. It climbed from August and peaked in November at about 1.5M. December is a part month, because the data ends on 9 December. **Plan stock, staff and marketing for September to November.**

### Question 2: Top 10 countries by revenue and quantity, excluding the UK (CMO)
![Question 2](screenshots/q2-top10-countries-excl-uk.jpg)

The Netherlands (about 285K revenue, 201K units) and EIRE (about 283K) lead, followed by Germany, France and Australia. The Netherlands buys far more units than EIRE for almost the same revenue, so Dutch customers buy in bulk at lower prices.

### Question 3: Top 10 customers by revenue (CMO)
![Question 3](screenshots/q3-top10-customers.jpg)

Customer 14646 (about 280K) and 18102 (about 260K) are far ahead of the rest; the 10th customer is at about 77K. A few accounts drive a large share of revenue. **A loyalty or account manager plan would help keep them.**

### Question 4: Demand by country, excluding the UK (CEO)
![Question 4](screenshots/q4-demand-map-excl-uk.jpg)

Demand is strongest in Western Europe (the Netherlands, EIRE, Germany, France). Outside Europe, Australia stands out. **These are the best markets for expansion.**

## Dashboards

The file also has a CEO page and a CMO page with KPI cards for revenue, orders, customers and average order value.

| CEO | CMO |
|---|---|
| ![CEO dashboard](screenshots/ceo-dashboard.jpg) | ![CMO dashboard](screenshots/cmo-dashboard.jpg) |

## All four Forage tasks

My answers to every task (business questions, chart choices, visuals, and the 5-minute video script) are in [`docs/forage-task-answers.md`](docs/forage-task-answers.md). The full step-by-step guide with screenshots is [`docs/Tata_PowerBI_Study_Guide.pdf`](docs/Tata_PowerBI_Study_Guide.pdf).

## Recommendations

1. Prepare every year for the autumn peak, September to November.
2. Focus expansion on the Netherlands, EIRE, Germany and France, then Australia.
3. Protect the top customers with a loyalty or account management plan.

## Repository structure

```
report/        Tata_Online_Retail_Dashboard.pbix   (tabs: Question 1 to 4, CEO, CMO)
data/          Online Retail.xlsx
code/          power-query-cleaning.m, dax-model.dax
screenshots/   one image per question, CEO and CMO dashboards, Power Query and the model
screenshots/build-steps/   every step of the build in order (01 to 11)
docs/          Tata_PowerBI_Study_Guide.pdf   (every step with screenshots, quiz answers, video script)
               forage-task-answers.md         (my answers to all 4 Forage tasks and the video script)
certificate/   Tata_Data_Visualisation_Forage_Certificate.pdf
```

## How to open

1. Install Power BI Desktop (free).
2. Open `report/Tata_Online_Retail_Dashboard.pbix`.
3. To refresh the data, go to Transform data > Data source settings and point the source to `data/Online Retail.xlsx` on your computer.
4. Question 4 uses the Filled map. If it is blank, turn on File > Options and settings > Options > Security > "Use Map and Filled Map visuals".

## Certificate

[Certificate of Completion: Data Visualisation: Empowering Business with Effective Insights (Tata, Forage, December 2026)](certificate/Tata_Data_Visualisation_Forage_Certificate.pdf)

## Author

Jainam Patel, MSc Computational Sciences, Laurentian University
