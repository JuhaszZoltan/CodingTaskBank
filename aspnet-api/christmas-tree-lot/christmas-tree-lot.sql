-- Fenyőliget karácsonyfa-telep (ChristmasTreeLot)
-- SQL Server (LocalDB) szkript. Az adatok kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'ChristmasTreeLot') IS NOT NULL
BEGIN
    ALTER DATABASE ChristmasTreeLot SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ChristmasTreeLot;
END
GO

CREATE DATABASE ChristmasTreeLot;
GO

USE ChristmasTreeLot;
GO

CREATE TABLE Trees (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Species NVARCHAR(40) NOT NULL,   -- a fenyő fajtája
    Grower NVARCHAR(50) NOT NULL,    -- a termelő (faiskola, kertészet) neve
    HeightCm INT NOT NULL,           -- magasság centiméterben
    Price INT NOT NULL,              -- ár forintban
    IsPotted BIT NOT NULL,           -- 1: cserepes (visszaültethető); 0: vágott
    IsSold BIT NOT NULL              -- 1: már eladták; 0: még kapható
);
GO

INSERT INTO Trees (Species, Grower, HeightCm, Price, IsPotted, IsSold) VALUES
(N'Nordmann-fenyő', N'Cserháti Fenyves Kft.', 180, 14900, 0, 0),
(N'Lucfenyő', N'Ipolymenti Faiskola', 150, 6900, 0, 0),
(N'Ezüstfenyő', N'Börzsönyi Zöldág Bt.', 200, 12500, 0, 1),
(N'Nordmann-fenyő', N'Mátraaljai Fenyőkert', 220, 19900, 0, 0),
(N'Omorika-fenyő', N'Ipolymenti Faiskola', 120, 8500, 1, 0),
(N'Lucfenyő', N'Cserháti Fenyves Kft.', 90, 3900, 1, 0),
(N'Erdeifenyő', N'Börzsönyi Zöldág Bt.', 160, 7500, 0, 0),
(N'Nordmann-fenyő', N'Cserháti Fenyves Kft.', 150, 11900, 0, 1),
(N'Koreai jegenyefenyő', N'Mátraaljai Fenyőkert', 80, 9900, 1, 0),
(N'Ezüstfenyő', N'Ipolymenti Faiskola', 180, 10000, 0, 0),
(N'Lucfenyő', N'Börzsönyi Zöldág Bt.', 250, 9500, 0, 0),
(N'Nordmann-fenyő', N'Mátraaljai Fenyőkert', 300, 34900, 0, 0),
(N'Omorika-fenyő', N'Cserháti Fenyves Kft.', 160, 10500, 0, 0),
(N'Erdeifenyő', N'Ipolymenti Faiskola', 120, 5500, 1, 0),
(N'Lucfenyő', N'Mátraaljai Fenyőkert', 180, 7900, 0, 1),
(N'Nordmann-fenyő', N'Börzsönyi Zöldág Bt.', 120, 8900, 1, 0),
(N'Ezüstfenyő', N'Cserháti Fenyves Kft.', 140, 8000, 0, 0),
(N'Koreai jegenyefenyő', N'Ipolymenti Faiskola', 100, 12900, 1, 0),
(N'Lucfenyő', N'Cserháti Fenyves Kft.', 200, 8800, 0, 0),
(N'Nordmann-fenyő', N'Ipolymenti Faiskola', 250, 24900, 0, 1),
(N'Erdeifenyő', N'Mátraaljai Fenyőkert', 180, 9200, 0, 0),
(N'Omorika-fenyő', N'Börzsönyi Zöldág Bt.', 60, 4500, 1, 0),
(N'Ezüstfenyő', N'Mátraaljai Fenyőkert', 400, 49900, 0, 0),
(N'Nordmann-fenyő', N'Cserháti Fenyves Kft.', 160, 13500, 0, 0);
GO

SELECT COUNT(*) AS TreeCount FROM Trees;
GO
