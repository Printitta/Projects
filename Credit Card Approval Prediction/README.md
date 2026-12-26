# Credit Card Delinquency Prediction

A retrospective comparison of application details and payment history for predicting recorded 60+ day delinquency. This project does not predict actual credit approval decisions.

**Tools:** Python, pandas, seaborn, scikit-learn

## Data and outcome

Source: [Credit Card Approval Prediction](https://www.kaggle.com/datasets/rikdifos/credit-card-approval-prediction) on Kaggle. The files contain 438,557 application rows and 1,048,575 monthly records. There are 36,457 matched accounts and about 9,500 likely distinct people before cohort selection.

Both models use the same 17,439 eligible accounts, including 268 future delinquency cases:

- Month 0 is the first observed month, not necessarily account opening.
- Require a complete monthly record for months 0–18.
- Exclude accounts already 60+ days late during observation months 0–5.
- Predict any 60+ day delinquency in outcome months 6–18 (13 months, inclusive).

## Method

The application-based model uses application fields, excluding gender. The payment-history model uses six summaries from months 0–5. Both use identical random-forest settings (300 trees, minimum leaf size 10), the same target, and the same grouped train/test split. Accounts with the same birth date, gender, and job start date are treated as one person and stay together in every split. Categorical encoding is fitted within each training fold.

Approximately 20% is reserved for final evaluation. Each model's threshold minimizes assumed cost over all distinct training out-of-fold prediction values, plus the option to flag nobody. Average precision (AP) is reported explicitly; it is not trapezoidal PR-AUC.

## Results

Average over 20 splits (5-fold cross-validation repeated with 4 random seeds). The ± value is the spread between splits.

| Measure | Application-based | Payment history | Random |
| --- | --- | --- | --- |
| Average precision (AP) | 0.031 ± 0.011 | 0.084 ± 0.026 | 0.015 |
| ROC-AUC | 0.560 ± 0.045 | 0.746 ± 0.036 | 0.500 |
| Future cases in the riskiest 10% | 16% ± 6% | 42% ± 8% | 10% |

**Payment history predicts future delinquency much better than application details.** Reviewing the riskiest 10% of customers finds about 42% of those who later become 60+ days late. Application details alone are only slightly better than random.

![Customers who were 30–59 days late in their first 6 months later became 60+ days late far more often (9.6 out of 100) than those who were never late (0.6 out of 100)](images/early-lateness.png)

Early lateness is the clearest warning sign: customers who were 30–59 days late in their first 6 months were about 16 times more likely to become 60+ days late than customers who were never late.

One held-out test set (3,487 customers, 53 future cases) shows how the chosen thresholds work:

| Measure | Application-based | Payment history |
| --- | --- | --- |
| Future cases caught | 0 of 53 | 18 of 53 |
| False alerts | 0 of 3,434 | 118 of 3,434 |
| Assumed cost change vs flagging nobody | 0.0% | -11.7% |

![Accuracy and ROC-AUC of both models on the held-out test set, compared with using no model](images/model-scores.png)

Accuracy is misleading here: flagging nobody is 98.5% accurate but finds no future cases. ROC-AUC shows the real difference. The chart uses the single test set, so its values differ slightly from the 20-split averages above.

For the application model, the cheapest choice on the training data is to flag nobody. These results compare alternative feature sets; they do not measure the benefit of adding history to application details.

Cost calculations assume 3,000 per missed future delinquency and 300 per false alert. These are illustrative assumptions, not measured operational savings.

## Limitations

- Application snapshot timing is unknown. Application-based results are retrospective associations until feature availability at prediction time is verified.
- Complete future follow-up is required, so the cohort excludes shorter-lived or incompletely observed accounts and does not represent all new applicants.
- Profile grouping cannot prove identity. It may miss some repeated people or group a few strangers.
- The single test set has only 53 positive cases. Scores and assumed savings may vary substantially on new data; fold standard deviations are not confidence intervals.
- This is a profile-separated split, not a later-calendar-period test. Future validation should use later cohorts and uncertainty estimates that resample whole profiles.
- Removing gender does not establish fairness or justify automated lending decisions.

## Run it

1. Place `application_record.csv` and `credit_record.csv` in `Data/` beside the notebook.
2. Install dependencies: `pip install jupyter pandas numpy matplotlib seaborn scikit-learn`.
3. Open `credit-card-delinquency.ipynb` with the notebook directory as the working directory and run all cells.

The notebook includes assertions for complete observation/outcome windows, unique monthly records, matching test targets, and disjoint training/validation profiles.
