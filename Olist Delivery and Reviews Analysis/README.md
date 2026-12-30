# Olist Delivery and Reviews Analysis

How are late deliveries linked to customer reviews, and where should Olist fix them first?

**[View the live dashboard](https://app.powerbi.com/view?r=eyJrIjoiYWM4NTEwYjEtZDc1ZC00YzZmLThjZmUtM2I3ZTc4ZDU1ZjUyIiwidCI6IjliYzU4NWY5LWE4YjgtNDMxYy05MDEzLWVmYTdiMmI0MGNkZiIsImMiOjEwfQ%3D%3D)**

**Tools:** MySQL, Python (pandas, scikit-learn, statsmodels), Power BI

## Data

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle: 99,441 orders from September 2016 to October 2018. The CSV files are not in this repository.

```mermaid
erDiagram
    customers ||--|| orders : places
    orders ||--o{ order_items : contains
    orders ||--o{ order_payments : "paid by"
    orders ||--o{ order_reviews : receives
    products ||--o{ order_items : "sold as"
    sellers ||--o{ order_items : sells
    category_translation |o--o{ products : translates
```

`customer_id` is new for every order; `customer_unique_id` identifies the person. `geolocation` is a separate zip code lookup.

## Results

Based on 96,470 delivered orders. Late means delivered after the estimated date.

| Delivery | Reviewed orders | Average review | 1–2 star reviews |
| --- | ---: | ---: | ---: |
| On time or early | 89,443 | 4.29 | 9.3% |
| 1–3 days late | 1,852 | 3.29 | 32.1% |
| 4–7 days late | 1,748 | 2.10 | 67.7% |
| 8+ days late | 2,781 | 1.70 | 79.3% |

- **6.8% of delivered orders were late**, representing 7.5% of item value.
- **São Paulo to Rio de Janeiro stands out:** 14.3% of its 8,048 orders were late, compared with 4.7% within São Paulo.
- **Most late orders were not late leaving the seller.** In 72% of late single-seller orders, the seller met the handover deadline. This points to the carrier or to delivery estimates that were too short.
- **Where to start:** São Paulo to Rio de Janeiro, with 1,147 late orders worth R$152,858. By rate, Alagoas is the worst customer state (21.4% late), followed by Maranhão (17.4%).
- **Not only delivery:** office furniture gets 18.5% low reviews (1–2 stars) even when it arrives on time, about twice the 9.3% average.

These are associations. They do not prove that lateness alone caused the lower reviews.

## Data choices

- Items and reviews are reduced to one row per order before joining, which prevents double counting.
- 547 orders have more than one review; the most recently answered one is used.
- Eight delivered orders with no delivery date are excluded.
- Seller and route results use single-seller orders, because the data has only one handover date per order.
- Minimum group sizes stop small groups topping a ranking by chance. States and routes need 300+ orders and categories 400+, which gives a margin of about ±3 points at the overall rate (95% confidence). This is a baseline: groups with higher rates have wider margins, such as about ±4 points for Alagoas.
- Sellers need only 50+ orders, because they are ranked by number of late orders. This covers 75% of single-seller orders. Lowering it to 20 does not change the top 10, while raising it to 100 drops a seller with 72 orders and 30.6% late. At 50 orders the baseline margin is about ±7 points, so seller late rates are less precise.
- Products with no category recorded are left out of the category ranking.
- Money values are in R$ (Brazilian real). Late order value is the value of affected orders, not money lost.

## Power BI report

[Open the live dashboard](https://app.powerbi.com/view?r=eyJrIjoiYWM4NTEwYjEtZDc1ZC00YzZmLThjZmUtM2I3ZTc4ZDU1ZjUyIiwidCI6IjliYzU4NWY5LWE4YjgtNDMxYy05MDEzLWVmYTdiMmI0MGNkZiIsImMiOjEwfQ%3D%3D) in a browser, with no Power BI installation needed.

| Page | What it answers |
| --- | --- |
| 00 Executive overview | How big is the problem, how are delays linked to reviews, when did they peak, and which states and routes stand out? |
| 01 Where to investigate | Which routes and sellers need follow-up, and did sellers hand over on time? |
| 02 Delivery diagnostics | Where does delivery time go, how do promised and actual days compare, and which categories get low reviews even when on time? |
| 03 Data & definitions | What is counted, and what are the limits? |

Year, month and customer state filters apply across pages. The report uses its own minimum group sizes, so its rankings can differ from the results above: states 1,000+ orders, months 500+, routes 200+, sellers 50+ and categories 500+ reviewed on-time orders. For example, Alagoas is below the report's state minimum.

To open it (Power BI Desktop, Windows):

1. Complete [Run it](#run-it) through step 4, so `data/` holds the source CSVs and `order_summary.csv`.
2. From this folder, create the report's two data files, `orders.csv` and `order_categories.csv`:

   ```sh
   python3 powerbi/build_data.py
   ```

3. Open `powerbi/Olist_Delivery.pbip`.
4. Select **Transform data → Edit parameters**, set `DataFolder` to the full path of `data`, ending with `\`, then **Refresh**.

## Notebooks

| Notebook | Question | Answer |
| --- | --- | --- |
| [Late delivery](notebooks/01_late_delivery.ipynb) | Can we predict at purchase time that an order will arrive late? | Only weakly. The riskiest 10% of orders hold 23% of late ones, about twice as many as route averages find, but the model was close to random in August 2018. |
| [Review text](notebooks/02_review_text.ipynb) | What are unhappy customers complaining about? | Late orders: delivery (68%). On-time orders: also poor quality (21%), incomplete orders (18%) and wrong items (12%). |
| [Sales forecast](notebooks/03_sales_forecast.ipynb) | How many orders should Olist expect in the next four weeks? | About 1,900 a week. A four-week average beat the more complex models. |

## Run it

1. Download the dataset and put the nine CSV files in `data/`.
2. Install and start MySQL 8.4 (macOS with Homebrew):

   ```sh
   brew install mysql@8.4
   brew services start mysql@8.4
   export PATH="$(brew --prefix)/opt/mysql@8.4/bin:$PATH"
   ```

3. From this folder, run the files in order. Add `-p` if your root user has a password.

   ```sh
   mysql -u root < sql/01_create_tables.sql
   mysql -u root --local-infile=1 < sql/02_load_data.sql
   mysql -u root -t < sql/03_check_data.sql
   mysql -u root -t < sql/04_order_summary.sql
   mysql -u root -t < sql/05_analysis.sql
   ```

4. Export the summary table for Power BI and the notebooks:

   ```sh
   mysql -u root --batch olist -e "SELECT * FROM order_summary" | sed $'s/NULL//g; s/\t/,/g' > data/order_summary.csv
   ```

5. Open the notebooks in Jupyter or VS Code. They need pandas, matplotlib, scikit-learn and statsmodels.

`01_create_tables.sql` deletes any existing `olist` database before creating it again.
