# Credit Card Approval Prediction

Predicts whether a credit card applicant is likely to be a good or bad client, using application details and payment history.

**Tools:** Python, pandas, seaborn, scikit-learn, imbalanced-learn, XGBoost

## Data

[Credit Card Approval Prediction](https://www.kaggle.com/datasets/rikdifos/credit-card-approval-prediction) on Kaggle. It has 438,557 applications and 1,048,575 monthly credit records. 36,457 applicants appear in both files and are used for the model.

## Method

1. **Clean:** fill missing occupations, convert day counts to age and years employed, and join the two files.
2. **Explore:** compare income, work, family, and property with payment status.
3. **Label:** a client is "bad" when most of their monthly records are 30 or more days overdue.
4. **Model:** balance the training data with SMOTE and Tomek links, then train XGBoost. The test data stays unbalanced, as in real life.

## Results

Tested on 7,292 applicants, of whom only 33 were bad clients.

| Measure | Result |
| --- | --- |
| Accuracy | 99.4% |
| ROC-AUC | 0.62 |
| ROC-AUC, 5-fold cross-validation | 0.62 |
| Bad clients found | 3 of 33 |
| Good clients wrongly rejected | 12 of 7,259 |

**Accuracy is misleading here.** Because over 99% of clients are good, approving everyone would score even higher. ROC-AUC and the number of bad clients found show that the model is still weak at its main job.

With an assumed loss of $3,000 per bad client and $300 per rejected good client, the model costs 5.5% less than approving everyone.

## What I would improve

- Use a stricter label, such as any payment 30 or more days late, to give the model more bad examples.
- Adjust the decision threshold to catch more bad clients.
- Compare models by recall and precision for bad clients, not accuracy.

## Run it

1. Download the two CSV files from Kaggle into this folder. They are too large for GitHub.
2. Install the libraries: `pip install jupyter pandas matplotlib seaborn scikit-learn imbalanced-learn xgboost`
3. Run `credit-card-clean.ipynb`, then `credit-card-visualization.ipynb`, then `credit-card-modeling.ipynb`.
