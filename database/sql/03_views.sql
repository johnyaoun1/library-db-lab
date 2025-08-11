USE LibraryDB;
GO

CREATE VIEW PopularBooks AS
SELECT 
    b.book_id,
    b.title,
    a.name AS author_name,
    COUNT(l.loan_id) AS loan_count
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id
LEFT JOIN Loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title, a.name
HAVING COUNT(l.loan_id) > 0;
GO


CREATE VIEW CurrentLoans AS
SELECT 
    l.loan_id,
    b.title AS book_title,
    a.name AS author_name,
    br.name AS borrower_name,
    l.loan_date,
    DATEADD(day, 14, l.loan_date) AS due_date,
    CASE WHEN DATEADD(day, 14, l.loan_date) < GETDATE() THEN 1 ELSE 0 END AS is_overdue
FROM Loans l
INNER JOIN Books b ON l.book_id = b.book_id
INNER JOIN Authors a ON b.author_id = a.author_id
INNER JOIN Borrowers br ON l.borrower_id = br.borrower_id
WHERE l.returned = 0;
GO