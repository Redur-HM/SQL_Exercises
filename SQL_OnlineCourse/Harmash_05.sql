--ALTER TABLE, DROP ...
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
SELECT * FROM users;

--Um eine Spalte zu löschen:
ALTER TABLE users
DROP COLUMN country; --country gelöscht

SELECT * FROM users;

--Um eine Spalte hinzufügen:
ALTER TABLE users
ADD salary MONEY;

SELECT * FROM users; 

--Um den Datatyp einer Spalte zu ändern:
ALTER TABLE users
ALTER COLUMN  salary FLOAT;

--Um den Spaltennamen zu ändern, muss die Funktion aufgerufen werden.
EXEC sp_rename 'table_name.old_column_name', 'new_column_name', 'COLUMN';

--erstmal diese Befehle ausführen
ALTER TABLE users
ADD CONSTRAINT df_first_name
DEFAULT 'missed' FOR first_name;
-- Legt einen Standardwert bei der bereits vorhandenen Spalte fest,
--wenn beim INSERT kein Wert angegeben wird.
SELECT * FROM users; 


--CONSTRAINT 
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    id         INT NOT NULL,
    username   VARCHAR(50) NOT NULL,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    CONSTRAINT pk_users PRIMARY KEY (id, username)
);
--löschen CONSTRAINT
ALTER TABLE table_name
DROP CONSTRAINT pk_constraint_name;

--Fremdschlüssel / FOREIGN KEY
DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
    id     INT NOT NULL IDENTITY,
    namee   VARCHAR(100),
    UNIQUE (namee),
    CONSTRAINT pk_country PRIMARY KEY(id)
);

DROP TABLE IF EXISTS users;
CREATE TABLE users (
    id         INT NOT NULL PRIMARY KEY IDENTITY,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    country_id INT NOT NULL,
    CONSTRAINT fk_country_user 
    FOREIGN KEY (country_id) REFERENCES countries(id)
);

--nach dem Erstellen einer Tabelle einen Fremdschlüssels festlegen.
ALTER TABLE users                                     
ADD CONSTRAINT fk_country_user  
FOREIGN KEY (country_id) REFERENCES countries(id); 

--Fremdschlüsselbeschränkung löschen
GO
ALTER TABLE users
DROP CONSTRAINT fk_country_user;

--Check: Beim Tabelleerstellen eine Bedingung für die Spalte festlegen.
DROP TABLE IF exists books;
CREATE TABLE books(
    id      INT IDENTITY,
    title   VARCHAR(30),
    seite   INT,
    preis   DECIMAL(5,2), --5 Ziffern , 2 nach Komma.
    CONSTRAINT pk_books 
    PRIMARY KEY (id),
    CONSTRAINT ch_book_seiten
    CHECK (seite > 0)

);

--nach dem Erstellen einer Tabelle eine Bedingung festlegen.
ALTER TABLE books 
ADD CONSTRAINT check_book_preis
CHECK (preis BETWEEN 0 AND 50);

INSERT INTO books (title, seite, preis)
VALUES ('SQL for dummies', -20, 15); --erfüll die Bedingungen nicht

INSERT INTO books (title, seite, preis)
VALUES ('SQL für Dich', 235, 65);--erfüll die Bedingungen nicht

INSERT INTO books (title, seite, preis)
VALUES ('SQL Code', 235, 45);-- geklappt.

--Das Löschen des Eintrags(CHECK CONSTRAINT) in der Spalte.

ALTER TABLE books
DROP CONSTRAINT check_book_preis;


--TRANSACTION
BEGIN TRANSACTION;
-- BEGIN TRANSACTION: Startet eine Transaktion.

INSERT INTO users (first_name, last_name, country)
VALUES ('Red', 'Kobani', 'Germany');

COMMIT;
-- COMMIT: Bestätigt die Änderungen und speichert sie dauerhaft.

SELECT * FROM users;

BEGIN TRANSACTION;
-- ROLLBACK: Macht alle Änderungen der Transaktion rückgängig.

INSERT INTO users (first_name, last_name, country)
VALUES ('Ali', 'Mustafa', 'Syria');

ROLLBACK;
-- ROLLBACK: Macht alle Änderungen der Transaktion rückgängig.

SELECT * FROM users;
