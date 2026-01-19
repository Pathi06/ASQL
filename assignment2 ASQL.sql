use S1


/*
Design a UDF which returns the full age of a person from date of birth in following format: 
X years Y months Z days.

*/
CREATE FUNCTION dbo.GetFullAge (@DateOfBirth DATE)
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @Years INT, @Months INT, @Days INT;
    DECLARE @CurrentDate DATE = GETDATE();
    
    -- Calculate Years
    SET @Years = DATEDIFF(YEAR, @DateOfBirth, @CurrentDate);
    IF (DATEADD(YEAR, @Years, @DateOfBirth) > @CurrentDate)
        SET @Years = @Years - 1;
    
    -- Calculate Months
    SET @Months = DATEDIFF(MONTH, @DateOfBirth, @CurrentDate) - (@Years * 12);
    IF (DATEADD(MONTH, @Months, DATEADD(YEAR, @Years, @DateOfBirth)) > @CurrentDate)
        SET @Months = @Months - 1;
    
    -- Calculate Days
    SET @Days = DATEDIFF(DAY, DATEADD(MONTH, @Months, DATEADD(YEAR, @Years, @DateOfBirth)), @CurrentDate);
    
    -- Return formatted string
    RETURN CAST(@Years AS NVARCHAR) + ' years ' + 
           CAST(@Months AS NVARCHAR) + ' months ' + 
           CAST(@Days AS NVARCHAR) + ' days';
END;

SELECT dbo.GetFullAge('2006-06-06') AS FullAge;
