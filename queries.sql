-- =====================================================
-- CRICKETIQ ANALYTICAL QUERIES
-- =====================================================

-- =====================================================
-- BATTING ANALYSIS
-- =====================================================

-- 1. Top 10 Run Scorers

SELECT
    batter,
    SUM(batsman_runs) AS runs
FROM deliveries
GROUP BY batter
ORDER BY runs DESC
LIMIT 10;


-- 2. Highest Strike Rate (Minimum 500 Balls)

SELECT
    batter,
    COUNT(*) AS balls,
    SUM(batsman_runs) AS runs,
    ROUND(SUM(batsman_runs) * 100.0 / COUNT(*), 2) AS strike_rate
FROM deliveries
GROUP BY batter
HAVING COUNT(*) >= 500
ORDER BY strike_rate DESC
LIMIT 10;


-- 3. Most Sixes

SELECT
    batter,
    COUNT(*) AS sixes
FROM deliveries
WHERE batsman_runs = 6
GROUP BY batter
ORDER BY sixes DESC
LIMIT 10;


-- 4. Most Fours

SELECT
    batter,
    COUNT(*) AS fours
FROM deliveries
WHERE batsman_runs = 4
GROUP BY batter
ORDER BY fours DESC
LIMIT 10;


-- 5. Best Boundary Percentage (Minimum 300 Balls)

SELECT
    batter,
    COUNT(*) AS balls,
    SUM(CASE WHEN batsman_runs IN (4,6) THEN 1 ELSE 0 END) AS boundaries,
    ROUND(
        SUM(CASE WHEN batsman_runs IN (4,6) THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS boundary_percentage
FROM deliveries
GROUP BY batter
HAVING COUNT(*) >= 300
ORDER BY boundary_percentage DESC
LIMIT 10;

-- =====================================================
-- BOWLING ANALYSIS
-- =====================================================

-- 6. Top 10 Wicket Takers

SELECT
    bowler,
    SUM(is_wicket) AS wickets
FROM deliveries
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;


-- 7. Best Economy Rate (Minimum 300 Balls)

SELECT
    bowler,
    COUNT(*) AS balls_bowled,
    SUM(total_runs) AS runs_conceded,
    ROUND(SUM(total_runs) * 6.0 / COUNT(*), 2) AS economy
FROM deliveries
GROUP BY bowler
HAVING COUNT(*) >= 300
ORDER BY economy ASC
LIMIT 10;


-- 8. Most Dot Balls

SELECT
    bowler,
    SUM(CASE WHEN total_runs = 0 THEN 1 ELSE 0 END) AS dot_balls
FROM deliveries
GROUP BY bowler
ORDER BY dot_balls DESC
LIMIT 10;


-- 9. Best Bowling Strike Rate (Minimum 20 Wickets)

SELECT
    bowler,
    SUM(is_wicket) AS wickets,
    COUNT(*) AS balls_bowled,
    ROUND(COUNT(*) * 1.0 / SUM(is_wicket), 2) AS strike_rate
FROM deliveries
GROUP BY bowler
HAVING SUM(is_wicket) >= 20
ORDER BY strike_rate ASC
LIMIT 10;


-- 10. Most Runs Conceded

SELECT
    bowler,
    SUM(total_runs) AS runs_conceded
FROM deliveries
GROUP BY bowler
ORDER BY runs_conceded DESC
LIMIT 10;

-- =====================================================
-- TEAM ANALYSIS
-- =====================================================

-- 11. Most Successful Teams

SELECT
    winner,
    COUNT(*) AS wins
FROM matches
GROUP BY winner
ORDER BY wins DESC;


-- 12. Toss Winner Also Won Match

SELECT
    ROUND(
        100.0 *
        SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS toss_win_percentage
FROM matches
WHERE winner IS NOT NULL;


-- 13. Teams Winning Most Tosses

SELECT
    toss_winner,
    COUNT(*) AS tosses_won
FROM matches
GROUP BY toss_winner
ORDER BY tosses_won DESC;


-- 14. Highest Successful Chases

SELECT
    match_id,
    winner,
    result
FROM matches
WHERE result LIKE '%wickets%'
ORDER BY CAST(SUBSTR(result,1,2) AS INTEGER) DESC
LIMIT 10;

-- =====================================================
-- VENUE ANALYSIS
-- =====================================================

-- 15. Venues Hosting Most Matches

SELECT
    venue,
    COUNT(*) AS matches
FROM matches
GROUP BY venue
ORDER BY matches DESC;


-- 16. Highest Scoring Venues

SELECT
    m.venue,
    ROUND(AVG(score.total_runs),2) AS average_first_innings_score
FROM
(
    SELECT
        match_id,
        innings,
        SUM(total_runs) AS total_runs
    FROM deliveries
    WHERE innings = 1
    GROUP BY match_id, innings
) score
JOIN matches m
ON score.match_id = m.match_id
GROUP BY m.venue
ORDER BY average_first_innings_score DESC;


-- =====================================================
-- MATCH & PLAYER ANALYSIS
-- =====================================================

-- 17. Most Player of the Match Awards

SELECT
    player_of_match,
    COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY awards DESC
LIMIT 10;


-- 18. Highest Team Totals

SELECT
    match_id,
    batting_team,
    innings,
    SUM(total_runs) AS score
FROM deliveries
GROUP BY match_id, batting_team, innings
ORDER BY score DESC
LIMIT 10;


-- 19. Lowest Team Totals (Completed Innings)

SELECT
    match_id,
    batting_team,
    innings,
    SUM(total_runs) AS score
FROM deliveries
GROUP BY match_id, batting_team, innings
HAVING score > 0
ORDER BY score ASC
LIMIT 10;


-- 20. Matches with the Most Sixes

SELECT
    match_id,
    COUNT(*) AS sixes
FROM deliveries
WHERE batsman_runs = 6
GROUP BY match_id
ORDER BY sixes DESC
LIMIT 10;