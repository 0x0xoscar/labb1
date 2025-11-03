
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