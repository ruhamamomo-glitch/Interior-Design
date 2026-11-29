/* ============================================================ */
/*   Database name:  Interior Design database                 */
/*   DBMS name:      Microsoft SQL Server                       */
/*   Created on:    11/28/2026                                  */
/* ============================================================ */

/* ============================================================ */
/*   TABLE DROPS -- Be mindful of the dropping order            */
/* ============================================================ */

if exists (select 1
            from  sysobjects
           where  id = object_id('Join_MaterialDecorItem')
            and   type = 'U')
   drop table Join_MaterialDecorItem
   go

if exists (select 1
            from  sysobjects
           where  id = object_id('Join_RoomDecorItem')
            and   type = 'U')
   drop table Join_RoomDecorItem
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Join_ProjectDecorItem')
            and   type = 'U')
   drop table Join_ProjectDecorItem
   go 

   if exists (select 1
            from  sysobjects
           where  id = object_id('Room')
            and   type = 'U')
   drop table Room
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('DetailedBudget')
            and   type = 'U')
   drop table DetailedBudget
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Invoice')
            and   type = 'U')
   drop table Invoice
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('ProjectTask')
            and   type = 'U')
   drop table ProjectTask
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('SupplyDelivery')
            and   type = 'U')
   drop table SupplyDelivery
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('DecorItem')
            and   type = 'U')
   drop table DecorItem
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Project')
            and   type = 'U')
   drop table Project
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Client')
            and   type = 'U')
   drop table Client
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Designer')
            and   type = 'U')
   drop table Designer
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Supplier')
            and   type = 'U')
   drop table Supplier
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('Material')
            and   type = 'U')
   drop table Material
   go

    if exists (select 1
            from  sysobjects
           where  id = object_id('DesignStyle')
            and   type = 'U')
   drop table DesignStyle
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('LookUp_ProjectStatus')
            and   type = 'U')
   drop table LookUp_ProjectStatus
   go

   if exists (select 1
            from  sysobjects
           where  id = object_id('LookUp_RoomType')
            and   type = 'U')
   drop table LookUp_RoomType
   go
   

/* ============================================================ */
/*   TABLE CREATION									         */
/* ============================================================ */

/* Patrent table */
/* ============================================================ */

create table Client
(
    ClientID uniqueidentifier not null,
    FirstName varchar(50) not null,
    MiddleName varchar(50) null,
    LastName varchar(50) not null,
    Phone varchar(10) not null,
    Email varchar(100) not null,
    Address varchar(120) not null,
    City varchar(20) not null,
    State char(2) not null,
    ZipCode varchar(10) not null,
	constraint PK_CLIENT primary key (ClientID)
)
go

create table Designer
(
    DesignerID uniqueidentifier not null,
    FirstName varchar(50) not null,
    MiddleName varchar(50) null,
    LastName varchar(50) not null,
    Phone varchar(20) not null,
    Email varchar(100) not null,
    HireDate  date not null,
    Experionce int not null,
	constraint PK_DESIGNER primary key (DesignerID)
)
go

create table Supplier
(
    SupplierID uniqueidentifier not null,
    SupplierName varchar(100) not null,
    Email varchar(100) not null,
    Phone varchar(20) not null,
	Website varchar(200) not null,
    Address varchar(150) not null,
    City varchar(50) not null,
    State char(2) not null,
    ZipCode varchar(10) not null,
	constraint PK_SUPPLIER primary key (SupplierID)
)
go

create table Material
(
    MaterialID uniqueidentifier not null,
    MaterialName varchar(100) not null,
    MaterialType varchar(50) not null,
    MaterialColor varchar(50) not null,
    Description varchar(255)  null,
	constraint PK_MATERIAL primary key (MaterialID)
)
go

create table DesignStyle
(
    DesignStyleID uniqueidentifier not null,
    StyleName varchar(50) not null,
    Description varchar(255)  null,
	constraint PK_DESIGN_STYLE primary key (DesignStyleID)
)
go

