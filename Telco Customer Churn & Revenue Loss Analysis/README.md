# Telco Customer Churn & Revenue Loss Analysis

Three dashboards that show which telecom customers leave, how much revenue goes with them, and what could help keep them.

**Tools:** Tableau Public

![Churn rate dashboard](Telco%20Churn%20-%20Churn%20Rate%20Dashboard.png)

## Data

[Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) on Kaggle, with 7,043 customers. 1,869 of them left (26.5%), taking 139,131 in monthly charges.

## Key findings

| Customer group | Left |
| --- | --- |
| Month-to-month contract | 42.7% |
| One-year or two-year contract | 6.8% |
| Without tech support | 41.6% |
| With tech support | 15.2% |
| Without online security | 41.8% |
| With online security | 14.6% |

*The support and security rows count internet customers only.*

- **Contract type matters most for revenue.** Month-to-month customers account for 87% of the revenue lost.
- **The first months are the riskiest.** About 61% of customers in the newest group left.
- **Not every add-on makes a difference.** Tech support and online security go with much lower churn, but streaming TV and movies barely do.
- **Electronic check users** make up 57% of all customers who left.

These are links, not proof of cause. For example, customers who plan to stay may be more likely to buy add-ons.

## Recommendations

- Offer discounts for moving from monthly to yearly contracts.
- Focus on new customers, with a lower starting price and early support.
- Offer free trials of tech support and online security, and measure whether they reduce churn.

## Dashboards

Open the interactive versions on Tableau Public. Images are also in this folder.

- [Churn rate](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/TelcoChurn-ChurnRateDashboard/ChurnRateDashboard)
- [Churn by add-on services](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/TelcoChurn-ChurnbyAdd-OnServicesDashboard/ChurnbyAdd-OnServicesDashboard)
- [Revenue lost](https://public.tableau.com/app/profile/printitta.tangpongsirikul/viz/TelcoChurn-RevenueLostDashboard/RevenueLostDashboard)
