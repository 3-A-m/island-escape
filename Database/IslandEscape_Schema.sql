/* ================================================================
   Island Escape Adventures - database schema
   ----------------------------------------------------------------
   File    : IslandEscape_Schema.sql
   Module  : WAT2133C - Web Application Development (BSE/25/FT2)
   Author  : Rakotonirainy Beni Lovasoa (Student ID: 2504_28597)
   Target  : Microsoft SQL Server 2019+ (Developer edition recommended)
   ----------------------------------------------------------------
   RUN ORDER
     1. Execute this ENTIRE script once (F5 in SSMS).
        Creates the database, business tables, indexes, the
        purchase-history view and seed data. Section 6 prints a
        reminder because the membership tables do not exist yet -
        that is expected on the first run.
     2. Add the ASP.NET membership + role tables from a normal
        Command Prompt (one line - adjust -S to your instance name,
        e.g. "localhost\MSSQLSERVER01" for a named instance):
        C:\Windows\Microsoft.NET\Framework64\v4.0.30319\aspnet_regsql.exe -S localhost -E -d IslandEscapeDB -A mr
     3. Highlight SECTION 6 below and execute it again (F5).
        This adds the foreign keys linking business tables
        to aspnet_Users.
     4. Optionally run SECTION 7 to create the nightly backup job
        via SQL Server Agent (documented for Task 2). SQL Server
        Agent must be running - see the comment above Section 7.
   ================================================================ */

IF DB_ID(N'IslandEscapeDB') IS NULL
    CREATE DATABASE IslandEscapeDB;
GO

USE IslandEscapeDB;
GO

/* ================================================================
   SECTION 1 - Catalogue tables
   ================================================================ */

IF OBJECT_ID(N'dbo.Categories') IS NULL
BEGIN
    CREATE TABLE dbo.Categories
    (
        CategoryID   INT IDENTITY(1,1) CONSTRAINT PK_Categories PRIMARY KEY,
        CategoryName NVARCHAR(60)  NOT NULL CONSTRAINT UQ_Categories_Name UNIQUE,
        Description  NVARCHAR(300) NULL,
        IconCss      NVARCHAR(50)  NULL,   -- Bootstrap Icons class used in the UI
        DisplayOrder INT           NOT NULL CONSTRAINT DF_Categories_Order DEFAULT (0)
    );
END
GO

IF OBJECT_ID(N'dbo.Packages') IS NULL
BEGIN
    CREATE TABLE dbo.Packages
    (
        PackageID        INT IDENTITY(1,1) CONSTRAINT PK_Packages PRIMARY KEY,
        CategoryID       INT NOT NULL
            CONSTRAINT FK_Packages_Categories REFERENCES dbo.Categories (CategoryID),
        Title            NVARCHAR(120) NOT NULL,
        ShortDescription NVARCHAR(250) NOT NULL,
        FullDescription  NVARCHAR(MAX) NULL,
        Location         NVARCHAR(100) NULL,
        DurationLabel    NVARCHAR(50)  NULL,   -- "3 nights", "Half day", "90 min"
        Price            DECIMAL(10,2) NOT NULL
            CONSTRAINT CK_Packages_Price CHECK (Price >= 0),
        ImageUrl         NVARCHAR(255) NULL,
        IsActive         BIT NOT NULL CONSTRAINT DF_Packages_Active   DEFAULT (1),
        IsFeatured       BIT NOT NULL CONSTRAINT DF_Packages_Featured DEFAULT (0),
        CreatedOn        DATETIME2(0) NOT NULL CONSTRAINT DF_Packages_Created DEFAULT (SYSDATETIME()),
        ModifiedOn       DATETIME2(0) NULL
    );
END
GO

/* ================================================================
   SECTION 2 - Customer profile (extends aspnet_Users)
   ================================================================ */

IF OBJECT_ID(N'dbo.UserProfiles') IS NULL
BEGIN
    CREATE TABLE dbo.UserProfiles
    (
        UserId      UNIQUEIDENTIFIER CONSTRAINT PK_UserProfiles PRIMARY KEY, -- = aspnet_Users.UserId
        FullName    NVARCHAR(100) NOT NULL,
        Phone       NVARCHAR(20)  NULL,
        Address     NVARCHAR(200) NULL,
        City        NVARCHAR(60)  NULL,
        Country     NVARCHAR(60)  NOT NULL CONSTRAINT DF_UserProfiles_Country DEFAULT (N'Mauritius'),
        DateOfBirth DATE NULL,
        CreatedOn   DATETIME2(0) NOT NULL CONSTRAINT DF_UserProfiles_Created DEFAULT (SYSDATETIME())
    );
