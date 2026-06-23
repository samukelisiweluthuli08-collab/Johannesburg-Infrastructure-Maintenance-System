CREATE DATABASE JHB_WORK ;
USE JHB_WORK;
CREATE TABLE Location(
LocationID INT PRIMARY KEY,
City VARCHAR(50),
Surbub VARCHAR(50),
StreetAddress VARCHAR(50),
PostalCode VARCHAR(50));
select* from Location;
INSERT INTO Location
VALUES
(1,"Soweto","Zola","03795 Mathembu Street","1878"),
(2,"Soweto","Protea North","922 Mdlalose Street","1818"),
(3,"Soweto","Protea North","1773 Mdlalose Street","1818"),
(4,"Johannesburg","Westdene","2 Seymour Street","2092"),
(5,"Orange Farm","Drieziek","5761 Drieziek 4","1841");
SELECT * FROM Location;
CREATE TABLE AssetType(
AssetTypeID INT PRIMARY KEY AUTO_INCREMENT,
AssetTypeName VARCHAR(50),
Asset_Description VARCHAR(50));
SELECT*FROM AssetType;
INSERT INTO AssetType
VALUES
(1,'Water Pipe','Underground municipal water pipes'),
(2,'Street Light','Public road lighting infrastructure'),
(3,'Road Surface','Tar and concrete road sections'),
(4,'Drainage System','Stormwater drainage channels'),
(5,'Traffic Light','Road traffic control systems');

CREATE TABLE Department(
DepartmentID INT PRIMARY KEY AUTO_INCREMENT ,
DepartmentName VARCHAR(50),
ContactNumber VARCHAR(50),
OfficeLocation VARCHAR(50),
Email VARCHAR(50));
 SELECT * FROM Department;
INSERT INTO Department
(DepartmentName,ContactNumber,OfficeLocation,Email)
VALUES
('Water Services','0215551001','Building A','water@municipality.gov'),
('Electrical Services','0215551002','Building B','electrical@municipality.gov'),
('Road Maintenance','0215551003','Building C','roads@municipality.gov'),
('Drainage and Sewer','0215551004','Building D','drainage@municipality.gov'),
('Traffic Control','0215551005','Building E','traffic@municipality.gov');

CREATE TABLE Citizen(
CitizenID INT PRIMARY KEY AUTO_INCREMENT,
FirstName VARCHAR(50),
LastName VARCHAR(50),
PhoneNumber VARCHAR(50),
Email VARCHAR(50),
LocationID INT,
FOREIGN KEY (LocationID) REFERENCES Location (LocationID));

SELECT* FROM Citizen;
INSERT INTO Citizen
VALUES
(1,'John','Doe','0711111111','john@gmail.com',1),
(2,'Sarah','Smith','0722222222','sarah@gmail.com',2),
(3,'Michael','Johnson','0733333333','michael@gmail.com',3),
(4,'Amanda','Williams','0744444444','amanda@gmail.com',4),
(5,'David','Brown','0755555555','david@gmail.com',5);

CREATE TABLE Assets(
AssetID INT PRIMARY KEY AUTO_INCREMENT,
AssetName VARCHAR(50),
AssetTypeID INT,
PurchaseDate TIMESTAMP,
LastMaintainanceDate TIMESTAMP,
Status VARCHAR(50),
LocationID INT,
DepartmentID INT,
FOREIGN KEY (AssetTypeID) REFERENCES AssetType(AssetTypeID),
FOREIGN KEY (LocationID) REFERENCES Location(LocationID),
FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID));

 SELECT * FROM Assets;
 INSERT INTO Assets
VALUES
(1,'Main Water Pipe ',1,CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,"Emergency Failure",1,1),
(2,'Street Light Pole',2,CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,"Operational",2,2),
(3,'Road Surface Section A',3,CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,"Under Maintainance",3,3),
(4,'Drainage Channel',4,CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,"Damaged",4,4), 
(5,'Traffic Light Unit',5,CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,"Operational",5,5);

CREATE TABLE MaintainanceRequests(
RequestID INT PRIMARY KEY AUTO_INCREMENT,
RequestDate TIMESTAMP,
MaintainanceDescription VARCHAR(50),
priorityLevel ENUM("LOW","MEDIUM","HIGH"),
CurrectStatus VARCHAR(50),
ImagePath VARCHAR(255),
CitizenID INT,
AssetID INT,
FOREIGN KEY (CitizenID) REFERENCES Citizen(CitizenID),
FOREIGN KEY (AssetID) REFERENCES Assets(AssetID));
SELECT * FROM MaintainanceRequests;



