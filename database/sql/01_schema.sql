CREATE DATABASE LibraryDB;
GO

USE LibraryDB;
GO

CREATE TABLE Authors (
    author_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    birth_date DATE,
    country NVARCHAR(50)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY IDENTITY(1,1),
    title NVARCHAR(200) NOT NULL,
    author_id INT NOT NULL,
    isbn NVARCHAR(20) UNIQUE,
    published_year INT,
    CONSTRAINT FK_Books_Authors FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

CREATE TABLE Borrowers (
    borrower_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    phone NVARCHAR(20)
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY IDENTITY(1,1),
    book_id INT NOT NULL,
    borrower_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
    returned BIT DEFAULT 0,
    CONSTRAINT FK_Loans_Books FOREIGN KEY (book_id) REFERENCES Books(book_id),
    CONSTRAINT FK_Loans_Borrowers FOREIGN KEY (borrower_id) REFERENCES Borrowers(borrower_id)
);