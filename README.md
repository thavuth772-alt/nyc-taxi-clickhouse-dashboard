# MobilityOps — Mobility Analytics Intelligence Console

An interactive portfolio dashboard for mobility operations analytics, designed to demonstrate analytical product thinking, KPI design, data-quality monitoring, and ClickHouse SQL skills.

## Live demo
Once GitHub Pages deployment completes, the site is available at:
https://thavuth772-alt.github.io/nyc-taxi-clickhouse-dashboard/

## What it demonstrates
- Executive KPIs: trip volume, gross fare revenue, average distance, average fare
- Time-series demand analysis with selectable reporting windows
- Zone-level revenue comparison and payment mix
- Rule-based operational monitoring and executive insights
- Interactive filters by time window and borough
- Responsive dashboard layout

## Technology
- HTML5, CSS3, JavaScript
- Chart.js for interactive data visualization
- ClickHouse SQL examples in `sql/`
- GitHub Actions + GitHub Pages for continuous deployment

## Data and scope
**Important:** The current live dashboard uses clearly labelled illustrative sample metrics. It is a frontend portfolio demonstration, not a live feed and not yet connected to a production ClickHouse cluster or NYC TLC API. The SQL directory contains example analytical queries intended for use against a prepared NYC taxi trips table.

## Run locally
Open `index.html` in a browser. Chart.js is loaded from jsDelivr, so an internet connection is required for charts.

## Suggested next engineering steps
1. Load the NYC TLC trip records into ClickHouse.
2. Create a MergeTree table and partition by pickup date.
3. Replace the sample JavaScript arrays with an API backed by ClickHouse.
4. Add authentication, query caching, and scheduled data-quality checks.

<!-- deployment trigger -->