INSERT INTO MaintainanceRequests
(RequestDate,MaintainanceDescription,priorityLevel,CurrectStatus,ImagePath,CitizenID,AssetID)
VALUES
(CURRENT_TIMESTAMP,'Burst water pipe near school','HIGH','Pending','images/pipe1.jpg',1,1),
(CURRENT_TIMESTAMP,'Street light flickering at night','MEDIUM','Assigned','images/light1.jpg',2,2),
(CURRENT_TIMESTAMP,'Large pothole damaging vehicles','HIGH','In Progress','images/pothole1.jpg',3,3),
(CURRENT_TIMESTAMP,'Blocked drainage causing flooding','HIGH','Pending','images/drain1.jpg',4,4),
(CURRENT_TIMESTAMP,'Traffic light not changing colors','HIGH','Assigned','images/traffic1.jpg',5,5);

CREATE TABLE AssetRelationship(
RelationshipID INT PRIMARY KEY AUTO_INCREMENT,
ParentAssetID INT,
ChildAssetID INT,
RelationshipType VARCHAR(50),
FOREIGN KEY(ParentAssetID) REFERENCES Assets(AssetID),
FOREIGN KEY(ChildAssetID) REFERENCES Assets(AssetID) );
SELECT * FROM AssetRelationship;
INSERT INTO AssetRelationship
(ParentAssetID,ChildAssetID,RelationshipType)
VALUES
(1,3,'Water pipes installed under the road'),
(2,3,'Provides light for the cars on the road '),
(4,3,'Drainage is installed under the road'),
(5,3,'Heavy cars moves and causes traffic on the Road');

CREATE TABLE Technicians(
TechnicianID INT PRIMARY KEY AUTO_INCREMENT,
FirstName VARCHAR(50),
LastName VARCHAR(50),
SkillType VARCHAR(50),
AvailabilityStatus VARCHAR(50),
PhoneNumber VARCHAR(50),
DepartmentID INT,
FOREIGN KEY(DepartmentID) REFERENCES Department(DepartmentID));
 SELECT * FROM Technicians;
INSERT INTO Technicians
(FirstName,LastName,SkillType,
AvailabilityStatus,PhoneNumber,DepartmentID)
VALUES
('Mike','Johnson','Plumbing','Available','0733367489',1),
('Lisa','Brown','Electrical Systems','Busy','0744498526',2),
('David','Miller','Road Repairs','Available','0755042861',3),
('Emma','Wilson','Drainage Systems','Available','0762367289',4),
('Chris','Taylor','Traffic Systems','Available','0711111111',5);

CREATE TABLE RequestStatusHistory(
historyID INT PRIMARY KEY AUTO_INCREMENT,
RequestID INT,
OldStatus VARCHAR(50),
NewStatus VARCHAR(50),
changedDate TIMESTAMP,
ChangeBy VARCHAR(50),
FOREIGN KEY(RequestID) REFERENCES MaintainanceRequests(RequestID));
SELECT * FROM  RequestStatusHistory;

INSERT INTO RequestStatusHistory
(RequestID,OldStatus,NewStatus,changedDate,ChangeBy)																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																			
VALUES
(1,'In progress','Completed',CURRENT_TIMESTAMP,'System Admin'),
(2,'Assigned','In Progress',CURRENT_TIMESTAMP,'Mike Johnson'),
(3,'Waiting Material','Assigned',CURRENT_TIMESTAMP,'Mike Johnson'),
(4,'Pending','Assigned',CURRENT_TIMESTAMP,'Lisa Brown'),
(5,'Diagnosing Fault','Pending',CURRENT_TIMESTAMP,'Lisa Brown');

CREATE TABLE Repairs(
RepairDates TIMESTAMP,
CompletionsDates TIMESTAMP,
RepairStatus VARCHAR(50),
LaborCost DECIMAL(10,2),
TotalCost DECIMAL(10,2),
RequestID INT,
TechnicianID INT,
RepairID INT PRIMARY KEY AUTO_INCREMENT,
FOREIGN KEY(RequestID) REFERENCES MaintainanceRequests(RequestID),
FOREIGN KEY(TechnicianID) REFERENCES Technicians(TechnicianID));
SELECT * FROM Repairs;

