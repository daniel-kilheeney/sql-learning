
--Create a Table--

CREATE TABLE CUSTOMER
(
CustomerID INTEGER   NOT NULL,
FirstName VarChar (15),
LastName VarChar (20) NOT NULL,
Street VarChar (25),
City VarChar(20),
[State] Char(2),
ZipCode INTEGER,
Phone CHAR(13)
)

--Rename Table--
EXEC sp_rename 'Customer', 'Customers';


--Use ALTER TABLE to add a new column--
ALTER TABLE Customers ADD
MobilePhone varchar (15) NULL

--Use ALTER to remove a column--
ALTER TABLE Customers
DROP COLUMN MobilePhone

--Use ALTER TABLE to remove the primary key constraint
ALTER TABLE Customers
DROP CONSTRAINT PK_Customers

--Use DROP TABLE to delete a table--
DROP TABLE (write table name) 