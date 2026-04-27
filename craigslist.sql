DROP DATABASE IF EXISTS craigslist;

CREATE DATABASE craigslist;

\c craigslist

CREATE TABLE regions
(
  id SERIAL PRIMARY KEY,
  region_name TEXT NOT NULL
);

CREATE TABLE users
(
  id SERIAL PRIMARY KEY,
  user_name TEXT NOT NULL,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  region_id INTEGER NOT NULL REFERENCES regions(id)
);

CREATE TABLE categories
(
  id SERIAL PRIMARY KEY,
  category TEXT NOT NULL
);

CREATE TABLE posts
(
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  body_text TEXT NOT NULL,
  user_id INTEGER NOT NULL REFERENCES users(id),
  region_id INTEGER NOT NULL REFERENCES regions(id),
  post_location TEXT NOT NULL,
  post_date DATE NOT NULL
);

CREATE TABLE post_categories
(
  post_id INTEGER REFERENCES posts(id),
  category_id INTEGER REFERENCES categories(id),
  PRIMARY KEY (post_id, category_id)
);



INSERT INTO regions (region_name) VALUES ('South West');
INSERT INTO users (user_name, first_name, last_name, region_id) VALUES ('BobCat', 'Bob', 'Clampit', 1);
INSERT INTO categories (category) VALUES ('Vehicles');

INSERT INTO posts (title, body_text, user_id, region_id, post_location, post_date)
        VALUES ('truck', 'here is my truck', 1, 1, 'Arizona', '2026-04-24');

INSERT INTO post_categories (post_id, category_id)
        VALUES (1, 1);