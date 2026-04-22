create database dtb_ss02;
use dtb_ss02;

-- Thao tác 1
CREATE TABLE book (
	book_id CHAR(5) PRIMARY KEY,
	book_name VARCHAR(200) NOT NULL,
    quantity INT CHECK(quantity >= 0) NOT NULL,
    rental_price DECIMAL(10, 2) DEFAULT 5000
);

-- Thao tác 2
ALTER TABLE book
ADD add_date DATE;

-- Thao tác 3
CREATE TABLE borrow_books (
	borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id CHAR(5),
	borrow_date DATE DEFAULT (CURRENT_DATE),
	FOREIGN KEY (book_id) REFERENCES book(book_id)
);
ALTER TABLE borrow_books
MODIFY borrow_date DATETIME DEFAULT (CURRENT_TIMESTAMP);
ALTER TABLE book
RENAME COLUMN book_name TO title;
ALTER TABLE book
ALTER rental_price SET DEFAULT 10000;
