create database SmartWMS
use SmartWMS

-- Admin/Citizen Table
create table AppUser
(
UserID int primary key,
Name varchar(50),
Role varchar(50), --admin, citizen
ContactNo varchar(20),
Email varchar(50)
)

insert into AppUser
values
(57,'Rita Akhter','Admin','01796195673','rita@gmail.com'),
(59,'Labiba Rahman Nadi','Admin','01572036942','nadi@gmail.com'),
(60,'Md Hasanul Mobin','Admin','01783714164','mobin@gmail.com'),
(56,'Shirin Akhter','Citizen','01987456101','shirin@gmail.com'),
(58,'Jannatun Naeem Mona','Citizen','01433344145','mona@gmail.com'),
(61,'Zakeria Abrar','Citizen','01897708376','abrar@gmail.com'),
(62,'Md. Fataharul Islam','Citizen','01367923010','saeed@gmail.com'),
(63,'Farhana Tahsin Bonny','Citizen','01551768900','bonny@gmail.com'),
(64,'Samia Anjum','Citizen','01759335712','nidhi@gmail.com'),
(65,'Md. Jubair Bin Hasan','Citizen','01834792908','jubair@gmail.com')

-- Driver Table
create table Driver 
(
DriverID int primary key,
Name varchar(50),
AdminID int,
LicenseNo varchar(50),
ContactNo varchar(20),
foreign key (AdminID) references AppUser(UserID)
)

insert into Driver
values
(170,'Sadiya Akter Seba',60,'DHA-TR-2025-01524','016744882903'),
(171,'Sadia Yesmin',60,'DHA-TR-2024-08963','01865-964988'),
(172,'Md. Naziz Al Sayem',57,'CHT-TR-2023-17452','01991967229'),
(173,'Nafisa Tabassum Maria',57,'DHA-TR-2025-03219','01626605619'),
(174,'Tamim  Hasan Likhon',59,'SYT-TR-2022-20847','01834792908'),
(175,'S. M. Fahim Mahmud',57,'DHA-TR-2025-09012','01896314787'),
(176,'Md. Shakil Ahmed',60,'SYT-TR-2023-06138','01903946778'),
(177,'Naimur Rahman Himel',59,'DHA-TR-2024-14579','01727861416'),
(178,'Md. Mokarram Ahmed',57,'CHT-TR-2025-11840','01711583644'),
(179,'Arnob Richard Rozario',60,'DHA-TR-2021-23956','01918062161')



-- Truck Table
create table Truck (
TruckID int primary key,
PlateNumber varchar(100),
Capacity decimal(4,2) -- in tons
) 

insert into Truck
values
(200,'DHAKA-METRO-U-34-4821',5.00),
(201,'CHITTAGONG-U-47-0098',7.00),
(202,'SYLHET-U-12-7315',10.0),
(203,'KHULNA-U-61-2240',5.00),
(204,'BARISAL-U-25-9157',7.00),
(205,'RANGPUR-U-38-4023',10.0),
(206,'COMILLA-U-19-6602',6.00),
(207,'JASHORE-U-43-1579',5.00),
(208,'MYMENSINGH-U-55-3046',8.00),
(209,'NOAKHALI-U-29-8704',9.00)

-- Schedule Table (DriverID + TruckID)
create table Schedule 
(
DriverID int,
TruckID int,
CollectionDate date,
CollectionTime time,
primary key (DriverID, TruckID),
foreign key (DriverID) references Driver(DriverID),
foreign key (TruckID) references Truck(TruckID)
)

insert into Schedule
values

(170,200,'2025-10-10','11:30:45'),
(171,201,'2025-10-9','10:00:00'),
(172,202,'2025-10-1','9:30:00'),
(173,203,'2025-10-8','11:45:45'),
(174,204,'2025-10-7','8:30:00'),
(176,205,'2025-10-6','02:30:00'),
(176,206,'2025-10-5','01:00:00'),
(177,207,'2025-10-4','11:00:00'),
(178,208,'2025-10-3','04:30:00'),
(178,206,'2025-10-2','12:30:55')