END
GO

/* ================================================================
   SECTION 3 - Shopping cart and orders
   ================================================================ */

IF OBJECT_ID(N'dbo.CartItems') IS NULL
BEGIN
    CREATE TABLE dbo.CartItems
    (
        CartItemID INT IDENTITY(1,1) CONSTRAINT PK_CartItems PRIMARY KEY,
        UserId     UNIQUEIDENTIFIER NOT NULL,
        PackageID  INT NOT NULL
            CONSTRAINT FK_CartItems_Packages REFERENCES dbo.Packages (PackageID),
        Quantity   INT NOT NULL CONSTRAINT DF_CartItems_Qty DEFAULT (1)
            CONSTRAINT CK_CartItems_Qty CHECK (Quantity BETWEEN 1 AND 20),
        TravelDate DATE NULL,
        AddedOn    DATETIME2(0) NOT NULL CONSTRAINT DF_CartItems_Added DEFAULT (SYSDATETIME()),
        -- one cart line per package per user; re-adding increments Quantity in code
        CONSTRAINT UQ_CartItems_UserPackage UNIQUE (UserId, PackageID)
    );
END
GO

IF OBJECT_ID(N'dbo.Orders') IS NULL
BEGIN
    CREATE TABLE dbo.Orders
    (
        OrderID     INT IDENTITY(1000,1) CONSTRAINT PK_Orders PRIMARY KEY, -- starts at 1000 for nicer refs
        UserId      UNIQUEIDENTIFIER NOT NULL,
        OrderDate   DATETIME2(0) NOT NULL CONSTRAINT DF_Orders_Date DEFAULT (SYSDATETIME()),
        TotalAmount DECIMAL(10,2) NOT NULL
            CONSTRAINT CK_Orders_Total CHECK (TotalAmount >= 0),
        Status      NVARCHAR(20) NOT NULL CONSTRAINT DF_Orders_Status DEFAULT (N'Pending')
            CONSTRAINT CK_Orders_Status CHECK (Status IN (N'Pending', N'Paid', N'Cancelled'))
    );
END
GO

IF OBJECT_ID(N'dbo.OrderDetails') IS NULL
BEGIN
    CREATE TABLE dbo.OrderDetails
    (
        OrderDetailID INT IDENTITY(1,1) CONSTRAINT PK_OrderDetails PRIMARY KEY,
        OrderID       INT NOT NULL
            CONSTRAINT FK_OrderDetails_Orders REFERENCES dbo.Orders (OrderID) ON DELETE CASCADE,
        PackageID     INT NOT NULL
            CONSTRAINT FK_OrderDetails_Packages REFERENCES dbo.Packages (PackageID),
        PackageTitle  NVARCHAR(120) NOT NULL,  -- snapshot at time of purchase
        UnitPrice     DECIMAL(10,2) NOT NULL,  -- snapshot at time of purchase
        Quantity      INT NOT NULL CONSTRAINT CK_OrderDetails_Qty CHECK (Quantity >= 1),
        TravelDate    DATE NULL,
        LineTotal     AS (UnitPrice * Quantity) PERSISTED
    );
END
GO

IF OBJECT_ID(N'dbo.Payments') IS NULL
BEGIN
    CREATE TABLE dbo.Payments
    (
        PaymentID      INT IDENTITY(1,1) CONSTRAINT PK_Payments PRIMARY KEY,
        OrderID        INT NOT NULL
            CONSTRAINT FK_Payments_Orders REFERENCES dbo.Orders (OrderID) ON DELETE CASCADE,
        Amount         DECIMAL(10,2) NOT NULL,
        PaymentMethod  NVARCHAR(30) NOT NULL,      -- "Card (simulated)" etc.
        TransactionRef NVARCHAR(50) NULL,
        PaidOn         DATETIME2(0) NOT NULL CONSTRAINT DF_Payments_Paid DEFAULT (SYSDATETIME()),
        Status         NVARCHAR(20) NOT NULL CONSTRAINT DF_Payments_Status DEFAULT (N'Completed')
    );
END
GO

/* ================================================================
   SECTION 4 - Customer queries (contact form / admin inbox)
   ================================================================ */

