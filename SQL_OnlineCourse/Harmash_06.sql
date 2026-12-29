-- INDEX: macht die Suche in einer Spalte schneller.
USE harmash;
DROP TABLE IF EXISTS users;
GO
CREATE TABLE users (
    id         INT NOT NULL PRIMARY KEY IDENTITY,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    country    VARCHAR(50) DEFAULT 'Unknown'
    -- Alle NULL-Werte in der Spalte country werden durch 'Unknown' ersetzt.
);
INSERT INTO users VALUES ( 'Rami', 'Masri', 'Lebanon');
INSERT INTO users VALUES ( 'Ahmad', 'Naji', 'Syria');
INSERT INTO users VALUES ( 'Hanan', 'Mostafa', 'KSA');
INSERT INTO users VALUES ( 'Abdullah', 'Helmi', 'Egypt');
INSERT INTO users VALUES ( 'Majed', 'Alali', 'Yaman');
INSERT INTO users (first_name,last_name) VALUES ( 'Max', 'Muster');
INSERT INTO users (last_name) VALUES ('HM');
INSERT INTO users VALUES ( 'Saly', 'Jawhar', 'Lebanon');
INSERT INTO users VALUES ( 'Mhamad', 'Harmush', 'Lebanon');
INSERT INTO users VALUES ( 'Hamad', 'Akel', 'Syria');
INSERT INTO users VALUES ( 'Rashed', 'Masri', 'Oman');
INSERT INTO users VALUES ( 'Rayan', 'Kasabi', 'KSA');
SELECT * FROM users;

-- Index: macht die Suche nach username schneller; doppelte Werte sind erlaubt.
CREATE INDEX idx_username
ON users (first_name);

-- Unique Index: macht die Suche schneller und verhindert doppelte Werte (nur ein NULL erlaubt).
CREATE UNIQUE INDEX ux_username
ON users (country); --Fehlermeldung: Werte sind doppelt vorhanden.

CREATE UNIQUE INDEX idx_full_name
ON users (first_name, last_name);

--INDEX löschen
DROP INDEX users.idx_full_name;
--oder DROP INDEX idx_full_name ON users;

DROP INDEX users.idx_username;
--oder DROP INDEX idx_username ON users;


-- LIKE: sucht nach einem Muster in einem Text (% = beliebig viele Zeichen, _ = genau ein Zeichen).
SELECT * FROM users
WHERE first_name LIKE 'A%';   --first_name beginnt mit A und danach beliebig viele Zeichen.

SELECT * FROM users
WHERE first_name LIKE '%ad'

SELECT * FROM users
WHERE first_name LIKE 'M%D';--first_name beginnt mit M und endet mit D und dazwischen beliebig viele Zeichen.

SELECT * FROM users
WHERE first_name LIKE '%am%';--first_name enthält die Buchstaben am egal ob am Anfang oder Ende.

SELECT * FROM users
WHERE first_name LIKE 'A%' OR first_name LIKE 'R%'; --beginnt mit A oder mit R

SELECT * FROM users
WHERE first_name NOT LIKE 'A%' AND first_name NOT LIKE 'R%';--weder mit A noch mit R 


--Unterabfrage (Sub Query).