-- Disposal Site Table
create table DisposalSite (
    SiteID int primary key,
    Name varchar(50),
    SiteLocation varchar(100)
);

insert into DisposalSite
values
(300,'Wari Dump Yard','Wari Industrial Zone'),
(301,'Uttara Dump Yard','Uttara Industrial area'),
(302,'Mirpur Dump Yard','Mirpur Industrial zone'),
(303,'Banani Dump Yard','Banani area'),
(304,'Dhanmondi Dump Yard','Dhanmondi Industrial area'),
(305,'Mohammadpur Dump Yard','Mohammadpur Industrial area'),
(306,'Motijheel Dump Yard','Motijheel Industrial zone'),
(307,'Gulshan Dump Yard','Gulshan Industrial area'),
(308,'Pallabi Dump Yard','Pallabi Industrial area'),
(309,'Badda Dump Yard','Badda Industrial area')

-- Location Table
create table Location 
(
LocationID int primary key,
SiteID int,
AreaName varchar(50),
Coordinates varchar(50),
foreign key (SiteID) references DisposalSite(SiteID)
)

insert into location 
values
(400,300,'Wari', '23.8200,90.4200'),
(401,302,'Agargaon', '23.7775,90.4018'),
(402,303,'Banani', '23.7925,90.4072'),
(403,302,'Mirpur', '23.8130,90.3668'),
(404,302,'Farmgate', '23.8205,90.3620'),
(405,304,'Dhanmondi', '23.7465,90.3760'),
(406,305,'Mohammadpur', '23.7622,90.3650'),
(407,306,'Motijheel', '23.7296,90.4106'),
(408,307,'Gulshan', '23.7920,90.4225'),
(409,302,'Gulisthan', '23.8700,90.3850')

-- Waste Bin Table
create table WasteBin 
(
BinID int primary key,
LocationID int,
Status varchar(50),
foreign key (LocationID) references Location(LocationID)
)

insert into WasteBin
values
(500,400,'Active'),
(501,400,'Active'),
(502,400,'Under Maintenance'),
(503,401,'Inactive'),
(504,402,'Active'),
(505,402,'Active'),
(506,403,'Under Maintenance'),
(507,403,'Inactive'),
(508,403,'Active'),
(509,404,'Active')

-- Waste Request Table 
create table WasteRequest 
(
UserID int,
BinID int,
Status varchar(50),
RequestDate date,
primary key (UserID, BinID),
foreign key (UserID) references AppUser(UserID),
foreign key (BinID) references WasteBin(BinID)
)

insert into WasteRequest
values
(56,500,'Completed','2025-10-1'),
(56,501,'In Progress','2025-10-1'),
(58,502,'Completed','2025-10-2'),
(61,503,'Completed','2025-10-2'),
(62,504,'Completed','2025-10-3'),
(63,505,'In Progress','2025-10-4'),
(63,506,'Completed','2025-10-5'),
(64,507,'In Progress','2025-10-6'),
(65,508,'Completed','2025-10-7'),
(65,509,'Completed','2025-10-8')

-- Complaint Table 
create table Complaint 
(
ComplaintID int primary key,
UserID int,
BinID int,
ComplaintDate date,
Description varchar(200),
Status varchar(50),
foreign key (UserID) references AppUser(UserID),
foreign key (BinID) references WasteBin(BinID)
)

insert into Complaint
values
(600,56,500,'2025-10-1','Bad smell','Done'),
(601,56,500,'2025-10-1','Wastebin Damage','In progress'),
(602,56,501,'2025-10-2','Wastebin Missing','Done'),
(603,58,502,'2025-10-3','Lid damage','Done'),
(604,61,503,'2025-10-4','Bad smell','Done'),
(605,62,504,'2025-10-5','Waste was not taken for 2 days','Pending'),
(606,62,505,'2025-10-6','Bad smell','Done'),
(607,63,506,'2025-10-7','Waste was not taken for 7 days','In progress'),
(608,64,506,'2025-10-8','Sensor may not working well','Done'),
(609,65,507,'2025-10-9','Wastebin Missing','Pending')

