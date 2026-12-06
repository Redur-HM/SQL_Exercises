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

ALTER TABLE users
ADD CONSTRAINT df_first_name
DEFAULT 'missed' FOR first_name;
-- Fügt der bereits vorhandenen Spalte einen Standardwert hinzu,
-- der verwendet wird, wenn beim INSERT kein Wert angegeben wird.
INSERT INTO users (last_name) VALUES ('We');

SELECT * FROM users; 
