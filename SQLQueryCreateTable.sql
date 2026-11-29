
create database testTEST
go
use testTEST

create table person(
PersonId nvarchar (50) primary key,
FullName nvarchar(50) not null,
Gender nvarchar(10) not null,
BirthDay date not null,
PhoneNumber char (10) 
);
go 
create table employee(
EmployeeId nvarchar(50) primary key,
Salary int not null
);
go
create table customer(
CustomerId nvarchar(50) primary key,
RewardsPoint int not null default 0
);
go
create table store(
StoreId nvarchar (50) primary key,
StoreName nvarchar (50) not null,
Address nvarchar (50) not null,
ManagerId nvarchar(50) not null
);
go

create table frame (
FrameId nvarchar(50) primary key,
FrameName nvarchar(50) not null,
Price int not null 
);
go

create table work_shift(
ShiftId nvarchar (50) primary key ,
StartTime time  not null,
EndTime time  not null
);
go
create table booth(
BoothId nvarchar (50) primary key ,
StoreId nvarchar (50) not null,
BackGroundColor nvarchar (50) not null,
Status nvarchar (50) not null
);
go

create table photo_session(
SessionId nvarchar(50) primary key,
SessionTime datetime  not null,
Price int not null,
CustomerId nvarchar (50) not null,
EmployeeId nvarchar(50) not null,
ShiftId nvarchar(50) not null,
BoothId nvarchar(50) not null,
PointUsed int not null default 0
);
go

create table about(
SessionId nvarchar (50) not null,
FrameId nvarchar (50) not null,
NumberPrint int  not null,
primary key (SessionId, FrameID)
);

go
create table collab_frame(
FrameID nvarchar(50) primary key ,
IPName nvarchar (50) not null,
StartDate date not null ,
EndDate date not null
);
go

create table basic_frame(
FrameId nvarchar (50) primary key,
PrimaryColor nvarchar(50) not null 
);
go

create table file_digital(
SessionId nvarchar (50) not null,
FileNumber nvarchar (50) not null,
FileType nvarchar(50) not null,
FileSize nvarchar(50) not null,
LinkDownload nvarchar(500) not null,
primary key (SessionId, FileNumber)
);
go

create table works(
EmployeeId nvarchar (50) not null,
ShiftId nvarchar (50) not null,
WorkDate date not null,
primary key (EmployeeId, ShiftId, WorkDate)
);
go

ALTER TABLE employee
ADD CONSTRAINT FK_EmployeeId FOREIGN KEY (EmployeeId) REFERENCES person (PersonId)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE customer
ADD CONSTRAINT FK_CustomerId FOREIGN KEY (CustomerId) REFERENCES person (PersonId)
ON DELETE CASCADE ON UPDATE CASCADE;


ALTER TABLE store
ADD CONSTRAINT FK_ManagerId FOREIGN KEY (ManagerId) REFERENCES employee (EmployeeId);


ALTER TABLE booth
ADD CONSTRAINT FK_StoreId FOREIGN KEY (StoreId) REFERENCES store (StoreId)
ON DELETE CASCADE ON UPDATE CASCADE;


ALTER TABLE photo_session
ADD CONSTRAINT FK_ShiftId FOREIGN KEY (ShiftId) REFERENCES work_shift (ShiftId)
    ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT FK_BoothId FOREIGN KEY (BoothId) REFERENCES booth (BoothId)
    ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT CustomerId FOREIGN KEY (CustomerId) REFERENCES customer (CustomerId)
    ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT F_EmployeeId FOREIGN KEY (EmployeeId) REFERENCES employee (EmployeeId);


ALTER TABLE about
ADD CONSTRAINT K_SessionId FOREIGN KEY (SessionId) REFERENCES photo_session (SessionId)
    ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT F_FrameId FOREIGN KEY (FrameId) REFERENCES frame (FrameId)
    ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE collab_frame
ADD CONSTRAINT FK_FrameId FOREIGN KEY (FrameId) REFERENCES frame (FrameId)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE basic_frame
ADD CONSTRAINT _FrameId FOREIGN KEY (FrameId) REFERENCES frame (FrameId)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE file_digital
ADD CONSTRAINT _SessionId FOREIGN KEY (SessionId) REFERENCES photo_session (SessionId)
ON DELETE CASCADE ON UPDATE CASCADE;


ALTER TABLE works
ADD CONSTRAINT K_EmployeeId FOREIGN KEY (EmployeeId) REFERENCES employee (EmployeeId)
    ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT F_ShiftId FOREIGN KEY (ShiftId) REFERENCES work_shift (ShiftId)
    ON DELETE CASCADE ON UPDATE CASCADE;