/* Parent LookUP table */
/* =============================== */

create table LookUp_ProjectStatus
(
    StatusID uniqueidentifier not null,
    StatusName varchar(50) not null,
    Description varchar(255)  null,
	constraint PK_PROJECT_STATUS primary key (StatusID)
)
go

create table LookUp_RoomType
(
    RoomTypeID uniqueidentifier not null,
    RoomTypeName varchar(50) not null,
    Description varchar(255)  null,
	constraint PK_ROOM_TYPE primary key (RoomTypeID)
)
go



/* Child Table */
/* ================================ */

create table Room
(
    RoomID uniqueidentifier not null,
	ProjectID uniqueidentifier not null,
	RoomTypeID uniqueidentifier not null,
    RoomName varchar(100) not null,
    SquareFeet decimal(10,2) not null,
    Notes varchar(255)  null,
	constraint PK_ROOM primary key (RoomID)
)
go

create table DetailedBudget
(
	BudgetID uniqueidentifier not null,
	ProjectID uniqueidentifier not null,
	Caregory varchar(50) not null,
	EstimatedAmount decimal(10,2) not null,
	ActualAmount decimal(10,2) not null,
	Notes varchar(255) null,
	constraint PK_DETAILED_BUDGET primary key (BudgetID)
)
go

create table Invoice
(
	InvoiceID uniqueidentifier not null,
	ProjectID uniqueidentifier not null,
	Date date not null,
	Amount decimal(10,2) not null,
	PaymentStatus varchar(50) not null,
	DueDate date not null,
	constraint PK_INVOICE primary key (InvoiceID)
)
go

create table ProjectTask
(
	TaskID uniqueidentifier not null,
	ProjectID uniqueidentifier not null,
	TaskName varchar(100) not null,
	TaskDescription varchar(255) not null,
	DueDate date not null,
	TaskStatus varchar(50),
	constraint PK_PROJECT_TASK primary key (TaskID)
)
go


create table SupplyDelivery
(
	DeliveryID uniqueidentifier not null,
	SupplierID uniqueidentifier not null,
	ProjectID uniqueidentifier not null,
	EstimatedDistance decimal(10,2) not null,
	EstimatedDiliveryDays int not null,
	DeliveryStatus varchar(50) not null,
	TrackingNumber varchar(50) not null,
	constraint PK_SUPPLY_DELIVERY primary key (DeliveryID)
)
gO

create table DecorItem
(
	DecorItemID uniqueidentifier not null,
	SupplierID uniqueidentifier not null,
	DecorItemName varchar(100) not null,
	Category varchar(50) not null,
	Description varchar(255) null,
	Color varchar(50) null,
	Cost Decimal(5,2) not null,
	constraint PK_DECOR_ITEM primary key (DecorItemID)
)
go

create table Project
(
	ProjectID uniqueidentifier not null,
	ClientID uniqueidentifier not null,
	DesignerID uniqueidentifier not null,
	StatusID uniqueidentifier not null,
	DesignStyleID uniqueidentifier not null,
	ProjectName varchar(100) not null,
	Description varchar(255) null,
	StartDate date not null,
	EndDate date not null,
	constraint PK_PROJECT primary key (ProjectID)
)
go

/* Join Table */
/* ============================ */

create table Join_ProjectDecorItem
(
	ProjectID uniqueidentifier not null,
	DecorItemID uniqueidentifier not null,
	Quantity integer not null,
	constraint PK_PROJECT_DECOR_ITEM primary key (ProjectID, DecorItemID)
)
go

create table Join_RoomDecorItem
(
	RoomID uniqueidentifier not null,
	DecorItemID uniqueidentifier not null,
	Quantity integer not null,
	constraint PK_Room_DECOR_ITEM primary key (RoomID, DecorItemID)
)
go

