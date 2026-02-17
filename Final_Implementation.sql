CREATE DATABASE DBMS_PROJECT;
SHOW  DATABASES;
USE DBMS_PROJECT;


CREATE TABLE Plant(
	PlantID smallint unsigned Primary Key,
    PlantName varchar(50) Not Null,
    PlantLocation varchar(50) Not Null,
    OperationStatus varchar(50) Not Null
);

insert into Plant
values
(100, "Sagali", "Texas", "Mining"),
(200, "Tema", "Atlanta", "Refinery"),
(300, "Mashda", "New York", "Cannary"),
(400, "Segal", "Washington", "Mixer"),
(500, "Pinto", "Pensacola", "Grinder");


CREATE TABLE Customer(
	CustomerID smallint unsigned Primary Key,
	CustomerName varchar(50) Not Null,
	PhoneNumber VARCHAR(10) NOT NULL,
    CHECK (
        LENGTH(PhoneNumber) = 10 AND
        PhoneNumber LIKE '0%' AND
        PhoneNumber NOT LIKE '%[^0-9]%' 
    ),
    Email varchar(50)
);

insert into Customer
values
(221, "Ratish Prakash", "0245678610", "ratish@gmail.com"),
(222, "Raman Krishna", "0255678610", "raman@gmail.com"),
(223, "Keeks Lady", "0245670610", "keeks@gmail.com"),
(224, "Christopher Anasah", "0545678610", "chris@gmail.com"),
(225, "Felix Addae", "0245678230", "felix@gmail.com");


CREATE TABLE Employee(
	EmployeeID smallint unsigned Primary key,
    FullName varchar(50) Not Null,
    Salary decimal(10,2),
    PlantID smallint unsigned,
	PhoneNumber VARCHAR(10) NOT NULL,
    CHECK (
        LENGTH(PhoneNumber) = 10 AND
        PhoneNumber LIKE '0%' AND
        PhoneNumber NOT LIKE '%[^0-9]%' 
    ), 
    Foreign key (PlantID) references Plant(PlantID) ON DELETE SET  NULL ON update SET Null
);

Insert into Employee
values
(111, "Patrick Ansah", 2003, 100, '0245678678'),
(112, "Felicia Amana", 4506, 200, '0255678678'),
(113, "Davis Asoma", 4587, 100, '0245678678'),
(114, "Gideon Bright", 7892, 400, '0245678678'),
(115, "Jeff Abban", 6902.34, 300, '0555678678'),
(116, "John Andai", 5670.43, 500, '0675678678'),
(117, "Wendy Eshun", 6792.33, 400, '0255678600'),
(118, "Cecilia Ackon", 5612.88, 300, '0245678654');


CREATE TABLE Supervisor(
	EmployeeID smallint unsigned Primary Key,
    NumberOfEmployee int Not Null,
    Category varchar(50) Not Null,
    Foreign key (EmployeeID) references Employee(EmployeeID) ON DELETE cascade ON update cascade
);
insert into Supervisor
values
(111, 40, "Senior"),
(112, 60, "Supretendent"),
(114, 34, "Junior"),
(116, 78, "Senior"),
(118, 30, "Officer");

CREATE TABLE Truck(
	TruckID smallint unsigned  auto_increment Primary Key,
    TruckName varchar(50) Not Null,
    TruckStatus varchar(50) Not Null,
    Model varchar(50) Not Null,
    EmployeeID smallint unsigned unique not null,
    foreign key(EmployeeID) references Employee(EmployeeID) on delete cascade on update cascade 
);

insert into Truck ( TruckName,TruckStatus,Model,EmployeeID)
values
("Toyota", "Active", "Corrolla", 111),
("Benz", "Active", "A-300", 118),
("Benz", "Active", "Sprinter", 112),
("Ram", "Repair", "C-Class", 116),
("Pigeout", "Faulty", "Apotro", 114);

CREATE table Inventory (
	ItemID smallint unsigned auto_increment primary Key,
    StockQty int Not Null,
    ShelfNumber char(3) Not Null,
    ItemType varchar(50) Not Null
);

insert into Inventory ( StockQty,ShelfNumber,ItemType)
values
(102, "AAA", "Raw Materials"),
(349, "AAC", "Detergent"),
(40, "BCD", "Finished Products"),
(600, "ZSA", "Plant Parts"),
(20, "AXC", "Car Parts");


