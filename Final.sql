
CREATE DATABASE CarWorkshop

ON PRIMARY
(
    NAME = CarWorkshop_Primary,
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\CarWorkshop.mdf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
),

FILEGROUP FG_CarWorkshop
(
    NAME = CarWorkshop_Secondary,
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\CarWorkshop_Secondary.ndf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
)

LOG ON
(
    NAME = CarWorkshop_Log1,
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\CarWorkshop_Log1.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
),
(
    NAME = CarWorkshop_Log2,
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\CarWorkshop_Log2.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
);


 


-- Car Workshop & Maintenance System

USE CarWorkshop;


-- 1. Customers

CREATE TABLE Customers
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    middle_name NVARCHAR(50) NOT NULL
        CONSTRAINT DF_Customers_MiddleName DEFAULT ('N/A'),
    last_name NVARCHAR(50) NOT NULL,
    [address] NVARCHAR(100) NOT NULL
        CONSTRAINT DF_Customers_Address DEFAULT ('N/A'),
    email NVARCHAR(50) UNIQUE NOT NULL
);


-- 2. CustomerPhones

CREATE TABLE CustomerPhones
(
    customer_id INT NOT NULL,
    phone_number NVARCHAR(20) NOT NULL,

    CONSTRAINT PK_CustomerPhones
        PRIMARY KEY (customer_id, phone_number),
    CONSTRAINT FK_CustomerPhones_Customers
        FOREIGN KEY (customer_id)
        REFERENCES Customers(id),
    CONSTRAINT UQ_CustomerPhones_PhoneNumber
        UNIQUE (phone_number)
);


-- 3. Cars

CREATE TABLE Cars
(
    id INT IDENTITY(1,1) PRIMARY KEY ,
    plate_number NVARCHAR(10) NOT NULL,
    brand_name NVARCHAR(20) NOT NULL,
    [model] NVARCHAR(40) DEFAULT ('N/A'),
    customer_id INT NOT NULL,

    CONSTRAINT UQ_Cars_PlateNumber
        UNIQUE (plate_number),
    CONSTRAINT FK_Cars_Customers
        FOREIGN KEY (customer_id)
        REFERENCES Customers(id)
);


-- 4. Mechanics

CREATE TABLE Mechanics
(
    id INT IDENTITY(1,1) PRIMARY KEY ,
    [name] NVARCHAR(50) NOT NULL,
    specialization NVARCHAR(50) ,
    date_of_birth DATE ,
    date_of_join DATE NOT NULL
        CONSTRAINT DF_Mechanics_DateOfJoin DEFAULT GETDATE(),
    salary DECIMAL(8,2) NOT NULL,
    CONSTRAINT CK_Mechanics_Salary
        CHECK (salary > 0)
);


-- 5. Mechanic_Phones

CREATE TABLE MechanicPhones
(
    mechanic_id INT NOT NULL,
    phone_number NVARCHAR(20) NOT NULL,

    CONSTRAINT PK_Mechanic_Phones
        PRIMARY KEY (mechanic_id, phone_number),

    CONSTRAINT FK_MechanicPhones_Mechanics
        FOREIGN KEY (mechanic_id)
        REFERENCES Mechanics(id),

    CONSTRAINT UQ_MechanicPhones_Phone
        UNIQUE (phone_number)
);


-- 6. Services

CREATE TABLE "Services" (
    id INT IDENTITY(1,1) PRIMARY KEY,
    [service_name] NVARCHAR(50) NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,
    estimated_duration INT ,

    CONSTRAINT CK_Services_Price
        CHECK (unit_price > 0),
    
    CONSTRAINT CK_Services_Duration
        CHECK (estimated_duration > 0)
);


--7. parts
CREATE TABLE Parts (
    id INT IDENTITY(1,1) PRIMARY KEY,
    part_name NVARCHAR(50) NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,
    stock_quantity INT NOT NULL,

    CONSTRAINT CK_Parts_UnitPrice
        CHECK (unit_price > 0),
    CONSTRAINT CK_Parts_StockQuantity
        CHECK (stock_quantity >= 0)
);

-- 8. Invoice

CREATE TABLE Invoices
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    car_id INT NOT NULL,

    invoice_date DATETIME NOT NULL
        CONSTRAINT DF_Invoice_Date DEFAULT GETDATE(),

    CONSTRAINT FK_Invoice_Cars
        FOREIGN KEY (car_id)
        REFERENCES Cars(id)
);


-- 9. Invoice_Services

