# 🏏 CricketIQ – IPL Analytics Engine (2008–2026)

## Overview

CricketIQ is a SQL-based cricket analytics project built using SQLite. The project stores and analyzes ball-by-ball IPL data across multiple seasons, allowing users to explore batting, bowling, team, venue, and match statistics through SQL queries and views.

The database currently contains IPL data from **2008 to 2026**, making it suitable for historical analysis as well as recent season insights.

The main objective of this project was to design a normalized relational database and use SQL to answer real cricket analytics questions efficiently.

---

## Features

- Stores ball-by-ball IPL data across multiple seasons.
- Tracks matches, teams, players, venues, and every delivery.
- Provides reusable analytical SQL views.
- Includes data cleaning scripts to standardize team names.
- Supports cricket analytics such as:
  - Top run scorers
  - Leading wicket takers
  - Strike rate analysis
  - Economy rate analysis
  - Venue statistics
  - Team performance
  - Player of the Match analysis

---

## Database Statistics

Current database contains:

| Data | Count |
|-------|------:|
| Seasons | 19 (2008–2026) |
| Matches | 1,235 |
| Deliveries | 293,764 |
| Players | 261 |
| Teams | 19 |
| Venues | 60 |
| Unique Batters | 733 |
| Total Runs | 398,537 |

---

## Technologies Used

- SQLite
- SQL
- Visual Studio Code
- CSV datasets
- Git
- GitHub



---

## Project Structure

```
CricketIQ/
│
├── CricketIQ.db
├── schema.sql
├── insert_data.sql
├── cleanup.sql
├── views.sql
├── queries.sql
├── README.md
└── DESIGN.md
```

---

## Database Schema

The database consists of five primary tables:

- teams
- venues
- players
- matches
- deliveries

Additionally, raw staging tables were used during the data import process before transforming the data into the final relational schema.

---

## Analytical Views

The project includes reusable SQL views for common cricket statistics.

Examples include:

- batting_stats
- bowling_stats
- team_wins
- venue_stats
- player_awards

These views simplify analytical queries and improve readability.

---

## Example Queries

Some of the analyses supported by CricketIQ include:

- Top 10 run scorers
- Top wicket takers
- Highest strike rates
- Best economy rates
- Most sixes
- Most fours
- Highest scoring innings
- Venue-wise match distribution
- Team win statistics
- Player of the Match leaders

---

## Data Cleaning

Historical IPL data contains franchise name changes across seasons.

A separate `cleanup.sql` script standardizes names such as:

- Kings XI Punjab → Punjab Kings
- Delhi Daredevils → Delhi Capitals
- Royal Challengers Bangalore → Royal Challengers Bengaluru
- Rising Pune Supergiant → Rising Pune Supergiants

This ensures that analytical queries produce consistent results.

---

## Future Improvements

Some possible extensions include:

- Player career statistics
- Partnership analysis
- Head-to-head records
- Win probability models
- Powerplay and death-over analytics
- Interactive dashboard using Power BI or Tableau

---

## Author

Piyush Yadav

This project was developed to strengthen my SQL and database design skills through real-world sports analytics system


## Sample Outputs

### Top Run Scorers

![Top Run Scorers](screenshots/top_run_scorers.png)

---

### Top Wicket Takers

![Top Wicket Takers](screenshots/Top_wicket_takers.png)

---

### Team Wins

![Team Wins](screenshots/Team_wins.png)

---

### Highest Team Totals

![Highest Team Totals](screenshots/Highest_team_scores.png)
