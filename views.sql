CREATE VIEW team_wins AS
SELECT
    winner AS team,
    COUNT(*) AS wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner;

CREATE VIEW venue_stats AS
SELECT
    venue,
    COUNT(*) AS matches_hosted
FROM matches
GROUP BY venue;

CREATE VIEW player_awards AS
SELECT
    player_of_match,
    COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match;

DROP VIEW IF EXISTS batting_stats;

CREATE VIEW batting_stats AS
SELECT
    batter,
    COUNT(*) AS balls_faced,
    SUM(batsman_runs) AS runs,
    SUM(CASE WHEN batsman_runs = 4 THEN 1 ELSE 0 END) AS fours,
    SUM(CASE WHEN batsman_runs = 6 THEN 1 ELSE 0 END) AS sixes,
    ROUND(SUM(batsman_runs) * 100.0 / COUNT(*), 2) AS strike_rate,
    ROUND(
        (SUM(CASE WHEN batsman_runs = 4 THEN 1 ELSE 0 END) * 100.0) /
        NULLIF(COUNT(*),0),
        2
    ) AS boundary_percentage
FROM deliveries
GROUP BY batter;

DROP VIEW IF EXISTS bowling_stats;

CREATE VIEW bowling_stats AS
SELECT
    bowler,
    COUNT(*) AS balls_bowled,
    SUM(is_wicket) AS wickets,
    SUM(total_runs) AS runs_conceded,

    SUM(
        CASE
            WHEN total_runs = 0 THEN 1
            ELSE 0
        END
    ) AS dot_balls,

    ROUND(
        SUM(total_runs) * 6.0 / COUNT(*),
        2
    ) AS economy,

    ROUND(
        COUNT(*) * 1.0 /
        NULLIF(SUM(is_wicket),0),
        2
    ) AS bowling_strike_rate
FROM deliveries
GROUP BY bowler;

