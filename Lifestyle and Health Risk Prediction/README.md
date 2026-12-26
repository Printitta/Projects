# Lifestyle and Health Risk Prediction

Explores how daily habits relate to health risk, then predicts whether a person's risk is high or low.

**Tools:** Python, pandas, seaborn, scikit-learn

## Data

[Lifestyle and Health Risk Prediction](https://www.kaggle.com/datasets/miadul/lifestyle-and-health-risk-prediction) on Kaggle, included in this folder. It has 5,000 rows and 12 columns, such as age, BMI, sleep, exercise, sugar intake, smoking, and alcohol. There are no missing values or duplicates.

**The data is synthetic.** The results show the method, not medical facts.

## Findings

| | High risk | Low risk |
| --- | --- | --- |
| Average age | 53.3 | 38.5 |
| Average BMI | 28.8 | 22.3 |
| Average sleep (hours) | 6.9 | 7.3 |

Age (0.38) and BMI (0.36) have the strongest links with high risk, followed by weight (0.33) and smoking (0.25). Being married has almost no link.

## Model

A random forest, trained on 80% of the data and tested on the other 1,000 rows.

| Measure | Result |
| --- | --- |
| Accuracy | 98.7% |
| High risk: precision / recall | 0.99 / 0.99 |
| Low risk: precision / recall | 0.98 / 0.98 |

Always guessing "high risk" would score 70.8%. A score this high is likely because synthetic data follows clear rules, so real health data would be harder to predict.

## Run it

1. Install the libraries: `pip install jupyter pandas matplotlib seaborn scikit-learn`
2. Run `Life_cleaning_visualization.ipynb` to explore the data.
3. In `Life_Prediction.ipynb`, change the path in `pd.read_csv(...)` to the CSV file in this folder, then run it.
