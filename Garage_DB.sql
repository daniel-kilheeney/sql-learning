--GarageDB: car parts inventory practice (ITS-201, Topic 2)
--Covers: CREATE TABLE, INSERT, UPDATE, views, ALTER VIEW, stored procedure
--Data based on real parts from some of my own car repairs (Passat, Swift, Aristo, E90). Prices approximate.


--Create the database--
CREATE DATABASE GarageDB
GO

--Change to the new DB--
USE GarageDB


--Create CarParts Table--
CREATE Table CarParts(
PartID int PRIMARY KEY,
PartName varchar (50),
CarModel varchar (50),
Price Money)


--Insert Values--
INSERT INTO CarParts 
VALUES
(1,'HandBrake Motor','Passat',49.99),
(2,'Maf Sensor','Passat',89.99),
(3,'Exhaust Manifold','Passat',109.99),
(4,'Front Bumper','Passat',60.00),
(5,'Front Grille','Passat',30.00),
(6,'Cat Converter','Swift' ,290.00),
(7,'Rocker Cover Gasket kit','Swift' , 80.00),
(8,'Fuel Hose','Aristo',20.00),
(9,'BodyKit','Aristo',500.00),
(10,'rear suspension kit','E90',450.00),
(11,'Vac Pump Rebuild Kit','Passat',35.00),
(12,'Handbrake Shoes','E90',30.00),
(13,'Exhaust Studs','Swift' ,90.00);


--UPDATE Statement--
UPDATE CarParts
SET Price = 48.49 
WHERE PartID=1

--Creating Views--
GO
CREATE VIEW vw_ExpensiveParts AS
SELECT * FROM CarParts 
WHERE Price >100
GO


GO
CREATE VIEW vw_CheapParts AS
SELECT * FROM CarParts 
WHERE Price <100
GO

--Altering a View--
GO
ALTER VIEW vw_ExpensiveParts AS
SELECT * FROM CarParts 
WHERE Price >100
GO



--Query the Views--
SELECT * FROM vw_ExpensiveParts

SELECT * FROM vw_CheapParts



--Create a stored procedure--
GO
CREATE  Procedure GetByCarModel
@CarModel varchar (50)
AS SELECT * FROM CarParts
WHERE CarModel =@CarModel
GO


--EXECUTE the stored procedure--
EXEC GetByCarModel 'Swift'



--SELECT ALL from the table--
SELECT * FROM CarParts