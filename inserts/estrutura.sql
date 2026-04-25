create database libraryManagementSystem;
use libraryManagementSystem;

create table tbl_publisher (
    pk_publisherID INT AUTO_INCREMENT PRIMARY KEY,
    publisher_PublisherName VARCHAR(255) NOT NULL,
    publisher_PublisherAddress VARCHAR(255) NOT NULL,
    publisher_PublisherPhone VARCHAR(20) NOT NULL
);

create table tbl_book (
    pk_bookID INT AUTO_INCREMENT PRIMARY KEY,
    book_Title VARCHAR(255) NOT NULL,
    fk_publisherID INT NOT NULL,
    CONSTRAINT fk_book_publisher
        FOREIGN KEY (fk_publisherID)
        REFERENCES tbl_publisher (pk_publisherID)
);

create table tbl_book_authors (
    pk_book_authors_AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    book_authors_AuthorName VARCHAR(100) NOT NULL,
    fk_book_authors_BookID INT NOT NULL,
    CONSTRAINT fk_book_authors_book
        FOREIGN KEY (fk_book_authors_BookID)
        REFERENCES tbl_book (pk_bookID)
);

create table tbl_library_branch (
    pk_library_branch_BranchID INT AUTO_INCREMENT PRIMARY KEY,
    library_branch_BranchName VARCHAR(200),
    library_branch_BranchAddress VARCHAR(200)
);

create table tbl_borrower (
    pk_borrower_CardNo INT AUTO_INCREMENT PRIMARY KEY,
    borrower_BorrowerName VARCHAR(100),
    borrower_BorrowerAddress VARCHAR(200),
    borrower_BorrowerPhone VARCHAR(20)
);

create table tbl_book_loans (
    pk_book_loans_LoansID INT AUTO_INCREMENT PRIMARY KEY,
    fk_book_loans_BookID INT NOT NULL,
    fk_book_loans_BranchID INT NOT NULL,
    fk_book_loans_CardNo INT NOT NULL,
    book_loans_DateOut DATE,
    book_loans_DueDate DATE,
    CONSTRAINT fk_loans_book
        FOREIGN KEY (fk_book_loans_BookID)
        REFERENCES tbl_book (pk_bookID),
    CONSTRAINT fk_loans_branch
        FOREIGN KEY (fk_book_loans_BranchID)
        REFERENCES tbl_library_branch (pk_library_branch_BranchID),
    CONSTRAINT fk_loans_borrower
        FOREIGN KEY (fk_book_loans_CardNo)
        REFERENCES tbl_borrower (pk_borrower_CardNo)
);

create table tbl_book_copies (
    pk_book_copies_CopiesID INT AUTO_INCREMENT PRIMARY KEY,
    fk_book_copies_BookID INT NOT NULL,
    fk_book_copies_BranchID INT NOT NULL,
    book_copies_No_Of_Copies INT,
    CONSTRAINT fk_copies_book
        FOREIGN KEY (fk_book_copies_BookID)
        REFERENCES tbl_book (pk_bookID),
    CONSTRAINT fk_copies_branch
        FOREIGN KEY (fk_book_copies_BranchID)
        REFERENCES tbl_library_branch (pk_library_branch_BranchID)
);

DROP DATABASE IF EXISTS libraryManagementSystem;

SHOW TABLES;

SHOW CREATE TABLE tbl_book_loans;

select *from  tbl_book_copies;



