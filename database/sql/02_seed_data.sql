USE LibraryDB;
GO

INSERT INTO Authors (name, birth_date, country) VALUES
('George Orwell', '1903-06-25', 'United Kingdom'),
('J.K. Rowling', '1965-07-31', 'United Kingdom'),
('Gabriel García Márquez', '1927-03-06', 'Colombia'),
('Haruki Murakami', '1949-01-12', 'Japan'),
('Jane Austen', '1775-12-16', 'United Kingdom'),
('Agatha Christie', '1890-09-15', 'United Kingdom'),
('Stephen King', '1947-09-21', 'United States');

INSERT INTO Books (title, author_id, isbn, published_year) VALUES
('1984', 1, '9780451524935', 1949),
('Animal Farm', 1, '9780451526342', 1945),
('Harry Potter and the Philosopher''s Stone', 2, '9780747532699', 1997),
('Harry Potter and the Chamber of Secrets', 2, '9780747538493', 1998),
('Harry Potter and the Prisoner of Azkaban', 2, '9780747542155', 1999),
('One Hundred Years of Solitude', 3, '9780060883287', 1967),
('Norwegian Wood', 4, '9780375704024', 1987),
('Pride and Prejudice', 5, '9780141439518', 1813),
('Murder on the Orient Express', 6, '9780062693662', 1934),
('The Shining', 7, '9780307743657', 1977);

INSERT INTO Borrowers (name, email, phone) VALUES
('Alice Johnson', 'alice.johnson@email.com', '+1-555-0101'),
('Bob Smith', 'bob.smith@email.com', '+1-555-0102'),
('Carol Davis', 'carol.davis@email.com', '+1-555-0103'),
('David Wilson', 'david.wilson@email.com', '+1-555-0104'),
('Emma Brown', 'emma.brown@email.com', '+1-555-0105');

INSERT INTO Loans (book_id, borrower_id, loan_date, return_date, returned) VALUES
(1, 1, '2024-07-01', '2024-07-15', 1),
(2, 2, '2024-06-20', NULL, 0),
(3, 1, '2024-07-10', '2024-07-20', 1),
(4, 3, '2024-07-12', NULL, 0),
(5, 4, '2024-06-15', NULL, 0), 
(1, 5, '2024-07-25', NULL, 0),
(3, 2, '2024-06-10', '2024-06-25', 1),
(6, 1, '2024-07-20', NULL, 0),
(3, 4, '2024-05-01', '2024-05-15', 1); 