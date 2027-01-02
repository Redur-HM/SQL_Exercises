-- Neue Datenbank als Praxisbeispiel.

-- Die Datenbank blog wird gelöscht, falls sie bereits existiert.
DROP DATABASE IF EXISTS Blog;
-- Erstellt eine neue Datenbank mit dem Namen blog.
CREATE DATABASE Blog;
-- Legt fest, dass alle folgenden Abfragen in der Datenbank blog ausgeführt werden.
USE Blog;

GO
-- Erstellt die Tabelle genders mit zwei Spalten.
CREATE TABLE genders (
    id INT IDENTITY NOT NULL PRIMARY KEY ,
    title VARCHAR(20)
);

-- Erstellt die Tabelle roles mit zwei Spalten.
CREATE TABLE roles (
    id INT IDENTITY NOT NULL PRIMARY KEY,
    title VARCHAR(20)
);

-- Erstellt die Tabelle categories mit zwei Spalten.
CREATE TABLE categories (
    id INT NOT NULL PRIMARY KEY IDENTITY ,
    title VARCHAR(255)
);

-- Erstellt die Tabelle photos mit fünf Spalten.
CREATE TABLE photos (
    id INT NOT NULL PRIMARY KEY IDENTITY ,
    url VARCHAR(255),
    physical_path VARCHAR(255),
    size_KB INT,
    user_id INT
);

-- Erstellt die Tabelle users mit zehn Spalten.
CREATE TABLE users (
    id INT NOT NULL PRIMARY KEY IDENTITY ,
    username VARCHAR(50),
    password CHAR(32),
    email VARCHAR(255),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birthdate DATE,
    phone VARCHAR(20),
    gender_id INT,
    role_id INT
);

-- Erstellt die Tabelle posts mit acht Spalten.
CREATE TABLE posts (
    id INT NOT NULL PRIMARY KEY IDENTITY ,
    url VARCHAR(500),
    title VARCHAR(255),
    content VARCHAR(MAX), 
    publishing_date DATE,
    are_comments_enabled BIT,
    user_id INT,
    category_id INT
);

-- Erstellt die Tabelle comments mit sechs Spalten.
CREATE TABLE comments (
    id INT NOT NULL PRIMARY KEY IDENTITY ,
    content VARCHAR(2000),
    publishing_date DATE,
    parent_comment_id INT,
    user_id INT,
    post_id INT
);
GO
-- Erstellt einen Fremdschlüssel zwischen users und genders.
-- Die Spalte gender_id verweist auf die Spalte id in der Tabelle genders.
ALTER TABLE users
ADD CONSTRAINT fk_users_genders
FOREIGN KEY (gender_id) REFERENCES genders(id);

-- Erstellt einen Fremdschlüssel zwischen users und roles.
-- Die Spalte role_id verweist auf die Spalte id in der Tabelle roles.
ALTER TABLE users
ADD CONSTRAINT fk_users_roles
FOREIGN KEY (role_id) REFERENCES roles(id);

-- Erstellt einen Fremdschlüssel zwischen photos und users.
-- Die Spalte user_id verweist auf die Spalte id in der Tabelle users.
ALTER TABLE photos
ADD CONSTRAINT fk_photos_users
FOREIGN KEY (user_id) REFERENCES users(id);

-- Erstellt einen Fremdschlüssel zwischen posts und users.
-- Die Spalte user_id verweist auf die Spalte id in der Tabelle users.
ALTER TABLE posts
ADD CONSTRAINT fk_posts_users
FOREIGN KEY (user_id) REFERENCES users(id);

-- Erstellt einen Fremdschlüssel zwischen posts und categories.
-- Die Spalte category_id verweist auf die Spalte id in der Tabelle categories.
ALTER TABLE posts
ADD CONSTRAINT fk_posts_categories
FOREIGN KEY (category_id) REFERENCES categories(id);

-- Erstellt einen Fremdschlüssel zwischen comments und users.
-- Die Spalte user_id verweist auf die Spalte id in der Tabelle users.
ALTER TABLE comments
ADD CONSTRAINT fk_comments_users
FOREIGN KEY (user_id) REFERENCES users(id);

-- Erstellt einen Fremdschlüssel zwischen comments und posts.
-- Die Spalte post_id verweist auf die Spalte id in der Tabelle posts.
ALTER TABLE comments
ADD CONSTRAINT fk_comments_posts
FOREIGN KEY (post_id) REFERENCES posts(id);

-- Erstellt einen Fremdschlüssel für übergeordnete Kommentare.
-- Die Spalte parent_comment_id verweist auf die Spalte id derselben Tabelle comments.
ALTER TABLE comments
ADD CONSTRAINT fk_comments_comments
FOREIGN KEY (parent_comment_id) REFERENCES comments(id);

