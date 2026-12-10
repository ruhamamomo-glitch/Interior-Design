/* =========================================================
   DROP EXISTING VIEWS
   ========================================================= */

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('DesignOverview') AND type = 'V')
DROP VIEW DesignOverview
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('StyleProjects') AND type = 'V')
DROP VIEW StyleProjects
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('DeliveryTracking') AND type = 'V')
DROP VIEW DeliveryTracking
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('FurnitureSuppliers') AND type = 'V')
DROP VIEW FurnitureSuppliers
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('MaterialDetails') AND type = 'V')
DROP VIEW MaterialDetails
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('ProjectBilling') AND type = 'V')
DROP VIEW ProjectBilling
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('ActiveDesigns') AND type = 'V')
DROP VIEW ActiveDesigns
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id = object_id('ClientInfo') AND type = 'V')
DROP VIEW ClientInfo
GO


/* =========================================================
   CREATE VIEWS
   ========================================================= */


/* =========================================================
   1. DesignOverview
   4 TABLES + WHERE
   ========================================================= */

CREATE VIEW DesignOverview
AS
SELECT
    p.ProjectName,
    c.FirstName AS ClientFirstName,
    c.LastName AS ClientLastName,
    d.FirstName AS DesignerFirstName,
    d.LastName AS DesignerLastName,
    s.StatusName
FROM dbo.Project AS p
INNER JOIN dbo.Client AS c
    ON p.ClientID = c.ClientID
INNER JOIN dbo.Designer AS d
    ON p.DesignerID = d.DesignerID
INNER JOIN dbo.LookUp_ProjectStatus AS s
    ON p.StatusID = s.StatusID
WHERE s.StatusName <> 'Completed'
GO


/* =========================================================
   2. StyleProjects
   3 TABLES + WHERE + INNER JOIN
   ========================================================= */

CREATE VIEW StyleProjects
AS
SELECT
    p.ProjectName,
    c.FirstName AS ClientFirstName,
    c.LastName AS ClientLastName,
    ds.StyleName
FROM dbo.Project AS p
INNER JOIN dbo.Client AS c
    ON p.ClientID = c.ClientID
INNER JOIN dbo.DesignStyle AS ds
    ON p.DesignStyleID = ds.DesignStyleID
WHERE ds.StyleName IS NOT NULL
GO


/* =========================================================
   3. DeliveryTracking
   3 TABLES + NO WHERE
   ========================================================= */

CREATE VIEW DeliveryTracking
AS
SELECT
    p.ProjectName,
    s.SupplierName,
    sd.TrackingNumber,
    sd.DeliveryStatus,
    sd.EstimatedDistance,
    sd.EstimatedDiliveryDays
FROM dbo.Project AS p
INNER JOIN dbo.SupplyDelivery AS sd
    ON p.ProjectID = sd.ProjectID
INNER JOIN dbo.Supplier AS s
    ON sd.SupplierID = s.SupplierID
GO


/* =========================================================
   4. FurnitureSuppliers
   NESTED QUERY + AT LEAST 3 TABLES
   ========================================================= */

CREATE VIEW FurnitureSuppliers
AS
SELECT
    d.DecorItemName,
    d.Category,
    d.Color,
    d.Cost,
    s.SupplierName,
    s.Phone
FROM dbo.DecorItem AS d
INNER JOIN dbo.Supplier AS s
    ON d.SupplierID = s.SupplierID
WHERE d.Cost >
(
    SELECT AVG(d2.Cost)
    FROM dbo.DecorItem AS d2
    INNER JOIN dbo.Supplier AS s2
        ON d2.SupplierID = s2.SupplierID
    INNER JOIN dbo.Join_ProjectDecorItem AS jp2
        ON d2.DecorItemID = jp2.DecorItemID
)
GO


/* =========================================================
   5. MaterialDetails
   2 TABLES + WHERE
   ========================================================= */

CREATE VIEW MaterialDetails
AS
SELECT
    m.MaterialName,
    m.MaterialType,
    m.MaterialColor,
    j.DecorItemID,
    j.MaterialPercentage
FROM dbo.Material AS m
INNER JOIN dbo.Join_MaterialDecorItem AS j
    ON m.MaterialID = j.MaterialID
WHERE j.MaterialPercentage > 0
GO


/* =========================================================
   6. ProjectBilling
   2 TABLES + OUTER JOIN + NO WHERE
   ========================================================= */

CREATE VIEW ProjectBilling
AS
SELECT
    p.ProjectName,
    i.InvoiceID,
    i.Date,
    i.Amount,
    i.PaymentStatus
FROM dbo.Project AS p
LEFT OUTER JOIN dbo.Invoice AS i
    ON p.ProjectID = i.ProjectID
GO


/* =========================================================
   7. ActiveDesigns
   1 TABLE + WHERE
   ========================================================= */

CREATE VIEW ActiveDesigns
AS
SELECT
    ProjectID,
    ClientID,
    DesignerID,
    ProjectName,
    Description,
    StartDate,
    EndDate
FROM dbo.Project
WHERE EndDate IS NULL
   OR EndDate >= GETDATE()
GO


/* =========================================================
   8. ClientInfo
   1 TABLE + SELECT *
   ========================================================= */

CREATE VIEW ClientInfo
AS
SELECT *
FROM dbo.Client
GO
