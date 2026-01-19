use S1

/*
Design a UDF which takes a string and a delimiter as input, splits that string from delimiter and returns a table
containing PartId, Position, StringPart, PartLength, UpperCaseCount, LowerCaseCount, DigitsCount, SpacesCount, SymbolsCount as result.
*/


CREATE FUNCTION dbo.SplitStringWithMetrics 
(
    @InputString NVARCHAR(MAX), 
    @Delimiter CHAR(1)
)
RETURNS @Result TABLE 
(
    PartId INT IDENTITY(1,1),
    Position INT,
    StringPart NVARCHAR(MAX),
    PartLength INT,
    UpperCaseCount INT,
    LowerCaseCount INT,
    DigitsCount INT,
    SpacesCount INT,
    SymbolsCount INT
)
AS
BEGIN
    DECLARE @Pos INT = 1, @Index INT = 1, @Part NVARCHAR(MAX);
    WHILE CHARINDEX(@Delimiter, @InputString) > 0
    BEGIN
        SET @Part = LEFT(@InputString, CHARINDEX(@Delimiter, @InputString) - 1);
        INSERT INTO @Result (Position, StringPart, PartLength, UpperCaseCount, LowerCaseCount, DigitsCount, SpacesCount, SymbolsCount)
        SELECT 
            @Index,
            @Part,
            LEN(@Part),
            LEN(@Part) - LEN(REPLACE(@Part, '[A-Z]', '')),
            LEN(@Part) - LEN(REPLACE(@Part, '[a-z]', '')),
            LEN(@Part) - LEN(REPLACE(@Part, '[0-9]', '')),
            LEN(@Part) - LEN(REPLACE(@Part, ' ', '')),
            LEN(@Part) - LEN(REPLACE(@Part, '[^A-Za-z0-9 ]', ''));
        
        SET @InputString = STUFF(@InputString, 1, CHARINDEX(@Delimiter, @InputString), '');
        SET @Index = @Index + 1;
    END;
    
    -- Insert the last part
    IF LEN(@InputString) > 0
    BEGIN
        INSERT INTO @Result (Position, StringPart, PartLength, UpperCaseCount, LowerCaseCount, DigitsCount, SpacesCount, SymbolsCount)
        SELECT 
            @Index,
            @InputString,
            LEN(@InputString),
            LEN(@InputString) - LEN(REPLACE(@InputString, '[A-Z]', '')),
            LEN(@InputString) - LEN(REPLACE(@InputString, '[a-z]', '')),
            LEN(@InputString) - LEN(REPLACE(@InputString, '[0-9]', '')),
            LEN(@InputString) - LEN(REPLACE(@InputString, ' ', '')),
            LEN(@InputString) - LEN(REPLACE(@InputString, '[^A-Za-z0-9 ]', ''));
    END;
    
    RETURN;
END;

SELECT * FROM dbo.SplitStringWithMetrics('Hello123,World! How are you?', ',');
