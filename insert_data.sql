DROP TABLE IF EXISTS "raw_teams";
DROP TABLE IF EXISTS "raw_players";
DROP TABLE IF EXISTS "raw_matches";
DROP TABLE IF EXISTS "raw_deliveries";

CREATE TABLE "raw_teams" (
    "team_name" TEXT,
    "url" TEXT,
    "espn_id" INTEGER
);

CREATE TABLE "raw_players" (
    "ID" INTEGER,
    "Name" TEXT,
    "longName" TEXT,
    "battingName" TEXT,
    "fieldingName" TEXT,
    "imgUrl" TEXT,
    "dob" TEXT,
    "battingStyles" TEXT,
    "longBattingStyles" TEXT,
    "bowlingStyles" TEXT,
    "longBowlingStyles" TEXT,
    "playingRoles" TEXT,
    "espn_url" TEXT
);

CREATE TABLE "raw_matches" (
    "match_number" INTEGER,
    "team1" TEXT,
    "team2" TEXT,
    "match_date" TEXT,
    "toss_winner" TEXT,
    "toss_decision" TEXT,
    "result" TEXT,
    "eliminator" TEXT,
    "winner" TEXT,
    "player_of_match" TEXT,
    "venue" TEXT,
    "city" TEXT,
    "team1_players" TEXT,
    "team2_players" TEXT
);

CREATE TABLE "raw_deliveries" (
    "ID" INTEGER,
    "Innings" INTEGER,
    "Overs" INTEGER,
    "BallNumber" INTEGER,
    "Batter" TEXT,
    "Bowler" TEXT,
    "NonStriker" TEXT,
    "ExtraType" TEXT,
    "BatsmanRun" INTEGER,
    "ExtrasRun" INTEGER,
    "TotalRun" INTEGER,
    "IsWicketDelivery" INTEGER,
    "PlayerOut" TEXT,
    "Kind" TEXT,
    "FieldersInvolved" TEXT,
    "BattingTeam" TEXT
);
-- =====================================
-- POPULATE TEAMS
-- =====================================

INSERT INTO "teams" ("team_name")
SELECT DISTINCT
    "team_name"
FROM "raw_teams";
-- =====================================
-- POPULATE VENUES
-- ===================================
-- =====================================
-- POPULATE PLAYERS
-- =====================================

INSERT INTO "players"
(
    "player_name",
    "full_name",
    "dob",
    "batting_style",
    "bowling_style",
    "role"
)
SELECT
    "Name",
    "longName",
    "dob",
    "longBattingStyles",
    "longBowlingStyles",
    "playingRoles"
FROM "raw_players";
INSERT INTO "venues"
(
    "venue_name",
    "city"
)
SELECT
    "venue",
    MIN("city")
FROM "raw_matches"
WHERE "venue" IS NOT NULL
GROUP BY "venue";
-- =====================================
-- POPULATE MATCHES
-- =====================================

INSERT INTO "matches"
(
    "match_id",
    "match_date",
    "team1",
    "team2",
    "toss_winner",
    "toss_decision",
    "result",
    "winner",
    "player_of_match",
    "venue",
    "city"
)
SELECT
    "match_number",
    "match_date",
    "team1",
    "team2",
    "toss_winner",
    "toss_decision",
    "result",
    "winner",
    "player_of_match",
    "venue",
    "city"
FROM "raw_matches";
-- =====================================
-- POPULATE DELIVERIES
-- =====================================

INSERT INTO "deliveries"
(
    "match_id",
    "innings",
    "over_number",
    "ball_number",
    "batter",
    "bowler",
    "non_striker",
    "batting_team",
    "extra_type",
    "batsman_runs",
    "extras_runs",
    "total_runs",
    "is_wicket",
    "player_out",
    "dismissal_kind",
    "fielders_involved"
)
SELECT
    "ID",
    "Innings",
    "Overs",
    "BallNumber",
    "Batter",
    "Bowler",
    "NonStriker",
    "BattingTeam",
    "ExtraType",
    "BatsmanRun",
    "ExtrasRun",
    "TotalRun",
    "IsWicketDelivery",
    "PlayerOut",
    "Kind",
    "FieldersInvolved"
FROM "raw_deliveries";