GO
-- Erstellt einen eindeutigen Index für username in der Tabelle users.
-- Jeder Benutzername darf nur einmal vorkommen.
CREATE UNIQUE INDEX uidx_users_username
ON users (username);

-- Erstellt einen eindeutigen Index für email in der Tabelle users.
-- Jede E-Mail-Adresse darf nur einmal vorkommen.
CREATE UNIQUE INDEX uidx_users_email
ON users (email); 

-- Erstellt einen eindeutigen Index für url in der Tabelle photos.
-- Jede URL darf nur einmal vorkommen.
CREATE UNIQUE INDEX uidx_photos_url
ON photos (url); 

-- Erstellt einen eindeutigen Index für physical_path in der Tabelle photos.
-- Jeder physische Pfad darf nur einmal vorkommen.
CREATE UNIQUE INDEX uidx_photos_physical_path
ON photos (physical_path); 

-- Erstellt einen eindeutigen Index für url in der Tabelle posts.
-- Jede URL darf nur einmal vorkommen.
CREATE UNIQUE INDEX uidx_posts_url
ON posts (url);




-- Legt fest, dass alle folgenden Abfragen in der Datenbank blog ausgeführt werden.
USE blog;
GO

-- Fügt zwei Datensätze in die Tabelle genders ein.
INSERT INTO genders (title) VALUES ('Male');
INSERT INTO genders (title) VALUES ('Female');
GO
-- Fügt vier Datensätze in die Tabelle roles ein.
INSERT INTO roles (title) VALUES ('Administrator');
INSERT INTO roles (title) VALUES ('Editor');
INSERT INTO roles (title) VALUES ('Writer');
INSERT INTO roles (title) VALUES ('Subscriber');
GO

-- Fügt fünf Datensätze in die Tabelle categories ein.
INSERT INTO categories (title) VALUES ('Programming');
INSERT INTO categories (title) VALUES ('Operating Systems');
INSERT INTO categories (title) VALUES ('Networking');
INSERT INTO categories (title) VALUES ('Electronics');
INSERT INTO categories (title) VALUES ('Artificial Intelligence');
GO

-- Fügt zehn Datensätze in die Tabelle users ein.
-- Hinweis: Alle Benutzer haben dasselbe Passwort: 'pass1234'.
INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('mhamad', 'pass1234', 'mhamad@example.com', 'Mhamad', 'Harmush', '1994-05-12', '+96101708089', 1, 1);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('ahmad', 'pass1234', 'ahmad@exmaple.com', 'Ahmad', 'Masri', '1998-08-18', '+962358645235', 1, 2);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('hala', 'pass1234', 'hala@exmaple.com', 'Hala', 'Hassan', '1998-01-16', '+96370348927', 2, 4);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('rola', 'pass1234', 'rola@exmaple.com', 'Rola', 'Senjekdar', '2000-01-01', '+96325684752', 2, 4);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('ziad', 'pass1234', 'ziad@exmaple.com', 'Ziad', 'Asmar', '1992-05-02', '+966087046489', 1, 3);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('mostafa', 'pass1234', 'mostafa@exmaple.com', 'Mostafa', 'Kamel', '1988-02-12', '+97305654975', 1, 2);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('saly', 'pass1234', 'saly@exmaple.com', 'Saly', 'Saadi', '2001-11-17', '+94856215578', 2, 3);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('shahad', 'pass1234', 'shahad@exmaple.com', 'Shahad', 'Alanzy', '1995-08-08', '+985865862569', 2, 4);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('hazem', 'pass1234', 'hazem@exmaple.com', 'Hazem', 'Hassoun', '1997-06-17', '+964258258855', 1, 4);

INSERT INTO users (username, password, email, first_name, last_name, birthdate, phone, gender_id, role_id)
VALUES ('rana', 'pass1234', 'rana@exmaple.com', 'Rana', 'Karim', '1989-11-01', '+98215482365', 2, 4);

GO
-- Fügt sechs Datensätze in die Tabelle photos ein.
INSERT INTO photos (url, physical_path, size_KB, user_id)
VALUES ('https://nix1.PNG', 'uploaded/photos/nix1.PNG', 1027, 1);

INSERT INTO photos (url, physical_path, size_KB, user_id)
VALUES ('https://nix2.PNG', 'uploaded/photos/nix2.PNG', 2088, 2);

INSERT INTO photos (url, physical_path, size_KB, user_id)
VALUES ('https://nix3.PNG', 'uploaded/photos/nix3.PNG', 1512, 4);