CREATE TABLE Supplier(
	SupplierID smallint unsigned Primary Key,
    SupplierName varchar(50) Not Null,
	PhoneNumber VARCHAR(10) NOT NULL,
    CHECK (
        LENGTH(PhoneNumber) = 10 AND
        PhoneNumber LIKE '0%' AND
        PhoneNumber NOT LIKE '%[^0-9]%' 
    ),
    Location varchar(50) Not Null
);
insert into Supplier
value
(610, "Sophia Aswaorth", "0542760273", "Florida"),
(611, "Grace Bryant", "0542760265", "Pensylvania"),
(612, "Evette Walker", "0542760323", "North Carolina"),
(613, "Harry Lui", "0542760453", "Texas"),
(614, "Keiva Slim", "0545660273", "Dallas");


CREATE TABLE Material(
	MaterialID smallint unsigned,
    ExpiryDate Date Not Null,
    MaterialName varchar(50) Not Null,
    SupplierID smallint unsigned Not Null,
    ItemID smallint unsigned,
    foreign key (SupplierID) references Supplier(SupplierID) On update cascade on delete cascade,
    foreign key (ItemID) references Inventory(ItemID) On update cascade on delete cascade,
    primary key (ItemID, MaterialID)
);
insert into material
value
(101, "2025-09-12", "Sugar", 610, 1),
(102, "2026-09-12", "Flour", 612, 3),
(103, "2025-12-12", "Oil", 610, 5),
(104, "2025-04-16", "Greese", 610, 1),
(105, "2025-11-02", "Water", 610, 2);

CREATE Table MaterialPlant(
	ItemID smallint unsigned,
    MaterialID smallint unsigned,
	PlantID smallint unsigned,
    primary key(PlantID, ItemID, MaterialID),
    foreign key (PlantID) references Plant(PlantID) on delete restrict on update restrict,
    foreign key (ItemID, MaterialID) references Material(ItemID, MaterialID) on delete restrict on update restrict
);

insert into materialplant
values
(1, 101, 100),
(2, 105, 300),
(3, 102, 200),
(1, 104, 200),
(1, 101,500);

CREATE TABLE Product(
	ProductID smallint unsigned,
	ItemID smallint unsigned,
    Price decimal(20,2) not Null,
    ProductName varchar(50) Not Null,
    TruckID smallint unsigned,
    PlantID smallint unsigned,
	primary key (ItemID, ProductID),
    foreign key (TruckID) references Truck(TruckID) on delete restrict on update restrict,
    foreign key (PlantID) references Plant(PlantID) on delete cascade on update cascade
);


insert into product
value
(10, 1, 300.11, "Washing Machine", 1, 100),
(20, 3, 400.56, "Biscuit", 3, 200),
(30, 5, 800.00, "Zinc cover", 2, 300),
(40, 1, 567.45, "Paint", 2, 400),
(50, 2, 123.12, "Oil Machine", 5, 500);


CREATE TABLE ProductMaterial(
	ProductID smallint unsigned,
	ItemID smallint unsigned,
    MaterialID smallint unsigned,
    primary key(ItemID, MaterialID, ProductID),
    foreign key (ItemID, MaterialID) references Material(ItemID, MaterialID) on delete restrict on update restrict,
    foreign key (ItemID, ProductID) references Product(ItemID, ProductID) on delete restrict on update restrict
);


insert into ProductMaterial
value
(10,1,101),
(20,3,102),
(30,5,103),
(40,1,104),
(50,2,105);


CREATE TABLE `Order` (
	OrderID smallint unsigned,
    OrderDate Date,
    DeliveryAddress varchar(150) Not Null,
	ItemID smallint unsigned,
    ProductID smallint unsigned,
    CustomerID smallint unsigned,
    Primary key( OrderID, ItemID, ProductID, CustomerID),    
    Foreign Key (ItemID, ProductID) references Product(ItemID, ProductID) on delete cascade on update cascade,
    Foreign key (CustomerID) references Customer(CustomerID) on delete cascade on update cascade
);

insert into `Order`
value
(711, "2020-12-10", "10300 Pensacola 52321 Fl", 1, 10, 221),
(712, "2020-04-20", "10300 Pensacola 52321 Fl", 3, 20, 222),
(713, "2025-12-10", "10300 Texas 52321 TX", 5, 30, 223),
(714, "2011-12-20", "2034 Amari 52321 WA", 1, 40, 224),
(715, "2022-06-14", "359 England 52321 CA", 2, 50, 225);






