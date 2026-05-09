-- USE master

-- USE Homework
/*
CREATE TABLE Owners -- key to Cars
(
	Id INT PRIMARY KEY IDENTITY,
	CarsId INT,
	[Name] NVARCHAR(50) NOT NULL
	FOREIGN KEY (CarsId) REFERENCES Cars(Id) ON DELETE CASCADE
)

CREATE TABLE Cars -- key to Owner and CarTechicalDetails
(
	Id INT PRIMARY KEY IDENTITY,
	CarTechicalDetailsId INT UNIQUE,
	[Model] NVARCHAR(50) NOT NULL,
	Colour NVARCHAR(50) NOT NULL,
	FOREIGN KEY (CarTechicalDetailsId) REFERENCES CarTechicalDetails(Id) ON DELETE CASCADE
)

CREATE TABLE CarTechicalDetails
(
	Id INT PRIMARY KEY IDENTITY,
	SpeedKM_H INT CHECK (SpeedKM_H > 0),
	HorsePower INT CHECK (HorsePower > 0)
)

CREATE TABLE OwnershipHistory -- key to Owners and Cars
(
	Id INT IDENTITY,
	OwnerId INT,
	CarsId INT,
	PurchaseDate DATE NOT NULL,
	CONSTRAINT PK_Ownership_History PRIMARY KEY ([OwnerId],[CarsId]),
	FOREIGN KEY (OwnerId) REFERENCES Owners(Id),
	FOREIGN KEY (CarsId) REFERENCES Cars(Id)
)

INSERT INTO CarTechicalDetails (SpeedKM_H, HorsePower) VALUES
(100,3500),
(60,2400),
(70,2000),
(65,1300),
(50,1900),
(55,900),
(60,1600)

INSERT INTO Cars ([Model],Colour,CarTechicalDetailsId) VALUES
('Yaris Cross','White',6),
('Toyota Corolla','Black',5),
('Model S','Gray',7),
('Tiguan','Blue',4),
('SF90 Stradale','Red',2),
('Lamborghini Urus','Yellow',3),
('Bugatti Mistra','Navy',1)

INSERT INTO Owners ([Name],CarsId) VALUES
('Mike', 6),
('Mike', 7),
('Mary',1),
('Obama',2),
('Obama',5),
('Alexa',3),
('Alexa',4)

INSERT INTO OwnershipHistory (PurchaseDate, OwnerId, CarsId) VALUES
('2003-02-10',1,6),
('2010-10-12',2,7),
('2008-12-25',3,1),
('2004-11-28',4,2),
('2005-04-19',5,5),
('2008-08-21',6,3),
('2009-01-10',7,4)

SELECT * FROM CarTechicalDetails
SELECT * FROM Cars
SELECT * FROM Owners
SELECT * FROM OwnershipHistory

SELECT * FROM OwnershipHistory 
JOIN Owners ON OwnershipHistory.OwnerId = Owners.Id
JOIN Cars ON OwnershipHistory.CarsId = Cars.Id

SELECT * FROM Cars
JOIN CarTechicalDetails ON Cars.CarTechicalDetailsId = CarTechicalDetails.Id
*/
-- ## Aditonal Work ##

CREATE TABLE Departments -- no key
(	
	DepartmentID INT PRIMARY KEY IDENTITY,
	DepartmentName NVARCHAR(50) NOT NULL,
	DepartmentHead NVARCHAR(50) NOT NULL,
	DepartmentLocation NVARCHAR(50) NOT NULL
)

CREATE TABLE Employees -- key to Departments
(	
	EmployeeID INT PRIMARY KEY IDENTITY,
	EmployeeName NVARCHAR(50) NOT NULL,
	BirthDate DATE,
	Postition NVARCHAR(50) NOT NULL,
	DepartmentId INT,
	FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentId)
)

CREATE TABLE Projects -- key to Departments
(	
	ProjectID INT PRIMARY KEY IDENTITY,
	ProjectName NVARCHAR(50) NOT NULL,
	ProjectDate DATE NOT NULL,
	EndDate DATE,
	DepartmentId INT
	FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentId)
)

CREATE TABLE EmployeeProjects -- key to Employees and Projects
(	
	EmployeeID INT,
	ProjectID INT,
	CONSTRAINT PK_Employee_Projects PRIMARY KEY (EmployeeID,ProjectId),
	AssignmentDate Date NOT NULL
	FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
	FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID)
)

INSERT INTO Departments (DepartmentHead, DepartmentName, DepartmentLocation) VALUES
('Bazucki','Marketing','California'),
('Bezos','IT','Texas'),
('Zuckerberg','CyberSecurity','Paris'),
('Elon','Design','London')

INSERT INTO Employees (EmployeeName, BirthDate, Postition, DepartmentId) VALUES
('Kenny', '2007-04-01', 'Intern', 1),
('Penelope','2003-04-01', 'Senior', 3),
('Poppy','2005-05-10', 'Junior', 4),
('Tess','2003-12-29', 'Intern', 2),
('Alistair','1994-09-24', 'Manager', 4),
('Jade','1992-01-18', 'Manger', 1),
('Tammy','1990-12-15', 'Director', 3),
('Lewis','1980-04-04', 'Director', 2)


INSERT INTO Projects (ProjectName, ProjectDate, EndDate, DepartmentId) VALUES
('Safety Rule Imbedding', '2010-12-29', NUll, 3),
('Marketing Campaign', '2014-06-14', '2018-05-16', 1),
('Product tinkering', '2013-09-03', '2014-06-04', 4)

INSERT INTO EmployeeProjects (EmployeeID, ProjectID, AssignmentDate) VALUES
(2, 1, '2011-01-29'),
(3, 3, '2013-10-04'),
(5, 3, '2013-10-13'),
(6, 2, '2014-6-24'),
(7, 1, '2011-02-01')

SELECT * FROM Departments
SELECT * FROM Employees
SELECT * FROM Projects
SELECT * FROM EmployeeProjects

SELECT * FROM EmployeeProjects
JOIN Employees ON EmployeeProjects.EmployeeID = Employees.EmployeeID
JOIN Projects ON EmployeeProjects.ProjectID = Projects.ProjectID

SELECT * FROM Departments
JOIN Employees ON Employees.DepartmentId = Departments.DepartmentId