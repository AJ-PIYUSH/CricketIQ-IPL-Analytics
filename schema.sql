CREATE TABLE "teams" (
    "team_id" INTEGER PRIMARY KEY,
    "team_name" TEXT NOT NULL UNIQUE
);
CREATE TABLE "venues" (
    "venue_id" INTEGER PRIMARY KEY,
    "venue_name" TEXT NOT NULL UNIQUE,
    "city" TEXT
);
CREATE TABLE "players" (
    "player_id" INTEGER PRIMARY KEY,
    "player_name" TEXT NOT NULL UNIQUE,
    "full_name" TEXT,
    "dob" TEXT,
    "batting_style" TEXT,
    "bowling_style" TEXT,
    "role" TEXT
);
CREATE TABLE "matches" (
    "match_id" INTEGER PRIMARY KEY,
    "match_date" TEXT NOT NULL,
    "team1" TEXT NOT NULL,
    "team2" TEXT NOT NULL,
    "toss_winner" TEXT,
    "toss_decision" TEXT,
    "result" TEXT,
    "winner" TEXT,
    "player_of_match" TEXT,
    "venue" TEXT,
    "city" TEXT
);
CREATE TABLE "deliveries" (
    "delivery_id" INTEGER PRIMARY KEY,

    "match_id" INTEGER NOT NULL,

    "innings" INTEGER,

    "over_number" INTEGER,

    "ball_number" INTEGER,

    "batter" TEXT,

    "bowler" TEXT,

    "non_striker" TEXT,

    "batting_team" TEXT,

    "extra_type" TEXT,

    "batsman_runs" INTEGER,

    "extras_runs" INTEGER,

    "total_runs" INTEGER,

    "is_wicket" INTEGER,

    "player_out" TEXT,

    "dismissal_kind" TEXT,

    "fielders_involved" TEXT,

    FOREIGN KEY ("match_id")
        REFERENCES "matches"("match_id")
);
CREATE INDEX idx_match
ON deliveries(match_id);

CREATE INDEX idx_batter
ON deliveries(batter);

CREATE INDEX idx_bowler
ON deliveries(bowler);

CREATE INDEX idx_match_date
ON matches(match_date);

CREATE INDEX idx_match_winner
ON matches(winner);