CREATE TABLE InvoiceServices
(
    invoice_id INT NOT NULL,
    service_id INT NOT NULL,
    mechanic_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,

    CONSTRAINT PK_Invoice_Services
        PRIMARY KEY (invoice_id, service_id),
    CONSTRAINT FK_InvoiceServices_Invoice
        FOREIGN KEY (invoice_id)
        REFERENCES Invoices(id),
    CONSTRAINT FK_InvoiceServices_Services
        FOREIGN KEY (service_id)
        REFERENCES Services(id),
    CONSTRAINT FK_InvoiceServices_Mechanics
        FOREIGN KEY (mechanic_id)
        REFERENCES Mechanics(id),

    CONSTRAINT CK_InvoiceServices_Quantity
        CHECK (quantity >= 1),
    CONSTRAINT CK_InvoiceServices_UnitPrice
        CHECK (unit_price > 0)
);


-- 10. Invoice_Parts

CREATE TABLE InvoiceParts
(
    invoice_id INT NOT NULL,
    part_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,

    CONSTRAINT PK_Invoice_Parts
        PRIMARY KEY (invoice_id, part_id),
    CONSTRAINT FK_InvoiceParts_Invoice
        FOREIGN KEY (invoice_id)
        REFERENCES Invoices(id),
    CONSTRAINT FK_InvoiceParts_Parts
        FOREIGN KEY (part_id)
        REFERENCES Parts(id),
    CONSTRAINT CK_InvoiceParts_Quantity
        CHECK (quantity >= 1),
    CONSTRAINT CK_InvoiceParts_UnitPrice
        CHECK (unit_price > 0)
);


INSERT INTO Customers (first_name,middle_name,last_name,[address],email)
VALUES 
('nour','ahmed','ehab','new cairo-12th street','nour@gmail.com'),
('mohab',DEFAULT,'omar',DEFAULT,'mohab12@gmail.com'),
('nadeen','mohammed','youssef','maadi-9th street','nadeen@gmail.com'),
('mariam','ahmed','ali',DEFAULT,'mariam45@gmail.com'),
('ahmed','kamal','abdelghany','sheikh zayed','ahmed49@gmail.com');

INSERT INTO CustomerPhones (customer_id, phone_number)
VALUES
(1, '01012345678'),
(1, '01112347608'),
(2, '01212345678'),
(3, '01512345678'),
(4, '01155278902'),
(5, '01523007865');

INSERT INTO Cars (plate_number,brand_name,[model],customer_id)
VALUES 
('7ABC123','Mercedes-Benz','A-Class',1),
('ABD-1234','Hyundai',DEFAULT,2),
('EFC-1244','Audi','A5',3),
('KBR D12','BMW',DEFAULT,4),
('AB 12345','Skoda','Octavia',5);

INSERT INTO Mechanics ([name], specialization, date_of_birth, date_of_join, salary)
VALUES 
('omar', 'Engine Mechanic', '19920810', '20140712',22000),
('kareem', 'Auto Electrician & Diagnostics', '19900605', '20161124', 20000),
('saif', 'Suspension, Steering & Brakes Specialist', '19951013', '20170203', 25000),
('ali', 'Transmission Specialist', '19951230', '20210127', 21000),
('mahmoud', 'Auto AC & Cooling Technician', '19970901', '20240605', 18000);

INSERT INTO MechanicPhones (mechanic_id, phone_number)
VALUES
(1, '01112345678'),
(2, '01212780608'),
(3, '01535000678'),
(4, '01185278912'),
(5, '01024367865');

INSERT INTO Services (service_name, unit_price, estimated_duration)
VALUES
('Engine oil and filter change', 400, 45),
('Battery testing and replacement', 2000, 30),
('Wheel alignment and tire balancing', 500, 45),
('Transmission fluid and filter flush/change', 1000, NULL),
('AC leak detection and hose/seal repair', 2500, NULL);

INSERT INTO Parts (part_name,unit_price,stock_quantity)
VALUES
('Motor oil',700,15),
('12V car battery',1000,20),
('Wheel balancing weights',300,17),
('ATF/DSG fluid',800,5),
('Rubber O-rings',1500,2);

INSERT INTO Invoices (car_id, invoice_date)
VALUES
(1, '20260520'),
(2, '20260522'),
(3, '20260528'),
(4, '20260601'),
(5, '20260602');

INSERT INTO InvoiceServices (invoice_id,service_id,mechanic_id,quantity,unit_price)
VALUES 
(1,1,1,3,400),
(2,2,2,1,2000),
(3,3,3,2,500),
(4,4,4,1,1000),
(5,5,5,1,2500);

INSERT INTO InvoiceParts (invoice_id,part_id,quantity,unit_price)
VALUES 
(1,1,2,700),
(2,2,1,1000),
(3,3,2,300),
(4,4,1,800),
(5,5,2,1500);
