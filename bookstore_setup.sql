
-- Uppgift 1
DROP DATABASE IF EXISTS bookstore;
CREATE DATABASE bookstore CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE bookstore;

-- Uppgift 2
CREATE TABLE language(
    id INT PRIMARY KEY AUTO_INCREMENT,
    code VARCHAR(8) NOT NULL UNIQUE,
    name VARCHAR(8) NOT NULL
) ENGINE=InnoDB;

-- Uppgift 3
CREATE TABLE author(
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(64) NOT NULL,
    last_name VARCHAR(64) NOT NULL,
    birth_date DATE NOT NULL
) ENGINE=InnoDB;

-- Uppgift 4
CREATE TABLE book(
    isbn CHAR(13) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    language_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    publication_date DATE NOT NULL,
    author_id INT NOT NULL,
    FOREIGN KEY (language_id) REFERENCES language(id),
    FOREIGN KEY (author_id) REFERENCES author(id)
) ENGINE=InnoDB;

-- Uppgift 5
CREATE TABLE bookstore(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    city VARCHAR(128) NOT NULL
) ENGINE=InnoDB;

-- Uppgift 6
CREATE TABLE inventory(
    store_id INT NOT NULL,
    isbn CHAR(13) NOT NULL,
    amount INT NOT NULL,
    PRIMARY KEY (store_id, isbn),
    FOREIGN KEY (store_id) REFERENCES bookstore(id),
    FOREIGN KEY (isbn) REFERENCES book(isbn)
) ENGINE=InnoDB;

-- Uppgift 7
INSERT INTO language(code, name) VALUES
    ('sv', 'Swedish'),
    ('en', 'English');

-- Uppgift 8
INSERT INTO author (first_name, last_name, birth_date) VALUES
    ('Astrid', 'Lindgren', '1907-11-14'),
    ('J.K', 'Rowling', '1965-07-31');

-- Uppgift 9
INSERT INTO book (isbn, title, language_id, price, publication_date, author_id) VALUES
    ('9780000000001','Pippi Långstrump',1,199.00,'1945-11-26',1),
    ('9780000000002','Harry Potter and the Prisoner of Azkaban',2,199.00,'1999-07-08',2);

-- Uppgift 10
INSERT INTO bookstore (name, city) VALUES
    ('Akademibokhandeln', 'Örnsköldsvik'),
    ('Akademibokhandeln', 'Umeå');

-- Uppgift 11
INSERT INTO inventory (store_id, isbn, amount) VALUES
    (1, '9780000000001', 3),
    (2, '9780000000002', 8);

-- Uppgift 12
DROP VIEW IF EXISTS total_author_book_value;

CREATE VIEW total_author_book_value AS
SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS name,
    TIMESTAMPDIFF(YEAR, a.birth_date, CURDATE()) AS age,
    COUNT(DISTINCT b.isbn) AS book_title_count,
    IFNULL(SUM(b.price * i.amount), 0) AS inventory_value
FROM author a
         LEFT JOIN book b ON b.author_id = a.id
         LEFT JOIN inventory i ON i.isbn = b.isbn
GROUP BY a.id, a.first_name, a.last_name, a.birth_date;

-- Uppgift 13
CREATE USER IF NOT EXISTS 'dev_user'@'%' IDENTIFIED BY 'dev_password';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP, INDEX, CREATE VIEW, SHOW VIEW
    ON bookstore.* TO 'dev_user'@'%';

CREATE USER IF NOT EXISTS 'web_user'@'%' IDENTIFIED BY 'web_password';
GRANT SELECT, INSERT, UPDATE, DELETE
    ON bookstore.* TO 'web_user'@'%';

FLUSH PRIVILEGES;