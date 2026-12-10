# Hobby Participation Survey: India vs US

A SQL and Python project that compares how popular different hobbies are in India and the US, grouped into four categories.

## What I built

- A MySQL database (`hobby_survey`) with two tables: `categories` and `survey_results`
- 30 SQL queries covering SELECT, WHERE, ORDER BY, JOIN, GROUP BY, HAVING, DISTINCT, LIMIT, COUNT, SUM, AVG, MIN, MAX, UPDATE and DELETE
- A Jupyter notebook that loads the data into pandas and plots an India vs US comparison chart by category

## Data sources

The numbers come from published public reports, not from a survey I ran myself:

- US figures: published US hobby participation statistics (different bases such as adults, age 6+, lifetime and daily)
- India figures: a consumer survey of 2,068 respondents

**Limitation:** the US and India figures use different bases and hobby definitions, so the chart is meant to show trends by category, not exact like-for-like comparisons. Paper Quilling has no reliable estimate and is stored as NULL.

## Files

- `hobby_survey_dump.sql`: database tables and data (import this to recreate the database)
- `hobby_survey_queries.sql`: all 30 queries with comments
- `analysis.ipynb`: Python notebook with the chart
- `pandas_exercises.ipynb`: 20 Pandas exercises on filtering, grouping and merging (with SQL equivalents).

## How to run

1. Import `hobby_survey_dump.sql` into MySQL
2. Install packages: `pip install pandas matplotlib pymysql`
3. Open `analysis.ipynb` and run the cells. It will ask for your MySQL password.

## What I learned

- Designing a small relational database with a foreign key
- Using JOIN and GROUP BY to compare groups
- Handling NULL values correctly in aggregates
- Connecting Python to MySQL and plotting query results
- Keeping passwords out of code before publishing