-- Collection Table 
create table Collection 
(
BinID int,
DriverID int,
CollectionDate date,
CollectionTime time,
primary key (BinID, DriverID),
foreign key (BinID) references WasteBin(BinID),
foreign key (DriverID) references Driver(DriverID)
)

insert into Collection
values
(500,170,'2025-10-01','08:00:00'),
(501,170,'2025-10-01','09:00:00'),
(502,170,'2025-10-01','09:30:00'),
(503,173,'2025-10-02','08:00:00'),
(504,174,'2025-10-01','08:00:00'),
(505,174,'2025-10-01','09:00:00'),
(506,176,'2025-10-03','08:00:00'),
(507,176,'2025-10-01','09:00:00'),
(508,176,'2025-10-01','10:00:00'),
(509,179,'2025-10-04','08:00:00')


-- Maintenance Table
create table Maintenance 
(
MaintenanceID int primary key,
BinID int,
MaintenanceDate date,
Description varchar(100),
foreign key (BinID) references WasteBin(BinID)
)

insert into Maintenance
values
(700,500,'2025-10-1','Wastebin Cleaned'),
(701,500,'2025-10-2','New wastebin installed'),
(702,501,'2025-10-2','New wastebin installed'),
(703,502,'2025-10-3','New Lid Installed'),
(704,503,'2025-10-4','Wastebin Cleaned'),
(705,504,'2025-10-5','Sensor repaired'),
(706,505,'2025-10-6','Wastebin Cleaned'),
(707,505,'2025-10-7','Wastebin Cleaned'),
(708,506,'2025-10-7','Sensor repaired'),
(709,506,'2025-10-8','New Lid Installed')

-- Waste Type Table
create table WasteType 
(
TypeID int,
BinID int foreign key references WasteBin(BinID),
Name varchar(20),
Description varchar(200),
primary key (TypeID,BinID)
)

insert into WasteType
values
(1,500,'Metal','Metal waste like: Cans, Foils'),
(2,500,'Glass','Glass waste like: Glass utensils'),
(3,500,'Plastic','Plastic waste like: Plastic bottles,Wrapper'),
(4,500,'Paper','Paper waste like: Newspaper,Cardboard'),
(5,500,'Organic','Organic waste like:Food'),
(1,501,'Metal','Metal waste like:Cans, Foils'),
(2,501,'Glass','Glass waste like:Glass utensils'),
(3,501,'Plastic','Plastic waste like:Plastic bottles,Wrapper'),
(4,501,'Paper','Paper waste like:Newspaper,Cardboard'),
(5,501,'Organic','Organic waste like:Food')

-- Sensor Table
create table Sensor 
(
SensorID int primary key,
Type varchar(50)
)

insert into Sensor
values
(901,'Can sense Metal waste'),
(902,'Can sense Glass waste'),
(903,'Can sense Plastic waste'),
(904,'Can sense Paper waste'),
(905,'Can sense Organic waste')

-- Sensor Reading Table 
create table SensorReading 
(
ReadingID int primary key,
BinID int,
SensorID int,
TimeStamp datetime,
Level int, -- percentage full
foreign key (BinID) references WasteBin(BinID),
foreign key (SensorID) references Sensor(SensorID)
)

insert into SensorReading
values
(1000,500,901, '2025-10-09 09:00:00', 78),
(1001,500,901, '2025-10-09 09:05:00', 80),
(1002,501,901, '2025-10-09 09:00:00', 25),
(1003,502,901, '2025-10-09 09:00:00', 14),
(1004,500,902, '2025-10-09 09:05:00', 45),
(1005,501,902, '2025-10-09 09:05:00', 9),
(1006,502,902, '2025-10-09 09:05:00', 30),
(1007,502,903, '2025-10-09 09:10:00', 85),
(1008,501,903, '2025-10-09 09:10:00', 16),
(1009,501,903, '2025-10-09 09:15:00', 90)



