DROP DATABASE IF EXISTS soccer_league;

CREATE DATABASE soccer_league;

\c soccer_league

CREATE TABLE teams
(
    id SERIAL PRIMARY KEY,
    team_name TEXT NOT NULL,
    team_ranking INTEGER NOT NULL
);

CREATE TABLE players
(
    id SERIAL PRIMARY KEY,
    player TEXT NOT NULL,
    team_id INTEGER NOT NULL REFERENCES teams(id)
);

CREATE TABLE referees
(
    id SERIAL PRIMARY KEY,
    ref_name TEXT NOT NULL
);

CREATE TABLE seasons
(
    id SERIAL PRIMARY KEY,
    season_name TEXT NOT NULL,
    season_start DATE NOT NULL,
    season_end DATE NOT NULL
);

CREATE TABLE goals_scored
(
    id SERIAL PRIMARY KEY,
    player_id INTEGER REFERENCES players(id),
    match_id INTEGER NOT NULL REFERENCES matches(id),
    minute_scored INTEGER
);

CREATE TABLE matches
(
    id SERIAL PRIMARY KEY,
    game_date DATE NOT NULL,
    season_id INTEGER NOT NULL REFERENCES seasons(id),
    team1_id INTEGER NOT NULL REFERENCES teams(id),
    team2_id INTEGER NOT NULL REFERENCES teams(id)
);

CREATE TABLE ref_match
(
    match_id INTEGER REFERENCES matches(id),
    referee_id INTEGER REFERENCES referees(id),
    PRIMARY KEY (match_id, referee_id)
);


INSERT INTO teams (team_name, team_ranking) 
            VALUES ('Jaguars', 2), ('Cheetahs', 1);
INSERT INTO players (player, team_id)
            VALUES ('Jose Menendez', 1);
INSERT INTO referees (ref_name)
            VALUES ('Phil Lesh');
INSERT INTO seasons (season_name, season_start, season_end)
            VALUES ('SPRING', '2026-02-04', '2026-06-01');

INSERT INTO matches (game_date, season_id,team1_id, team2_id)
            VALUES ('2026-04-28', 1, 1, 2);

INSERT INTO goals_scored (player_id, match_id ,minute_scored)
            VALUES (1, 1, 5), (1, 1, 24);

INSERT INTO ref_match (match_id, referee_id)
            VALUES (1, 1);