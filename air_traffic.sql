-- from the terminal run:
-- psql < air_traffic.sql

DROP DATABASE IF EXISTS air_traffic;

CREATE DATABASE air_traffic;

\c air_traffic

CREATE TABLE airlines
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE passengers
(
  id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL
);

CREATE TABLE countries
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE cities
(
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  country_id INTEGER NOT NULL REFERENCES countries(id)
);

CREATE TABLE flights
(
  id SERIAL PRIMARY KEY,
  departure TIMESTAMP NOT NULL,
  from_city_id INTEGER NOT NULL REFERENCES cities(id),
  arrive TIMESTAMP NOT NULL,
  to_city_id INTEGER NOT NULL REFERENCES cities(id),
  airline_id INTEGER NOT NULL REFERENCES airlines(id)
);


CREATE TABLE tickets
(
  id SERIAL PRIMARY KEY,
  passenger_id INTEGER NOT NULL REFERENCES passengers(id),
  seat TEXT NOT NULL,
  flight_id INTEGER NOT NULL REFERENCES flights(id)
);


INSERT INTO airlines (name) VALUES ('United'), ('SouthWest'), ('British Airways'), ('Delta'), ('TUI Fly Belgium'), ('Air China'), ('American Airlines'), ('Avianca Brasil');

INSERT INTO passengers (first_name, last_name) VALUES ('Jennifer', 'Finch'), ('Thadeus', 'Gathercoal'), ('Sonja', 'Pauley'), ('Waneta', 'Skeleton'), ('Berkie', 'Wycliff'), ('Alvin', 'Leathes'), ('Cory', 'Squibbes');

INSERT INTO countries (name) VALUES ('United States'), ('Japan'), ('United Kingdom'), ('Mexico'), ('France'), ('Morocco'), ('UAE'), ('China'), ('Brazil'), ('Chile');

INSERT INTO cities (name, country_id) 
            VALUES ('Washington DC', 1), 
                   ('Seattle', 1), 
                   ('Tokyo', 2), 
                   ('London', 3), 
                   ('Los Angeles', 1), 
                   ('Las Vegas', 1), 
                   ('Mexico City', 4), 
                   ('Paris', 5), 
                   ('Casablanca', 6), 
                   ('Dubai', 7), 
                   ('Beijing', 8), 
                   ('New York', 1), 
                   ('Charlotte', 1), 
                   ('Cedar Rapids', 1), 
                   ('Sao Paolo', 9), 
                   ('Chicago', 1), 
                   ('New Orleans', 1), 
                   ('Santiago', 10);

INSERT INTO flights (departure, from_city_id, arrive, to_city_id, airline_id)
              VALUES ('2018-04-08 09:00:00', 11, '2018-04-08 12:00:00', 3, 2),
                     ('2018-12-19 12:45:00', 4, '2018-12-19 16:15:00', 2, 4),
                     ('2018-01-02 07:00:00', 12, '2018-01-02 08:03:00', 13, 2),
                     ('2018-04-15 16:50:00', 6, '2018-04-15 21:00:00', 15, 7),
                     ('2018-08-01 18:30:00', 10, '2018-08-01 21:50:00', 14, 5),
                     ('2018-10-31 01:15:00', 9, '2018-10-31 12:55:00', 12, 1),
                     ('2019-02-06 06:00:00', 1, '2019-02-06 07:47:00', 16, 7),
                     ('2018-12-22 14:42:00', 2, '2018-12-22 15:56:00', 17, 6),
                     ('2019-02-06 16:28:00', 5, '2019-02-06 19:18:00', 7, 3),
                     ('2019-01-20 19:30:00', 8, '2019-01-20 22:45:00', 3, 3);

INSERT INTO tickets (passenger_id, seat, flight_id) 
            VALUES (1, '33B', 1),
                   (2, '8C', 2),
                   (3, '5E', 3),
                   (4, '88A', 4),
                   (5, '48F', 5),
                   (6, '64B', 6),
                   (7, '76C', 7);