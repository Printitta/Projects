# World Life Expectancy – Data Cleaning Project

Uses SQL to clean a table of life expectancy and health data for 193 countries from 2007 to 2022, so it is ready for analysis.

**Tools:** MySQL (window functions, self joins, subqueries)

## What was cleaned

| Problem | Found | Solution |
| --- | --- | --- |
| Duplicate country and year | 3 rows | Numbered the copies with `ROW_NUMBER()` and deleted the extras |
| Missing development status | 8 rows | Copied the status from the same country's other years |
| Missing life expectancy | 2 rows | Used the average of the year before and the year after |

The table went from 2,941 to 2,938 rows. The clean file has no duplicates, and no gaps in status or life expectancy.

**Example:** Afghanistan had no life expectancy for 2018. The query filled in 59.2, the average of 2017 and 2019.

## Files

| File | Contents |
| --- | --- |
| `WorldLifeExpectancy_original table.csv` | Data before cleaning |
| `World Life Expectancy.sql` | Checks and cleaning queries |
| `WorldLifeExpectancy_Clean.csv` | Data after cleaning |

## Run it

1. Import the original CSV into MySQL as `world_life_expectancy`. Remove spaces from the column names, for example `Lifeexpectancy`.
2. Run the queries in order. Each `SELECT` shows the problem before the change is made.
3. Skip the `UPDATE` marked `-- error`, because MySQL does not allow that form. Instead, run the join `UPDATE` below it twice: once as written, and once with `'Developed'` changed to `'Developing'`.
