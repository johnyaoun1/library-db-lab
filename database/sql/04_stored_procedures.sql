USE LibraryDB;
GO

CREATE PROCEDURE BorrowBook
    @BookId INT,
    @BorrowerId INT,
    @LoanDate DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    IF @LoanDate IS NULL
        SET @LoanDate = GETDATE();
    
    IF NOT EXISTS (SELECT 1 FROM Books WHERE book_id = @BookId)
    BEGIN
        RAISERROR('Book does not exist', 16, 1);
        RETURN;
    END
    
    IF NOT EXISTS (SELECT 1 FROM Borrowers WHERE borrower_id = @BorrowerId)
    BEGIN
        RAISERROR('Borrower does not exist', 16, 1);
        RETURN;
    END
    
    IF EXISTS (
        SELECT 1 FROM Loans 
        WHERE book_id = @BookId AND returned = 0
    )
    BEGIN
        RAISERROR('Book is already borrowed and not returned', 16, 1);
        RETURN;
    END
    
    INSERT INTO Loans (book_id, borrower_id, loan_date, returned)
    VALUES (@BookId, @BorrowerId, @LoanDate, 0);
    
    SELECT 'Book borrowed successfully' AS Message, SCOPE_IDENTITY() AS LoanId;
END;
GO

CREATE PROCEDURE ReturnBook
    @LoanId INT,
    @ReturnDate DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    IF @ReturnDate IS NULL
        SET @ReturnDate = GETDATE();
    
    IF NOT EXISTS (
        SELECT 1 FROM Loans 
        WHERE loan_id = @LoanId AND returned = 0
    )
    BEGIN
        RAISERROR('Invalid loan ID or book already returned', 16, 1);
        RETURN;
    END
    
    UPDATE Loans 
    SET return_date = @ReturnDate, returned = 1
    WHERE loan_id = @LoanId;
    
    SELECT 'Book returned successfully' AS Message;
END;
GO