create table Join_MaterialDecorItem
(
	MaterialID uniqueidentifier not null,
	DecorItemID uniqueidentifier not null,
	MaterialPercentage  decimal(5,2)  not null,
	constraint PK_MATERIAL_DECOR_ITEM primary key (MaterialID, DecorItemID)
)
go

/* ===================================== */
/* ALTER TABLES */
/* ===================================== */

/* TABLE ALTER Room */
/* ===================================== */
alter table Room
	add constraint FK_ROOM_Project foreign key (ProjectID)
		references Project (ProjectID)
go

alter table Room
	add constraint FK_ROOM_LookUp_RoomType foreign key (RoomTypeID)
		references LookUp_RoomType (RoomTypeID)
go


/* TABLE ALTER DetailedBuget */
/* ===================================== */
alter table DetailedBudget
	add constraint FK_DETAILED_BUDGET_Project foreign key (ProjectID)
		references Project (ProjectID)
go


/* TABLE ALTER Invoice */
/* ===================================== */
alter table Invoice
	add constraint FK_INVOICE_Project foreign key (ProjectID)
		references Project (ProjectID)
go

/* TABLE ALTER ProjectTask */
/* ===================================== */
alter table ProjectTask
	add constraint FK_PROJECT_TASK_Project foreign key (ProjectID)
		references Project (ProjectID)
go


/* TABLE ALTER SupplyDelivery*/
/* ===================================== */
alter table SupplyDelivery
	add constraint FK_SUPPLY_DELIVERY_Supplier foreign key (SupplierID)
		references Supplier (SupplierID)
go

alter table SupplyDelivery
	add constraint FK_SUPPLY_DELIVERY_Project foreign key (ProjectID)
		references Project (ProjectID)
go


/* TABLE ALTER DecorItem */
/* ===================================== */
alter table DecorItem
	add constraint FK_DECOR_ITEM_Supplier foreign key (SupplierID)
		references Supplier (SupplierID)
go

/* TABLE ALTER Project */
/* ===================================== */
alter table Project
	add constraint FK_PROJECT_Client foreign key (ClientID)
		references Client (ClientID)
go

alter table Project
	add constraint FK_PROJECT_Designer foreign key (DesignerID)
		references Designer (DesignerID)
go

alter table Project
	add constraint FK_PROJECT_LookUp_ProjectStatus foreign key (StatusID)
		references LookUp_ProjectStatus (StatusID)
go

alter table Project
	add constraint FK_PROJECT_DesignStyle foreign key (DesignStyleID)
		references DesignStyle (DesignStyleID)
go

/* TABLE ALTER Join_ProjectDecorItem */
/* ===================================== */
alter table Join_ProjectDecorItem
	add constraint FK_JOIN_PROJECT_DECOR_ITEM_Project foreign key (ProjectID)
		references Project (ProjectID)
go

alter table Join_ProjectDecorItem
	add constraint FK_JOIN_PROJECT_DECOR_ITEM_DecorItem foreign key (DecorItemID)
		references DecorItem (DecorItemID)
go

/* TABLE ALTER Join_RoomDecorItem */
/* ===================================== */
alter table Join_RoomDecorItem
	add constraint FK_JOIN_ROOM_DECOR_ITEM_Room foreign key (RoomID)
		references Room (RoomID)
go

alter table Join_RoomDecorItem
	add constraint FK_JOIN_ROOM_DECOR_ITEM_DecorItem foreign key (DecorItemID)
		references DecorItem (DecorItemID)
go
/* TABLE ALTER Join_MaterialDecorItem */
/* ===================================== */
alter table Join_MaterialDecorItem
	add constraint FK_JOIN_MATERIAL_DECOR_ITEM_Material foreign key (MaterialID)
		references Material (MaterialID)
go

alter table Join_MaterialDecorItem
	add constraint FK_JOIN_MATERIAL_DECOR_ITEM_DecorItem foreign key (DecorItemID)
		references DecorItem (DecorItemID)
go