INSERT INTO Repairs
(RepairDates,CompletionsDates,RepairStatus,LaborCost,
TotalCost,RequestID,TechnicianID)
VALUES
(CURRENT_TIMESTAMP,NULL,'In Progress',800,1500,1,1),
(CURRENT_TIMESTAMP,NULL,'Assigned',400,700,2,2),
(CURRENT_TIMESTAMP,NULL,'Waiting Materials',1200,2000,3,3),
(CURRENT_TIMESTAMP,NULL,'Pending',600,900,4,4),
(CURRENT_TIMESTAMP,NULL,'Diagnosing Fault',500,1100,5,5);

CREATE TABLE Assignment(
AssignmentID INT PRIMARY KEY AUTO_INCREMENT,
AssignmentDate TIMESTAMP,
TechnicianID INT,
RepairID INT,
AssetID INT,
FOREIGN KEY(TechnicianID) REFERENCES Technicians(TechnicianID),
FOREIGN KEY(RepairID) REFERENCES Repairs(RepairID),
FOREIGN KEY(AssetID) REFERENCES Assets(AssetID));
SELECT * FROM Assignment;

INSERT INTO Assignment
(AssignmentDate,TechnicianID,RepairID,AssetID)
VALUES
(CURRENT_TIMESTAMP,1,1,1),
(CURRENT_TIMESTAMP,2,2,2),
(CURRENT_TIMESTAMP,3,3,3),
(CURRENT_TIMESTAMP,4,4,4),
(CURRENT_TIMESTAMP,5,5,5);

CREATE TABLE Invetory
(itemID INT PRIMARY KEY AUTO_INCREMENT,
itemName VARCHAR(50),
Category VARCHAR(50),
CurrentStock INT,
UnitPrice DECIMAL(10,2),
ReorderLevel INT);
SELECT * FROM  Invetory;
INSERT INTO Invetory
(itemName,Category,CurrentStock,UnitPrice,ReorderLevel)
VALUES
('PVC Pipe','Plumbing',100,150.00,10),
('LED Bulb','Electrical',50,75.00,5),
('Road Tar Mix','Road Repair',200,500.00,20),
('Drainage Grate','Drainage',40,350.00,5),
('Traffic Light Sensor','Traffic Systems',15,1200.00,3);

CREATE TABLE RepairMaterial(
RepairMaterialID INT PRIMARY KEY AUTO_INCREMENT,
RepairID INT,
ItemID INT,
QuantityUsed INT ,
MaterialCost DECIMAL(10,2),
FOREIGN KEY(RepairID) REFERENCES Repairs(RepairID),
FOREIGN KEY(ItemID) REFERENCES Invetory(ItemID));
SELECT * FROM RepairMaterial;
INSERT INTO RepairMaterial
(RepairID,ItemID,QuantityUsed,MaterialCost)
VALUES
(1,1,3,450),
(2,2,2,150),
(3,3,5,2500),
(4,4,2,700),
(5,5,1,1200);
-- TESTING

SELECT
t.FirstName,
t.SkillType,
d.DepartmentName,
d.ContactNumber
FROM Technicians t
JOIN Department d
ON t.DepartmentID = d.DepartmentID;



-- TECHNICIANS AND ASSIGNED ASSETS
SELECT
a.AssetName,
t.FirstName,
t.SkillType,
r.RepairStatus
FROM Assignment ass
JOIN Assets a
ON ass.AssetID = a.AssetID
JOIN Technicians t
ON ass.TechnicianID = t.TechnicianID
JOIN Repairs r
ON ass.RepairID = r.RepairID;

SELECT
a.AssignmentID,
t.FirstName,
t.SkillType,
asss.AssetName,
r.RepairStatus,
r.LaborCost
FROM Assignment a
JOIN Technicians t
ON a.TechnicianID = t.TechnicianID
JOIN Assets asss
ON a.AssetID = asss.AssetID
JOIN Repairs r
ON a.RepairID = r.RepairID;
-- WHAT IS THE PROBLEM, WHERE IS THE PROBLEM AND WHO REPORTED IT
SELECT
Location.City,
Location.Surbub,
Location.StreetAddress,
Location.PostalCode,
Citizen.FirstName,
Citizen.PhoneNumber,
Citizen.Email,
MaintainanceRequests.RequestDate,
MaintainanceRequests.MaintainanceDescription,
MaintainanceRequests.priorityLevel,
MaintainanceRequests.CurrectStatus,
MaintainanceRequests.ImagePath
 FROM