IF OBJECT_ID(N'dbo.CustomerQueries') IS NULL
BEGIN
    CREATE TABLE dbo.CustomerQueries
    (
        QueryID     INT IDENTITY(1,1) CONSTRAINT PK_CustomerQueries PRIMARY KEY,
        UserId      UNIQUEIDENTIFIER NULL,        -- NULL = submitted by a visitor
        Name        NVARCHAR(100) NOT NULL,
        Email       NVARCHAR(120) NOT NULL,
        Subject     NVARCHAR(150) NOT NULL,
        Message     NVARCHAR(MAX) NOT NULL,
        SubmittedOn DATETIME2(0) NOT NULL CONSTRAINT DF_Queries_Submitted DEFAULT (SYSDATETIME()),
        Status      NVARCHAR(20) NOT NULL CONSTRAINT DF_Queries_Status DEFAULT (N'Open')
            CONSTRAINT CK_Queries_Status CHECK (Status IN (N'Open', N'InProgress', N'Resolved')),
        AdminReply  NVARCHAR(MAX) NULL,
        RepliedOn   DATETIME2(0) NULL
    );
END
GO

/* ================================================================
   SECTION 5 - Indexes, view and seed data
   ================================================================ */

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Packages_Category')
    CREATE INDEX IX_Packages_Category ON dbo.Packages (CategoryID) INCLUDE (IsActive, Price);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Orders_User_Date')
    CREATE INDEX IX_Orders_User_Date ON dbo.Orders (UserId, OrderDate DESC);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_CartItems_User')
    CREATE INDEX IX_CartItems_User ON dbo.CartItems (UserId);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_OrderDetails_Order')
    CREATE INDEX IX_OrderDetails_Order ON dbo.OrderDetails (OrderID);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Queries_Status')
    CREATE INDEX IX_Queries_Status ON dbo.CustomerQueries (Status, SubmittedOn DESC);
GO

CREATE OR ALTER VIEW dbo.vw_PurchaseHistory
AS
SELECT  o.OrderID,
        o.UserId,
        o.OrderDate,
        o.Status,
        o.TotalAmount,
        od.PackageTitle,
        od.UnitPrice,
        od.Quantity,
        od.LineTotal,
        od.TravelDate,
        c.CategoryName
FROM    dbo.Orders        o
        INNER JOIN dbo.OrderDetails od ON od.OrderID   = o.OrderID
        INNER JOIN dbo.Packages     p  ON p.PackageID  = od.PackageID
        INNER JOIN dbo.Categories   c  ON c.CategoryID = p.CategoryID;
GO

/* The purchase-history page / PDF export uses:
   SELECT * FROM dbo.vw_PurchaseHistory
   WHERE  UserId = @UserId
     AND  OrderDate >= DATEADD(MONTH, -3, SYSDATETIME())
   ORDER BY OrderDate DESC;                                         */

/* ---- Seed data (runs only when the catalogue is empty) --------- */
/* ImageUrl values below point at real photographs placed in
   Website/Assets/img/packages/ (see attach-package-photos.sql for
   how these were matched). Transfers keep a placeholder SVG since
   no photographs were sourced for that category.                  */
