
-- =====================================================
-- 1. CRIAÇÃO DO BANCO DE DADOS
-- =====================================================
CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

-- =====================================================
-- 2. TABELA: PUBLISHER
-- =====================================================
CREATE TABLE tbl_publisher (
    publisher_PublisherName VARCHAR(100) PRIMARY KEY,
    publisher_PublisherAddress VARCHAR(255),
    publisher_PublisherPhone VARCHAR(20)
) ENGINE=InnoDB;

-- =====================================================
-- 3. TABELA: BOOK
-- =====================================================
CREATE TABLE tbl_book (
    book_BookID INT AUTO_INCREMENT PRIMARY KEY,
    book_Title VARCHAR(150) NOT NULL,
    book_PublisherName VARCHAR(100),

    CONSTRAINT fk_book_publisher
        FOREIGN KEY (book_PublisherName)
        REFERENCES tbl_publisher(publisher_PublisherName)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- =====================================================
-- 4. TABELA: LIBRARY BRANCH
-- =====================================================
CREATE TABLE tbl_library_branch (
    library_branch_BranchID INT AUTO_INCREMENT PRIMARY KEY,
    library_branch_BranchName VARCHAR(100) NOT NULL,
    library_branch_BranchAddress VARCHAR(255)
) ENGINE=InnoDB;

-- =====================================================
-- 5. TABELA: BORROWER
-- =====================================================
CREATE TABLE tbl_borrower (
    borrower_CardNo INT AUTO_INCREMENT PRIMARY KEY,
    borrower_BorrowerName VARCHAR(100) NOT NULL,
    borrower_BorrowerAddress VARCHAR(255),
    borrower_BorrowerPhone VARCHAR(20)
) ENGINE=InnoDB;

-- =====================================================
-- 6. TABELA: BOOK LOANS
-- =====================================================
CREATE TABLE tbl_book_loans (
    book_loans_LoansID INT AUTO_INCREMENT PRIMARY KEY,
    book_loans_BookID INT NOT NULL,
    book_loans_BranchID INT NOT NULL,
    book_loans_CardNo INT NOT NULL,
    book_loans_DateOut DATE NOT NULL,
    book_loans_DueDate DATE NOT NULL,

    CONSTRAINT fk_loans_book
        FOREIGN KEY (book_loans_BookID)
        REFERENCES tbl_book(book_BookID),

    CONSTRAINT fk_loans_branch
        FOREIGN KEY (book_loans_BranchID)
        REFERENCES tbl_library_branch(library_branch_BranchID),

    CONSTRAINT fk_loans_borrower
        FOREIGN KEY (book_loans_CardNo)
        REFERENCES tbl_borrower(borrower_CardNo)
) ENGINE=InnoDB;

-- =====================================================
-- 7. TABELA: BOOK COPIES
-- =====================================================
CREATE TABLE tbl_book_copies (
    book_copies_CopiesID INT AUTO_INCREMENT PRIMARY KEY,
    book_copies_BookID INT NOT NULL,
    book_copies_BranchID INT NOT NULL,
    book_copies_No_Of_Copies INT NOT NULL,

    CONSTRAINT fk_copies_book
        FOREIGN KEY (book_copies_BookID)
        REFERENCES tbl_book(book_BookID),

    CONSTRAINT fk_copies_branch
        FOREIGN KEY (book_copies_BranchID)
        REFERENCES tbl_library_branch(library_branch_BranchID)
) ENGINE=InnoDB;

-- =====================================================
-- 8. TABELA: BOOK AUTHORS
-- =====================================================
CREATE TABLE tbl_book_authors (
    book_authors_AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    book_authors_BookID INT NOT NULL,
    book_authors_AuthorName VARCHAR(100) NOT NULL,

    CONSTRAINT fk_authors_book
        FOREIGN KEY (book_authors_BookID)
        REFERENCES tbl_book(book_BookID)
) ENGINE=InnoDB;
