# Hotel Booking Insights

A Power BI report on 119,390 hotel bookings (arrivals from July 2015 to August 2017). It shows where bookings come from, how often they are canceled or end in a no-show, which rooms guests get, and how two periods compare.

**[View the interactive report](https://app.powerbi.com/view?r=eyJrIjoiNjNkMGM2ZDEtYWFmZC00NTljLTgzYmMtYTVhNTllZTZlODY5IiwidCI6IjliYzU4NWY5LWE4YjgtNDMxYy05MDEzLWVmYTdiMmI0MGNkZiIsImMiOjEwfQ%3D%3D)** (opens in your browser, no sign-in needed)

![Booking overview](images/overview.png)

![Compare periods](images/compare-periods.png)

![Channels](images/channels.png)

![Rooms](images/rooms.png)

![Cancellations](images/cancellations.png)

## Key findings

Figures cover the full dataset.

| Finding | Value |
|---|---|
| Bookings canceled | 36.0% (43,017) |
| Bookings ending in a no-show | 1.0% (1,207) |
| Cancellation rate, City Hotel vs Resort Hotel | 40.6% vs 27.0% |
| Cancellation rate, booked 181+ days ahead vs 0–7 days ahead | 56.7% vs 7.9% |
| Share of bookings from online travel agents | 47.3% |
| Bookings where the assigned room type matched the reserved one | 87.5% |

## Report pages

| Page | What it answers |
|---|---|
| Booking overview | How many bookings are there, and how did they end? |
| Compare periods | How does one arrival period compare with another? |
| Channels | Which channels and market segments bring bookings? |
| Rooms | How do reserved and assigned room types differ? |
| Cancellations | Where are cancellations and no-shows highest? |
| Booking details | Which individual bookings are behind a number? |

## What is in the model

- DAX measures for booking outcomes, rates, room matching and period comparison ([measure reference](docs/Measures.dax))
- Two independent date tables for comparing any two arrival periods
- Drill-downs from channel to market segment, and from hotel to reserved and assigned room
- Separate definitions for canceled, no-show and completed stays ([outcome definitions](docs/OUTCOME_DEFINITIONS.md))

## Open the report

1. Download the Projects repository (**Code → Download ZIP**) and unzip it.
2. In the `Hotel Booking Insights` folder, open `Hotel_Bookings.pbip` in a recent version of Power BI Desktop (Windows).
3. Select **Refresh** to load the data and calculated tables.

The booking data is stored inside the semantic model, and a readable copy is in `data/bookings.csv`.

## Repository layout

```text
Hotel_Bookings.pbip       Open this file
Hotel.Report/             Report pages, visuals and theme
Hotel.SemanticModel/      Data model and DAX measures
data/                     Booking data and expected totals
docs/                     User guide, data dictionary, definitions and source
```

- [User guide](docs/USER_GUIDE.md)
- [Data dictionary](docs/DATA_DICTIONARY.md)

## Limits

The dataset has no payments, refunds or no-show fees, so the report does not show revenue or profit. Booked ADR (average daily rate) is not realized revenue.

## Data source and license

[Hotel Booking Demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand), a Kaggle copy published by Jesse Mostipak, of data by Nuno Antonio, Ana de Almeida and Luis Nunes: [Hotel booking demand datasets](https://doi.org/10.1016/j.dib.2018.11.126), *Data in Brief* 22 (2019). Licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). This project adds derived fields and omits the agent and company columns ([details](docs/SOURCE_AND_LICENSE.json)).