INSERT INTO photos (url, physical_path, size_KB, user_id)
VALUES ('https://nix4.PNG', 'uploaded/photos/nix4.PNG', 1065, 5);

INSERT INTO photos (url, physical_path, size_KB, user_id)
VALUES ('https://nix5.PNG', 'uploaded/photos/nix5.PNG', 2005, 8);

INSERT INTO photos (url, physical_path, size_KB, user_id)
VALUES ('https://nix6.PNG', 'uploaded/photos/nix6.PNG', 1687, 9);

GO
-- Fügt zwei Datensätze in die Tabelle posts ein.
INSERT INTO posts (url, title, content, publishing_date, are_comments_enabled, user_id, category_id)
VALUES ('https://1', 'Java Overview', 'Java is a popular programming language, created in 1995. It is owned by Oracle, and more than 3 billion devices run Java.', '2020-03-01', 1, 5, 1);

INSERT INTO posts (url, title, content, publishing_date, are_comments_enabled, user_id, category_id)
VALUES ('https://2', 'Linux File System', 'The Filesystem Hierarchy Standard (FHS) defines the structure of file systems on Linux and other UNIX-like Operating Systemss. However, Linux file systems also contain some directories that aren’t yet defined by the standard.', '2020-03-03', 1, 1, 2);

GO
-- Fügt vier Datensätze in die Tabelle comments ein.
INSERT INTO comments (content, publishing_date, parent_comment_id, user_id, post_id)
VALUES ('Great introduction!', '2020-03-01', NULL, 3, 1);

INSERT INTO comments (content, publishing_date, parent_comment_id, user_id, post_id)
VALUES ('Wow, this is very helpful.', '2020-03-02', NULL, 4, 1);

INSERT INTO comments (content, publishing_date, parent_comment_id, user_id, post_id)
VALUES ('Where to find users password in Linux?', '2020-03-03', NULL, 9, 2);

INSERT INTO comments (content, publishing_date, parent_comment_id, user_id, post_id)
VALUES ('Execute the following code: cat /etc/passwd', '2020-03-04', 3, 1, 2);

SELECT * FROM genders;
SELECT * FROM roles;
SELECT * FROM categories;
SELECT * FROM users;
SELECT * FROM posts;
SELECT * FROM photos;
SELECT * FROM comments;



-- Wenn bekannt ist, dass der Manager die role_id 1 besitzt, kann direkt die folgende Abfrage verwendet werden.
SELECT email
FROM users
WHERE role_id = 1;
-- Wenn anhand der Bezeichnung 'Administrator' ermittelt werden soll, wer der Manager ist,
--muss folgende Abfrage verwendet werden.
SELECT email
FROM users
JOIN roles
ON users.role_id = roles.id
WHERE roles.title = 'Administrator';



-- Zeigt nur Personen an, die mindestens einen Beitrag haben.
SELECT u.username, p.title AS post_title
FROM users u
JOIN posts p
ON p.user_id = u.id


-- Zeigt alle Rollen an, auch wenn ihnen keine Person zugeordnet ist.
-- Zählt die Anzahl der Benutzer pro Rolle.
SELECT r.title AS roles, COUNT(u.role_id) AS users
FROM roles r LEFT JOIN users u
ON u.role_id = r.id
GROUP BY r.title;



-- Zeigt den vollständigen Namen, das Geschlecht und die Rolle jedes Benutzers in der Blog-Datenbank an.
-- Die Ergebnisse werden nach den Rollen der Benutzer sortiert.
SELECT
    CONCAT(u.first_name, ' ', u.last_name) AS Name,
    g.title AS Gender,
    r.title AS Role
FROM users u
JOIN genders g ON u.gender_id = g.id
JOIN roles r ON u.role_id = r.id
ORDER BY r.title;


-- Zeigt den Benutzernamen jeder Person an, die einen Kommentar geschrieben hat,
-- sowie den Kommentartext und den Titel des Beitrags, den sie kommentiert hat.
SELECT u.username, c.content AS comment, p.title AS on_post
FROM comments c
JOIN users u ON c.user_id = u.id
JOIN posts p ON c.post_id = p.id;


-- Zeigt die Anzahl der Beiträge in jeder Kategorie an.
SELECT c.title AS categories, COUNT(p.category_id) AS posts
FROM categories c LEFT JOIN posts p
ON p.category_id = c.id
GROUP BY c.title;


-- Zeigt den Inhalt jedes Kommentars an, der eine Antwort auf einen anderen Kommentar ist,
-- sowie den Inhalt des Kommentars, auf den geantwortet wurde.
SELECT c1.content AS comment, c2.content AS reply
FROM comments c1
JOIN comments c2
ON c2.parent_comment_id = c1.id;