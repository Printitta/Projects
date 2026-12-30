# Projects

A collection of my work in data analysis, machine learning, and web development. Each folder has its own README with the goal, method, and results.

## Featured: Little Chapters

A web app for planning and writing stories in English and Thai. It has a chapter editor with autosave, a drag-and-drop story board, character profiles, a deadline calendar, and a 3D bookshelf. Visitors can try it without an account.

**Built with:** Python, Flask, PostgreSQL (Neon), Clerk, JavaScript, CSS

[Try it live](https://little-chapters.onrender.com) · [Code](https://github.com/Printitta/little-chapters)

*The free server sleeps when idle, so the first visit can take about a minute.*

## Data analysis and machine learning

| Project | What it does | Tools |
| --- | --- | --- |
| [Olist Delivery and Reviews Analysis](Olist%20Delivery%20and%20Reviews%20Analysis/) ([live report](https://app.powerbi.com/view?r=eyJrIjoiYWM4NTEwYjEtZDc1ZC00YzZmLThjZmUtM2I3ZTc4ZDU1ZjUyIiwidCI6IjliYzU4NWY5LWE4YjgtNDMxYy05MDEzLWVmYTdiMmI0MGNkZiIsImMiOjEwfQ%3D%3D)) | Shows how late deliveries are linked to reviews, and which routes and sellers to check first, for 96,470 delivered orders | MySQL, Python, Power BI |
| [Hotel Booking Insights](Hotel%20Booking%20Insights/) ([live report](https://app.powerbi.com/view?r=eyJrIjoiNjNkMGM2ZDEtYWFmZC00NTljLTgzYmMtYTVhNTllZTZlODY5IiwidCI6IjliYzU4NWY5LWE4YjgtNDMxYy05MDEzLWVmYTdiMmI0MGNkZiIsImMiOjEwfQ%3D%3D)) | Shows booking channels, rooms, cancellations and period comparisons for 119,390 bookings | Power BI, DAX |
| [Credit Card Approval Prediction](Credit%20Card%20Approval%20Prediction/) | Predicts which customers will pay 60+ days late, comparing application details with payment history | Python, pandas, scikit-learn |
| [Lifestyle and Health Risk Prediction](Lifestyle%20and%20Health%20Risk%20Prediction/) | Predicts health risk from daily habits, using synthetic data | Python, scikit-learn |
| [E-Commerce Data Analysis](E-Commerce%20Data%20Analysis/) | Six dashboards on sales, customers, products, stores, payments, and time | Tableau |
| [Telco Customer Churn & Revenue Loss](Telco%20Customer%20Churn%20%26%20Revenue%20Loss%20Analysis/) | Shows which customers leave and what that costs | Tableau |
| [World Life Expectancy](World%20Life%20Expectancy%20%E2%80%93%20Data%20Cleaning%20Project/) | Removes duplicates and fills missing values | MySQL |

See all my interactive dashboards on [Tableau Public](https://public.tableau.com/app/profile/printitta.tangpongsirikul/vizzes).

## AI chatbot

| Project | What it does | Tools |
| --- | --- | --- |
| [Skincare Product Recommendation Chatbot](Skincare%20Product%20Recommendation%20Chatbot/) | Recommends products from a live product sheet | Voiceflow, Make.com, Google Sheets, GPT |

## University projects

| Project | What it does | Tools |
| --- | --- | --- |
| [Blush Booth](https://github.com/MindPang/Blush-Booth) ([demo](https://blush-booth.netlify.app)) | Real-time virtual makeup try-on with a webcam or photo | Python, PyTorch, OpenCV, YOLOv8n, U-Net |
| [Order Processing](university%20projects/Java/Order%20Processing/) | Orders, loyalty discounts, and installment payments | Java |
| [Travel Management](university%20projects/Java/Travel%20Management/) | Multithreaded simulation of agencies, tours, and destinations | Java threads |
| [Bartender Simulator Game](university%20projects/Java/Bartender%20Simulator%20Game/) | Drink-mixing game with themes, sound, and scoring | Java Swing |

The Java projects are group coursework. Credits are kept in each folder.

## Download

Little Chapters and Blush Booth are linked from their own repositories. To download everything:

```sh
git clone --recurse-submodules https://github.com/Printitta/Projects.git
```
