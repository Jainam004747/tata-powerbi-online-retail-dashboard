# Forage Tata Data Visualisation: my answers to all 4 tasks

Scenario: I am a data analyst for an online retail store. The CEO and CMO want to understand how the business is performing, where its strengths are, and where the growth opportunities are for expansion.

| Task | What I did | Submitted |
|---|---|---|
| 1. Framing the business scenario | Wrote 4 questions each for the CEO and CMO | Text answer |
| 2. Choosing the right visuals | Picked the best chart for 5 scenarios | Multiple-choice quiz |
| 3. Creating effective visuals | Cleaned the data and built 4 visuals in Power BI | `report/Tata_Online_Retail_Dashboard.pbix` |
| 4. Communicating insights | Wrote a 5-minute script and recorded a video | Video |

## Task 1: Framing the business scenario

**Questions for the CEO**

1. How did monthly revenue change across 2011, and which months had the highest and lowest sales?
2. Which 10 countries, apart from the United Kingdom, bring in the most revenue and buy the most units?
3. How much of our total revenue comes from the United Kingdom compared with all other countries put together?
4. Is the average order value growing or falling over time, and what does that mean for our pricing and growth plans?

**Questions for the CMO**

1. Who are our top 10 customers by revenue, and how much do they contribute to total sales?
2. Which countries outside the United Kingdom show the highest demand by quantity, so we know where to focus expansion?
3. In which months do customers buy the most, so we can plan campaigns ahead of the busy season?
4. How many of our customers buy from us more than once, and how can we turn one-time buyers into repeat customers?

## Task 2: Choosing the right visuals

| # | Scenario | Answer | Why |
|---|---|---|---|
| 1 | CEO: revenue as a time series for the year, seasonal trends, forecast | Line chart | Change over time with months on the X-axis |
| 2 | CMO: top 10 countries by revenue plus the product breakdown on one chart | Stacked bar chart | Bar length compares countries; segments show products |
| 3 | CEO: minimum, first quartile, median, third quartile, maximum of average revenue by country | Boxplot | The five-number summary |
| 4 | CMO: top 10 customers, highest first and declining | Column chart | Sorted columns compare separate items |
| 5 | CEO: demand in every country, one view, no hovering, for expansion | Map chart | Regions at a glance |

Rule I used: decide the chart's job first (comparison, composition, distribution or relationship), then pick the simplest chart for that job.

## Task 3: Creating effective visuals

Data cleanup asked for in the brief:

- Quantity must not be below 1 unit (removes returns)
- Unit price must not be below $0 (removes pricing errors)

I also set data types, removed exact duplicates and removed cancelled invoices (starting with "C"). Code: [`code/power-query-cleaning.m`](../code/power-query-cleaning.m)

| Question | Visual | Key finding |
|---|---|---|
| 1. CEO: monthly revenue, 2011 only | Line chart | Flat first half, climbs from August, peaks in November (about 1.5M); December is a part month |
| 2. CMO: top 10 countries by revenue and quantity, no UK | Clustered bar chart | Netherlands (285K revenue, 201K units) and EIRE (283K) lead, then Germany, France, Australia |
| 3. CMO: top 10 customers by revenue | Column chart, sorted | 14646 (280K) and 18102 (260K) far ahead; 10th is about 77K |
| 4. CEO: demand by country, no UK | Filled map shaded by quantity | Western Europe strongest; Australia leads outside Europe |

## Task 4: 5-minute video script

**Opening (25 s), show Question 1 tab.** Good afternoon. Thank you for your time. You asked me four questions about our online store: two from the CEO about revenue and demand, and two from the CMO about our best markets and customers. Today I will walk you through how I prepared the data, what each chart tells us, and where I see the best opportunities to grow.