IF NOT EXISTS (SELECT 1 FROM dbo.Categories)
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Description, IconCss, DisplayOrder) VALUES
    (N'Hotel stays',        N'Handpicked resorts and boutique hotels across the island.', N'bi-building',  1),
    (N'Dining experiences', N'Creole feasts, street-food trails and sunset dinners.',     N'bi-cup-hot',   2),
    (N'Airport transfers',  N'Private cars and shared shuttles to and from SSR Airport.', N'bi-car-front', 3),
    (N'Guided excursions',  N'Full and half-day tours with knowledgeable local guides.',  N'bi-map',       4),
    (N'Sea activities',     N'Catamarans, snorkelling, dolphins and underwater walks.',   N'bi-water',     5);

    INSERT INTO dbo.Packages
        (CategoryID, Title, ShortDescription, Location, DurationLabel, Price, ImageUrl, IsFeatured)
    VALUES
    (1, N'Le Morne lagoon retreat',
        N'Three nights half-board in a beachfront room facing the Le Morne lagoon and mountain.',
        N'Le Morne', N'3 nights', 28500.00, N'~/Assets/img/packages/hotel-lemorne.jpg', 1),
    (1, N'Grand Baie boutique escape',
        N'Two nights bed and breakfast in a boutique hotel in the heart of Grand Baie.',
        N'Grand Baie', N'2 nights', 16900.00, N'~/Assets/img/packages/hotel-grandbaie.jpg', 0),
    (1, N'Belle Mare family resort',
        N'Four nights all-inclusive with kids club, pools and complimentary water sports.',
        N'Belle Mare', N'4 nights', 45000.00, N'~/Assets/img/packages/hotel-bellemare.jpg', 0),

    (2, N'Sunset dinner cruise',
        N'Three-course dinner aboard a catamaran as the sun sets over the west coast.',
        N'Black River', N'3 hours', 4800.00, N'~/Assets/img/packages/dining-sunsetcruise.jpg', 1),
    (2, N'Port Louis street food trail',
        N'Guided tasting walk: dholl puri, gato pima, alouda and more at the Central Market.',
        N'Port Louis', N'Half day', 1950.00, N'~/Assets/img/packages/dining-portlouis.jpg', 0),
    (2, N'Table d''hote Creole feast',
        N'Home-cooked Creole dinner with a local family in the hills of Chamarel.',
        N'Chamarel', N'Evening', 2600.00, N'~/Assets/img/packages/dining-chamarel.jpg', 0),

    (3, N'Private transfer - north coast',
        N'Air-conditioned private car from SSR Airport to Grand Baie, Pereybere or Trou aux Biches.',
        N'SSR Airport', N'One way', 1800.00, N'~/Assets/img/cat-transfers.svg', 0),
    (3, N'Private transfer - west coast',
        N'Air-conditioned private car from SSR Airport to Flic-en-Flac or Tamarin.',
        N'SSR Airport', N'One way', 1600.00, N'~/Assets/img/cat-transfers.svg', 0),
    (3, N'Shared shuttle - Flic-en-Flac',
        N'Budget-friendly shared minibus from SSR Airport to Flic-en-Flac hotels.',
        N'SSR Airport', N'One way', 750.00, N'~/Assets/img/cat-transfers.svg', 0),

    (4, N'Chamarel seven coloured earths',
        N'South-west day tour: Chamarel waterfall, coloured earths and a rum distillery stop.',
        N'Chamarel', N'Full day', 2900.00, N'~/Assets/img/packages/excursion-chamarelearths.jpg', 1),
    (4, N'Black River Gorges hike',
        N'Guided forest hike with viewpoints over the gorges and endemic bird spotting.',
        N'Black River Gorges', N'Full day', 2400.00, N'~/Assets/img/packages/excursion-blackrivergorges.jpg', 0),
    (4, N'Ile aux Cerfs day trip',
        N'Speedboat to Ile aux Cerfs with free time on the beach and optional parasailing.',
        N'Trou d''Eau Douce', N'Full day', 3500.00, N'~/Assets/img/packages/excursion-iledauxcerfs.jpg', 0),

    (5, N'Catamaran cruise to Ilot Gabriel',
        N'Full-day catamaran sail to the northern islets with barbecue lunch on board.',
        N'Cap Malheureux', N'Full day', 3900.00, N'~/Assets/img/packages/sea-catamaran.jpg', 1),
    (5, N'Dolphin watching at Tamarin',
        N'Early-morning speedboat to swim alongside spinner dolphins in Tamarin Bay.',
        N'Tamarin', N'Half day', 2750.00, N'~/Assets/img/packages/sea-dolphinwatching.jpg', 0),
    (5, N'Underwater sea walk',
        N'Walk on the lagoon floor with a diving helmet - no swimming skills required.',
        N'Grand Baie', N'90 min', 3200.00, N'~/Assets/img/packages/sea-seawalker.jpg', 0),
    (5, N'Blue Bay glass-bottom snorkel',
        N'Glass-bottom boat over the Blue Bay marine park with guided snorkelling stop.',
        N'Blue Bay', N'Half day', 1850.00, N'~/Assets/img/packages/sea-bluebaysnorkel.jpg', 0);

    PRINT 'Seed data inserted: 5 categories, 16 packages.';
END
GO

/* ================================================================
   SECTION 6 - Foreign keys to aspnet_Users
   Run AFTER aspnet_regsql.exe has created the membership tables
   (see RUN ORDER at the top). Safe to re-run.
   ================================================================ */

