-- Csomagautomata (ParcelLocker)
-- SQL Server (LocalDB) szkript. Az adatok kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'ParcelLocker') IS NOT NULL
BEGIN
    ALTER DATABASE ParcelLocker SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ParcelLocker;
END
GO

CREATE DATABASE ParcelLocker;
GO

USE ParcelLocker;
GO

CREATE TABLE Compartments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Code NVARCHAR(3) NOT NULL CONSTRAINT UQ_Compartments_Code UNIQUE,    -- a rekesz felirata
    Size TINYINT NOT NULL CHECK (Size IN (1, 2, 3))    -- 1: S, 2: M, 3: L
);

CREATE TABLE Parcels (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    CompartmentId INT NOT NULL REFERENCES Compartments(Id),
    RecipientName NVARCHAR(50) NOT NULL, -- a címzett neve
    Size TINYINT NOT NULL CHECK (Size IN (1, 2, 3)),   -- 1: S, 2: M, 3: L
    PickupCode CHAR(6) NOT NULL,         -- hat számjegy
    FailedAttempts INT NOT NULL DEFAULT 0,             -- hibás kódok száma
    ArrivedAt DATETIME2(0) NOT NULL,     -- mikor tette be a futár
    PickedUpAt DATETIME2(3) NULL,        -- mikor vették ki; NULL: még bent van

    -- Az SQL Server egyediségnél két NULL-t egyformának vesz. Egy rekeszhez ezért
    -- egyszerre csak egy olyan csomag tartozhat, amelyet még nem vettek ki.
    CONSTRAINT UQ_Parcels_OneInCompartment UNIQUE (CompartmentId, PickedUpAt)
);
GO

INSERT INTO Compartments (Code, Size) VALUES
(N'A1', 1), (N'A2', 1), (N'A3', 1),
(N'B1', 2), (N'B2', 2),
(N'C1', 3), (N'C2', 3);

-- A napok a futtatás napjához igazodnak, így a szkript bármikor ugyanazt a helyzetet adja.
DECLARE @today DATETIME2(0) = CAST(GETDATE() AS DATE);

INSERT INTO Parcels (CompartmentId, RecipientName, Size, PickupCode, FailedAttempts, ArrivedAt, PickedUpAt) VALUES
(1, N'Sipos Kinga', 1, '204816', 0, DATEADD(HOUR, 9,  DATEADD(DAY, -9, @today)), DATEADD(HOUR, 17, DATEADD(DAY, -8, @today))),
(4, N'Vida Ottó',   2, '730055', 1, DATEADD(HOUR, 9,  DATEADD(DAY, -7, @today)), DATEADD(HOUR, 8,  DATEADD(DAY, -5, @today))),
(2, N'Pintér Dorka', 1, '518204', 0, DATEADD(HOUR, 10, DATEADD(DAY, -5, @today)), NULL),
(4, N'Rácz Botond', 2, '066971', 0, DATEADD(HOUR, 11, DATEADD(DAY, -4, @today)), NULL),
(6, N'Lakatos Emese', 2, '392718', 2, DATEADD(HOUR, 9, DATEADD(DAY, -1, @today)), NULL);
GO

SELECT COUNT(*) AS ParcelCount FROM Parcels;   -- 5, ebből 3 van még bent
GO
