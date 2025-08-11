USE LibraryDB;
GO


SELECT b.title, a.name AS author_name, b.isbn, b.published_year
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id
WHERE b.published_year = 1997;

SELECT * FROM CurrentLoans WHERE is_overdue = 1;

SELECT b.title, a.name AS author_name, l.loan_date, l.return_date, l.returned
FROM Loans l
INNER JOIN Books b ON l.book_id = b.book_id
INNER JOIN Authors a ON b.author_id = a.author_id
INNER JOIN Borrowers br ON l.borrower_id = br.borrower_id
WHERE br.name = 'Alice Johnson';

SELECT COUNT(*) AS total_books FROM Books;

SELECT * FROM PopularBooks ORDER BY loan_count DESC;

EXEC BorrowBook @BookId = 7, @BorrowerId = 3;
EXEC ReturnBook @LoanId = 1;