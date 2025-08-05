
CREATE TABLE Authors (
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birth_date DATE,
    country VARCHAR(50)
);

CREATE TABLE Books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INTEGER REFERENCES Authors(author_id),
    isbn VARCHAR(20) UNIQUE,
    published_year INTEGER
);

CREATE TABLE Borrowers (
    borrower_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

CREATE TABLE Loans (
    loan_id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES Books(book_id),
    borrower_id INTEGER REFERENCES Borrowers(borrower_id),
    loan_date DATE NOT NULL,
    return_date DATE NOT NULL,
    returned BOOLEAN DEFAULT FALSE
);