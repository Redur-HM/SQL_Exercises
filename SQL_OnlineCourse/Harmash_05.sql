--ALTER TABLE, DROP ...
USE harmash;

DROP TABLE IF EXISTS users;
GO
CREATE TABLE users (
    id         INT NOT NULL PRIMARY KEY IDENTITY,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    country    VARCHAR(50)
);
INSERT INTO users VALUES ( 'Rami', 'Masri', 'Lebanon');
INSERT INTO users VALUES ( 'Ahmad', 'Naji', 'Syria');
INSERT INTO users VALUES ( 'Hanan', 'Mostafa', 'KSA');
INSERT INTO users VALUES ( 'Abdullah', 'Helmi', 'Egypt');
INSERT INTO users VALUES ( 'Majed', 'Alali', 'Yaman');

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


