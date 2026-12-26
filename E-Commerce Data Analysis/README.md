# E-Commerce Data Analysis

Six dashboards that explore sales for a retail business in Bangladesh: what sells, where, when, and how customers pay.

**Tools:** Tableau Public, star schema data model

![Sales dashboard](ECommerce%20Data%20Analysis%20-%20Sales%20Dashboard.png)

## Data

[E-Commerce Data Analysis](https://www.kaggle.com/datasets/mmohaiminulislam/ecommerce-data-analysis) on Kaggle. One transactions table links to five others: Customer, Item, Store, Time, and Payment.

## Key findings

- **Dhaka leads because it has the most stores.** The Dhaka division brings in 40.8M of 105.4M total sales (39%) from 280 of 726 stores. Sales per store are about 145K in every division.
- **Cards dominate.** 90% of sales value is paid by card, 8% by mobile, and 3% by cash. The average transaction is about 105 for all three.
- **Revenue is spread across many customers.** The average customer spends 11,468 over about 109 purchases, and the top 20 customers bring in only 0.3% of sales.
- **All products sell similar amounts,** from 21.6K to 24.0K units each. Price has little effect on demand, so higher-priced items such as Red Bull earn the most.
- **Sales are steady.** February and day 31 look low only because of the calendar. Their daily averages are normal.

Sales this even, with no busy hours, suggest that the data may be simulated.

## Recommendations

- Compare regions by sales per store, not only by total sales.
- Look after the whole customer base, because revenue does not depend on a few big spenders.
- Keep card checkout fast and reliable, and offer rewards for mobile payment.
- Test small price increases on a few products and measure demand.

## Dashboards

Open the interactive versions on Tableau Public. Images are also in this folder.

| Dashboard | Question it answers |
| --- | --- |
| [Sales](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/ECommerceDataAnalysis-SalesDashboard/SalesDashboard) | How do sales change by month, item, and region? |
| [Customer](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/ECommerceDataAnalysis-CustomerDashboard/CustomerDashboard) | How much do customers spend, and where do they buy? |
| [Product](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/ECommerceDataAnalysis-ProductDashboard/ProductDashboard) | Which items and suppliers do best? |
| [Store](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/ECommerceDataAnalysis-StoreDashboard/StoreDashboard) | Which districts sell the most? |
| [Payment](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/ECommerceDataAnalysis-PaymentDashboard/PaymentDashboard) | How do customers pay? |
| [Time](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/ECommerceDataAnalysis-TimeDashboard/TimeDashboard) | When do sales happen? |
