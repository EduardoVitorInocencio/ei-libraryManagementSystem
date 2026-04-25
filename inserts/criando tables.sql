-- CREATE DATABASE 
CREATE DATABASE libraryManagementSystem;
USE libraryManagementSystem;

CREATE TABLE tbl_publisher (
pk_publisherID INT PRIMARY KEY AUTO_INCREMENT,
publisherName VARCHAR(255) NOT NULL,
publisherAdress VARCHAR(255) NOT NULL,
publisherPhone VARCHAR(255) NOT NULL
);

CREATE TABLE tbl_book(
pk_bookID  INT PRIMARY KEY AUTO_INCREMENT,
bookTitle VARCHAR(255) NOT NULL,
fk_publisherID  INT NOT NULL,
FOREIGN KEY (fk_publisherID) REFERENCES tbl_publisher(pk_publisherID)
);

CREATE TABLE tbl_book_authors(
pk_bookauthorID INT PRIMARY KEY AUTO_INCREMENT,
fk_bookID INT NOT NULL,
bookauthorName VARCHAR(255) NOT NULL,
FOREIGN KEY (fk_bookID) REFERENCES  tbl_book(pk_bookID )
);


CREATE TABLE tbl_library_branch(
pk_librarybranchID INT PRIMARY KEY AUTO_INCREMENT,
librarybranchName VARCHAR(255) NOT NULL,
librarybranchAdress  VARCHAR(255) NOT NULL
);


CREATE TABLE tbl_book_copies(
pk_bookcopiesID INT PRIMARY KEY AUTO_INCREMENT,
fk_bookcopiesID INT NOT NULL,
fk_bookcopiesbrancID  INT NOT NULL,
bookcopiesnoofcopies INT NOT NULL,
FOREIGN KEY (fk_bookcopiesID) REFERENCES tbl_book (pk_bookID),
FOREIGN KEY (fk_bookcopiesbrancID) REFERENCES tbl_library_branch (pk_librarybranchID)
);


CREATE TABLE tbl_borrower(
pk_borrowercardNO INT PRIMARY KEY AUTO_INCREMENT,
borrowerName VARCHAR(255) NOT NULL,
borrowerAdress VARCHAR(255) NOT NULL,
borrowerPhone VARCHAR(255) NOT NULL
);


CREATE TABLE tbl_book_loans(
pk_loansID INT PRIMARY KEY AUTO_INCREMENT,
fk_bookloansID INT NOT NULL,
fk_bookloansbranchID INT NOT NULL,
fk_bookloanscardNO INT NOT NULL,
bookloansDateOUT INT NOT NULL,
bookloansDueDate INT NOT NULL,
FOREIGN KEY (fk_bookloansID) REFERENCES tbl_book (pk_bookID),
FOREIGN KEY (fk_bookloansbranchID) REFERENCES tbl_library_branch (pk_librarybranchID),
FOREIGN KEY (fk_bookloanscardNO) REFERENCES tbl_borrower (pk_borrowercardNO)
);