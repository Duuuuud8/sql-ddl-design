-- from the terminal run:
-- psql < music.sql

DROP DATABASE IF EXISTS music;

CREATE DATABASE music;

\c music

CREATE TABLE producers
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE artists
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE albums
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  artist_id INTEGER NOT NULL REFERENCES artists(id)
);


CREATE TABLE songs
(
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  duration_in_seconds INTEGER NOT NULL,
  release_date DATE NOT NULL,
  album_id INTEGER NOT NULL REFERENCES albums(id)
);

CREATE TABLE song_artist
(
  song_id INTEGER NOT NULL REFERENCES songs(id),
  artist_id INTEGER NOT NULL REFERENCES artists(id),
  PRIMARY KEY (song_id, artist_id)
);

CREATE TABLE song_producer
(
  song_id INTEGER NOT NULL REFERENCES songs(id),
  producer_id INTEGER NOT NULL REFERENCES producers(id),
  PRIMARY KEY (song_id, producer_id)
);


INSERT INTO producers (name) 
               VALUES ('Darkchild'),
                      ('The Matrix'),
                      ('Shellback'),
                      ('Benny Blanco'),
                      ('Max Martin'),
                      ('Cirkut'),
                      ('Al Shux'),
                      ('Rick Parashar'),
                      ('Benjamin Rice'),
                      ('Walter Afanasieff');

INSERT INTO artists (name) 
             VALUES ('Destiny''s Child'),
                    ('Avril Lavigne'),
                    ('Maroon 5'),
                    ('Christina Aguilera'),
                    ('Katy Perry'),
                    ('Juicy J'),
                    ('Jay Z'),
                    ('Alicia Keys'),
                    ('Nickelback'),
                    ('Lady Gaga'),
                    ('Bradley Cooper'),
                    ('Mariah Cary'),
                    ('Boyz II Men');

INSERT INTO albums (name, artist_id) 
            VALUES ('The Writing''s on the Wall', 1),
                   ('Let Go', 2),
                   ('Hands All Over', 3),
                   ('Prism', 5),
                   ('The Blueprint 3', 7),
                   ('Silver Side Up', 9),
                   ('A Star Is Born', 10),
                   ('Daydream', 12);
                   
INSERT INTO songs (title, duration_in_seconds, release_date, album_id) 
           VALUES ('Say My Name', 240, '1999-11-07', 1),
                  ('Complicated', 244, '2002-05-14', 2),
                  ('Moves Like Jagger', 201, '2011-06-21', 3),
                  ('Dark Horse', 215, '2013-12-17', 4),
                  ('New York State of Mind', 276, '2009-10-20', 5),
                  ('How You Remind Me', 223, '2001-08-21', 6),
                  ('Shallow', 216, '2018-09-27', 7),
                  ('One Sweet Day', 282, '1995-11-14', 8);

INSERT INTO song_artist (song_id, artist_id) 
                VALUES (1, 1),
                       (2, 2),
                       (3, 3),
                       (3, 4),
                       (4, 5),
                       (4, 6),
                       (5, 7),
                       (5, 8),
                       (6, 9),
                       (7, 10),
                       (7, 11),
                       (8, 12),
                       (8, 13);

INSERT INTO song_producer (song_id, producer_id) 
                   VALUES (1, 1),
                          (2, 2),
                          (3, 3),
                          (3, 4),
                          (4, 5),
                          (4, 6),
                          (5, 7),
                          (6, 8),
                          (7, 10);