IF OBJECT_ID(N'dbo.aspnet_Users') IS NOT NULL
BEGIN
    IF OBJECT_ID(N'dbo.FK_UserProfiles_aspnetUsers') IS NULL
        ALTER TABLE dbo.UserProfiles
            ADD CONSTRAINT FK_UserProfiles_aspnetUsers
            FOREIGN KEY (UserId) REFERENCES dbo.aspnet_Users (UserId);

    IF OBJECT_ID(N'dbo.FK_CartItems_aspnetUsers') IS NULL
        ALTER TABLE dbo.CartItems
            ADD CONSTRAINT FK_CartItems_aspnetUsers
            FOREIGN KEY (UserId) REFERENCES dbo.aspnet_Users (UserId);

    IF OBJECT_ID(N'dbo.FK_Orders_aspnetUsers') IS NULL
        ALTER TABLE dbo.Orders
            ADD CONSTRAINT FK_Orders_aspnetUsers
            FOREIGN KEY (UserId) REFERENCES dbo.aspnet_Users (UserId);

    IF OBJECT_ID(N'dbo.FK_Queries_aspnetUsers') IS NULL
        ALTER TABLE dbo.CustomerQueries
            ADD CONSTRAINT FK_Queries_aspnetUsers
            FOREIGN KEY (UserId) REFERENCES dbo.aspnet_Users (UserId);

    PRINT 'Membership foreign keys are in place.';
END
ELSE
    PRINT 'aspnet_Users not found yet. Run aspnet_regsql.exe (step 2), then run SECTION 6 again.';
GO

/* ================================================================
   SECTION 7 - Scheduled backup job (Task 2)
   ----------------------------------------------------------------
   Creates a SQL Server Agent job that backs up IslandEscapeDB
   every day at 02:00, except Sundays. Requires:
     - SQL Server Agent to be running (Developer/Standard/Enterprise
       edition only - Express does not include Agent).
     - The folder C:\IslandEscapeBackups\ to already exist.
   Safe to re-run: drops and recreates the job if it already exists.
   Email-on-failure notification is added only if an Agent operator
   named 'Isaac' already exists (see Database Mail setup in the
   Task 2 documentation); otherwise this section skips that step
   and prints a reminder instead of failing.
   ================================================================ */

USE msdb;
GO

IF EXISTS (SELECT 1 FROM msdb.dbo.sysjobs WHERE name = N'IslandEscapeDB - Nightly Backup')
    EXEC msdb.dbo.sp_delete_job @job_name = N'IslandEscapeDB - Nightly Backup';
GO

DECLARE @jobId BINARY(16);

EXEC msdb.dbo.sp_add_job
    @job_name        = N'IslandEscapeDB - Nightly Backup',
    @enabled          = 1,
    @description      = N'Backs up IslandEscapeDB daily at 02:00, except Sundays.',
    @category_name    = N'Database Maintenance',
    @job_id            = @jobId OUTPUT;

EXEC msdb.dbo.sp_add_jobstep
    @job_id          = @jobId,
    @step_name        = N'Backup Database',
    @subsystem        = N'TSQL',
    @command          = N'BACKUP DATABASE IslandEscapeDB
TO DISK = ''C:\IslandEscapeBackups\IslandEscapeDB.bak''
WITH INIT, COMPRESSION;',
    @database_name    = N'master',
    @on_success_action = 1,   -- quit reporting success
    @on_fail_action    = 2;   -- quit reporting failure

-- Weekly schedule, Monday-Saturday only (excludes Sunday), at 02:00.
-- freq_interval is a bitmask: Mon=2, Tue=4, Wed=8, Thu=16, Fri=32, Sat=64 -> sum = 126
EXEC msdb.dbo.sp_add_jobschedule
    @job_id          = @jobId,
    @name             = N'Nightly, Mon-Sat, 02:00',
    @freq_type        = 8,     -- weekly
    @freq_interval    = 126,   -- Mon+Tue+Wed+Thu+Fri+Sat, no Sunday
    @freq_recurrence_factor = 1,
    @active_start_time = 020000;

EXEC msdb.dbo.sp_add_jobserver
    @job_id      = @jobId,
    @server_name = N'(local)';

-- Optional: email notification on failure, only wired up if the
-- 'Isaac' operator already exists (created during Database Mail setup).
IF EXISTS (SELECT 1 FROM msdb.dbo.sysoperators WHERE name = N'Isaac')
BEGIN
    EXEC msdb.dbo.sp_update_job
        @job_id                 = @jobId,
        @notify_level_email     = 2,   -- on failure
        @notify_email_operator_name = N'Isaac';
    PRINT 'Backup job created with email-on-failure notification.';
END
ELSE
    PRINT 'Backup job created. No "Isaac" operator found, so email notification was not attached - see Task 2 documentation for the Database Mail / operator setup steps.';
GO

USE IslandEscapeDB;
GO