**Loading and cleaning (60 s), show Power Query Applied Steps.** I worked in Power BI. I loaded the Online Retail file, which has about 540,000 sales lines from December 2010 to December 2011. Each line has the invoice, product, quantity, unit price, date, customer and country. Before building any chart, I cleaned the data in Power Query, because bad data leads to wrong decisions. First, I set the right data types, for example invoice numbers as text, because cancelled invoices start with the letter C. Second, I removed exact duplicate rows. Third, I removed the cancelled orders. Then I added the two checks you asked for: quantity must be at least 1, which removes returns, and unit price must not be below zero, which removes pricing errors. Finally, I added a Revenue column, quantity times unit price, and a date table so the months sort in the right order and December 2010 stays separate from December 2011. Every step is recorded, so the analysis can be checked and repeated.

**Question 1 (55 s), show Question 1 tab.** The CEO wanted to see revenue for each month of 2011, to understand seasonal trends and plan next year's forecast. A line chart is the clearest way to show change over time. Revenue was fairly flat in the first half of the year, with dips in February and April. From August it rose steadily, and it peaked in November at about 1.5 million. December looks like a sharp drop, but that is only because the data stops on the 9th of December, so it is a part month, not a real fall. The key point is that our busiest season is autumn, leading into the holidays. I recommend we plan stock, staffing and marketing for September to November, and use this pattern as the starting point for next year's forecast.

**Question 2 (55 s), show Question 2 tab.** The CMO wanted the top 10 countries by revenue, with quantity sold alongside, and without the United Kingdom, since the UK is our home market and would hide everyone else. I used a clustered bar chart so revenue and quantity sit side by side for each country. The Netherlands leads with about 285 thousand in revenue and 201 thousand units. EIRE is almost level on revenue at about 283 thousand, followed by Germany, France and Australia. There is a useful difference here: the Netherlands buys many more units than EIRE for nearly the same revenue. That suggests Dutch customers buy in bulk at lower prices, while Irish customers buy higher-value items. Marketing could reflect that, with volume offers for the Netherlands and premium ranges for EIRE.

**Question 3 (50 s), show Question 3 tab.** Next, the CMO wanted to see our top 10 customers, from the highest revenue down, so the team can keep them satisfied. I used a column chart sorted from highest to lowest, and excluded sales with no customer ID. Customer 14646 is our biggest buyer at about 280 thousand, followed by 18102 at about 260 thousand and 17450 at about 194 thousand. After the top two, revenue drops quickly, and the tenth customer is at about 77 thousand. This tells us a small group of customers brings in a large share of our sales, which is both a strength and a risk. I recommend a loyalty programme or a dedicated account manager for these customers, so we keep them and grow them.

**Question 4 (50 s), show Question 4 tab.** Finally, the CEO wanted to see where demand is highest across all countries, excluding the UK, on one view, to guide the expansion strategy. I used a filled map shaded by quantity sold: the darker the country, the higher the demand, so no scrolling or hovering is needed. Demand is clearly strongest in Western Europe, led by the Netherlands, EIRE, Germany and France. Outside Europe, Australia stands out as the strongest market. These are the regions where customers already know and buy our products, so they are the most lucrative places to expand.

**Summary (35 s), show CEO dashboard.** To sum up, I see three actions. First, prepare every year for the autumn peak, from September to November. Second, focus expansion on the Netherlands, EIRE, Germany and France, and look at Australia as the next market outside Europe. Third, protect our top customers with a loyalty or account management plan. Thank you. I am happy to take any questions.

## Final review quiz

| # | Question | Answer |
|---|---|---|
| 1 | Framing an analysis for senior leaders | Anticipate the CEO's and CMO's questions, then align the analysis with their priorities |
| 2 | Whose perspectives the framing questions address | The CEO and CMO |
| 3 | Main business outcome leadership wants | Guidance on where the business performs well, to support expansion planning |
| 4 | Visual for seasonal revenue trends | Line chart |
| 5 | Revenue by country with a product breakdown | Stacked bar chart |
| 6 | Minimum, Q1, median, Q3, maximum by country | Boxplot |
| 7 | Data checks before building visuals | Exclude quantity below 1 or unit price below $0 |
| 8 | Tools for the visuals | Tableau or Power BI |
| 9 | Country left out of the country visuals | The United Kingdom |
| 10 | How to present to the CEO and CMO | Explain the data cleanup and give context for each scenario tied to their questions |
