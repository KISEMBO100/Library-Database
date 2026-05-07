DROP DATABASE IF EXISTS LibraryDB;
CREATE DATABASE LibraryDB
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE LibraryDB;

-- SUB-SYSTEM 2: CATALOG & INVENTORY

CREATE TABLE Authors (
    author_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(60),
    last_name   VARCHAR(60) NOT NULL,
    nationality VARCHAR(50),
    bio         TEXT
);

CREATE TABLE Categories (
    category_id        INT AUTO_INCREMENT PRIMARY KEY,
    category_name      VARCHAR(80) UNIQUE NOT NULL,
    description        TEXT,
    parent_category_id INT,
    FOREIGN KEY (parent_category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Publishers (
    publisher_id   INT AUTO_INCREMENT PRIMARY KEY,
    publisher_name VARCHAR(120) NOT NULL,
    country        VARCHAR(60),
    website        VARCHAR(120)
);

CREATE TABLE Books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(255) NOT NULL,
    isbn             VARCHAR(20)  UNIQUE NOT NULL,
    author_id        INT,
    category_id      INT,
    publisher_id     INT,
    publication_year YEAR,
    edition          VARCHAR(20),
    total_copies     INT DEFAULT 0,
    available_copies INT DEFAULT 0,
    FOREIGN KEY (author_id)    REFERENCES Authors(author_id),
    FOREIGN KEY (category_id)  REFERENCES Categories(category_id),
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id)
);

CREATE TABLE BookCopies (
    copy_id          INT AUTO_INCREMENT PRIMARY KEY,
    book_id          INT NOT NULL,
    barcode          VARCHAR(50) UNIQUE NOT NULL,
    acquisition_date DATE,
    condition_status ENUM('New','Good','Fair','Poor') DEFAULT 'Good',
    status           ENUM('Available','OnLoan','Reserved','Lost','Damaged') DEFAULT 'Available',
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);


-- SUB-SYSTEM 6: ANALYTICS & REPORTING
CREATE TABLE AuditLog (
    log_id         INT AUTO_INCREMENT PRIMARY KEY,
    actor_id       INT,
    actor_type     ENUM('Member','Staff'),
    action         VARCHAR(100),
    table_affected VARCHAR(60),
    record_id      INT,
    timestamp      DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip_address     VARCHAR(45)
);