Location  INNER JOIN Citizen  ON Citizen.LocationID = Location.LocationID
INNER JOIN MaintainanceRequests  ON MaintainanceRequests.CitizenID = Citizen.CitizenID;





-- TESTING TRIGGERS
DELIMITER //
CREATE TRIGGER trg_StatusHistory
AFTER UPDATE ON MaintainanceRequests
FOR EACH ROW
BEGIN
    IF OLD.CurrectStatus <> NEW.CurrectStatus THEN
        INSERT INTO RequestStatusHistory
        (RequestID, OldStatus, NewStatus, changedDate, ChangeBy)
        VALUES
        (NEW.RequestID,
         OLD.CurrectStatus,
         NEW.CurrectStatus,
         NOW(),
         USER());
    END IF;
END //
DELIMITER ;


UPDATE MaintainanceRequests
SET CurrectStatus = 'Completed'
WHERE RequestID = 1;

SELECT * FROM RequestStatusHistory;
DELIMITER //

CREATE TRIGGER trg_UpdateAssetStatus
AFTER UPDATE ON Repairs
FOR EACH ROW
BEGIN
    IF NEW.RepairStatus = 'Completed' THEN

        UPDATE Assets
        SET Status = 'Operational',
            LastMaintainanceDate = NEW.CompletionsDates

        WHERE AssetID =
        (
            SELECT AssetID
            FROM MaintainanceRequests
            WHERE RequestID = NEW.RequestID
            LIMIT 1
        );

    END IF;
END //

DELIMITER ;

UPDATE Repairs
SET RepairStatus = 'Completed',
    CompletionsDates = NOW()
WHERE RepairID = 1;

SELECT AssetID, Status, LastMaintainanceDate
FROM Assets
WHERE AssetID = 1;

DELIMITER //

CREATE PROCEDURE sp_CreateMaintenanceRequest(
    IN p_CitizenID INT,
    IN p_AssetID INT,
    IN p_Description VARCHAR(50),
    IN p_PriorityLevel VARCHAR(50),
    IN p_ImagePath VARCHAR(255)
)


BEGIN
    INSERT INTO MaintainanceRequests
    (   RequestDate,
        MaintainanceDescription,
        priorityLevel,
        CurrectStatus,
        ImagePath,
        CitizenID,
        AssetID)
    VALUES(   NOW(),
        p_Description,
        p_PriorityLevel,
        'Pending',
        p_ImagePath,
        p_CitizenID,
        p_AssetID);
    SELECT LAST_INSERT_ID() AS NewRequestID;
END //
DELIMITER ;
CALL sp_CreateMaintenanceRequest
(
    1,
    1,
    'Water leak near park',
    'HIGH',
    'images/test.jpg'
);
SELECT * FROM MaintainanceRequests;

DELIMITER //

DELIMITER //

CREATE PROCEDURE sp_AssignTechnician(
    IN p_RequestID INT,
    IN p_TechnicianID INT
)
BEGIN

    DECLARE v_AssetID INT;
    DECLARE v_RepairID INT;

    START TRANSACTION;

    SELECT AssetID
    INTO v_AssetID
    FROM MaintainanceRequests
    WHERE RequestID = p_RequestID;

    UPDATE MaintainanceRequests
    SET CurrectStatus = 'Assigned'
    WHERE RequestID = p_RequestID;

    INSERT INTO Repairs(
        RepairDates,
        RepairStatus,
        RequestID,
        TechnicianID
    )
    VALUES(
        NOW(),
        'In Progress',
        p_RequestID,
        p_TechnicianID
    );

    SET v_RepairID = LAST_INSERT_ID();

    INSERT INTO Assignment(
        AssignmentDate,
        TechnicianID,
        RepairID,
        AssetID
    )
    VALUES(
        NOW(),
        p_TechnicianID,
        v_RepairID,
        v_AssetID
    );

    UPDATE Technicians
    SET AvailabilityStatus = 'Busy'
    WHERE TechnicianID = p_TechnicianID;

    COMMIT;

END //

DELIMITER ;
SHOW PROCEDURE STATUS
WHERE Name = 'sp_AssignTechnician';
CALL sp_AssignTechnician(4,1);
SELECT RequestID, CurrectStatus
FROM MaintainanceRequests
WHERE RequestID = 4;

SELECT RequestID, CurrectStatus
FROM MaintainanceRequests
WHERE RequestID = 4;
SELECT TechnicianID, AvailabilityStatus
FROM Technicians
WHERE TechnicianID = 1;
SELECT * FROM Repairs;
SHOW TRIGGERS;