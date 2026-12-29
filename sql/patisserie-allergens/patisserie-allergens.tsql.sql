-- Mentes cukrászda: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'patisserie_allergens') IS NOT NULL
BEGIN
    ALTER DATABASE patisserie_allergens SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE patisserie_allergens;
END
GO
CREATE DATABASE patisserie_allergens COLLATE Hungarian_CI_AS;
GO
USE patisserie_allergens;
GO

CREATE TABLE packagings (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE products (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL UNIQUE,
    price INT NOT NULL,
    packaging_id INT NOT NULL,
    carbohydrate DECIMAL(5, 2) NULL,
    calories INT NULL,
    lactose_free BIT NOT NULL,
    milk_free BIT NOT NULL,
    egg_free BIT NOT NULL,
    CONSTRAINT fk_products_packaging FOREIGN KEY (packaging_id) REFERENCES packagings (id)
);

CREATE TABLE allergens (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE product_allergens (
    product_id INT NOT NULL,
    allergen_id INT NOT NULL,
    PRIMARY KEY (product_id, allergen_id),
    CONSTRAINT fk_product_allergens_product FOREIGN KEY (product_id) REFERENCES products (id),
    CONSTRAINT fk_product_allergens_allergen FOREIGN KEY (allergen_id) REFERENCES allergens (id)
);

INSERT INTO packagings (name) VALUES
    (N'200g'),
    (N'250g'),
    (N'500g'),
    (N'darab'),
    (N'pohár'),
    (N'szelet');

INSERT INTO products (name, price, packaging_id, carbohydrate, calories, lactose_free, milk_free, egg_free) VALUES
    (N'Áfonyás citromos sajttorta', 1350, 6, 40.10, 248, 1, 0, 0),
    (N'Almás krémes', 1390, 6, 24.80, 150, 1, 1, 1),
    (N'Barackos köles', 1190, 6, 22.40, 236, 1, 1, 0),
    (N'Baritúró', 1190, 6, 7.40, 99, 1, 0, 0),
    (N'Belga csoki torta', 1350, 6, 20.00, 303, 1, 1, 0),
    (N'Bounty éden', 1190, 6, 12.30, 146, 1, 1, 0),
    (N'Diós hókifli', 2100, 1, NULL, NULL, 1, 1, 1),
    (N'Duplacsokis tallér', 2100, 1, 23.15, 198, 1, 1, 1),
    (N'Eklerfánk', 1150, 4, 18.00, 179, 1, 0, 0),
    (N'Eperkrém szelet', 1190, 6, 14.50, 170, 1, 1, 0),
    (N'Epres fehércsoki', 1390, 6, 15.60, 288, 1, 1, 1),
    (N'Epres sajttorta', 990, 6, 18.00, 314, 1, 0, 1),
    (N'Erdei túró', 1190, 6, 15.20, 195, 1, 0, 0),
    (N'Eszterke', 1190, 6, 26.00, 228, 0, 0, 0),
    (N'Feri dobosa', 1190, 6, 21.00, 281, 1, 1, 0),
    (N'Gesztenye alagút', 1190, 6, 14.20, 157, 1, 1, 0),
    (N'Képviselőfánk', 1190, 4, 18.00, 169, 1, 0, 0),
    (N'Kerekerdő', 1190, 5, 16.80, 228, 1, 1, 0),
    (N'Kókuszgolyó', 690, 4, 29.00, 215, 1, 1, 0),
    (N'Kókuszos hókifli', 2100, 1, NULL, NULL, 1, 1, 1),
    (N'Kókuszos málnás tallér', 2100, 1, 23.15, 198, 1, 1, 1),
    (N'Madártej szelet', 1190, 6, 15.90, 155, 1, 1, 0),
    (N'Málnakrém szelet', 1190, 6, 14.40, 275, 1, 1, 0),
    (N'Málnás citromkrém', 1190, 5, 14.80, 275, 1, 1, 0),
    (N'Málnás kókusz mousse', 1190, 5, 10.60, NULL, 1, 1, 0),
    (N'Málnás linzervirág', 1150, 4, 23.40, 330, 1, 1, 1),
    (N'Málnás túró mousse', 1350, 5, 22.40, 186, 1, 0, 0),
    (N'Mangós sajttorta', 990, 6, 18.00, 314, 1, 0, 1),
    (N'Meggyes fehércsokis isler', 4200, 3, 45.00, 493, 0, 0, 1),
    (N'Nagyi Kedvence', 1350, 6, 11.90, NULL, 0, 0, 0),
    (N'Növényi sajtos sós pogácsa', 1900, 2, NULL, NULL, 1, 1, 0),
    (N'Oroszkrém', 1190, 6, 16.00, 248, 1, 1, 0),
    (N'Paleo Eszti', 1350, 6, 10.90, 268, 1, 1, 0),
    (N'Paleo Ferrero', 1350, 6, 27.00, 465, 1, 1, 0),
    (N'Paleo körtés diókrém', 1350, 5, 19.00, 249, 1, 1, 0),
    (N'Paleo málnás csoki mousse', 1350, 5, 18.00, 301, 1, 1, 0),
    (N'Puncstorta', 990, 6, 25.00, 226, 1, 1, 0),
    (N'Répatorta', 1190, 6, 18.00, 169, 1, 0, 0),
    (N'Részeges meggyes', 1190, 6, 13.80, 192, 1, 1, 0),
    (N'Rudi szelet', 1190, 6, 7.40, 99, 1, 0, 0),
    (N'Sacher', 1190, 6, 25.00, 296, 1, 1, 0),
    (N'Snickers sajttorta', 990, 6, 15.00, 259, 1, 0, 1),
    (N'Somlói revolúció', 1190, 6, 17.20, 333, 0, 0, 0),
    (N'Sós karamellás túrótorta', 1350, 6, 29.20, 229, 1, 0, 0),
    (N'Sós omlós pogácsa', 1900, 2, NULL, NULL, 1, 1, 0),
    (N'Szabolcsi almás mák', 1190, 6, 11.20, 135, 1, 1, 0),
    (N'Szamóca szelet', 990, 6, 11.00, 145, 1, 0, 0),
    (N'Tejmentes feketeerdő', 1350, 6, 17.00, 240, 1, 1, 0),
    (N'Tejmentes kókusztekercs', 290, 6, 20.00, 297, 1, 1, 0),
    (N'Tiramisu pohárkrém', 1190, 5, 19.00, 235, 0, 0, 0),
    (N'Tiramisu szelet', 1190, 6, 18.00, 169, 1, 0, 0),
    (N'Tojásmentes túrós pite', 990, 4, 36.00, 484, 1, 0, 1),
    (N'Túró rudi gömb', 820, 4, 11.50, 134, 0, 0, 1),
    (N'Vaníliás hókifli', 2100, 1, NULL, NULL, 1, 1, 1),
    (N'Vegán almás karamellás csoki', 1350, 4, 29.30, 119, 1, 1, 1),
    (N'Vegán almás pite', 990, 4, 36.00, 484, 1, 1, 1),
    (N'Vegán barackos islerke', 4200, 3, 45.00, 493, 1, 1, 1),
    (N'Vegán barackos linzike', 4200, 3, 46.00, 484, 1, 1, 1),
    (N'Vegán citromos málna', 1350, 6, 21.40, 217, 1, 1, 1),
    (N'Vegán diós szilvás linzike', 4200, 3, 46.00, 484, 1, 1, 1),
    (N'Vegán erdei sajttorta', 1290, 6, 21.00, 232, 1, 1, 1),
    (N'Vegán gesztenyegolyó', 820, 4, 11.00, 124, 1, 1, 1),
    (N'Vegán gesztenyepüré', 990, 5, 14.20, 157, 1, 1, 1),
    (N'Vegán habos meggyes', 1350, 6, 14.60, 223, 1, 1, 1),
    (N'Vegán mákos pite', 990, 4, 26.00, 484, 1, 1, 1),
    (N'Vegán meggyes bounty', 1350, 6, 32.60, 242, 1, 1, 1),
    (N'Vegán meggyes gesztenye', 1350, 6, 34.60, 189, 1, 1, 1),
    (N'Vegán meggyes kakaós linzer', 4200, 3, 36.00, 384, 1, 1, 1),
    (N'Vegán meggyes pite', 990, 4, 36.00, 484, 1, 1, 1),
    (N'Vegán nutellás sajttorta', 1290, 6, 26.00, 228, 1, 1, 1),
    (N'Vegán pilóta keksz', 390, 4, 34.80, 419, 1, 1, 1),
    (N'Vegán tejszínes vaníliás eper', 1350, 6, 25.70, 232, 1, 1, 1);

INSERT INTO allergens (name) VALUES
    (N'diófélék'),
    (N'földimogyoró'),
    (N'kén-dioxid'),
    (N'mandula'),
    (N'szója'),
    (N'szójalecitin'),
    (N'szójabab');

INSERT INTO product_allergens (product_id, allergen_id) VALUES
    (2, 6),
    (4, 5),
    (5, 6),
    (6, 6),
    (8, 6),
    (9, 2),
    (9, 6),
    (11, 6),
    (12, 5),
    (14, 5),
    (15, 1),
    (15, 5),
    (16, 6),
    (17, 7),
    (18, 6),
    (28, 7),
    (30, 4),
    (31, 5),
    (33, 1),
    (33, 4),
    (34, 2),
    (35, 1),
    (37, 4),
    (38, 1),
    (38, 6),
    (40, 6),
    (41, 6),
    (42, 2),
    (42, 6),
    (43, 1),
    (44, 4),
    (47, 6),
    (48, 6),
    (49, 3),
    (50, 6),
    (51, 6),
    (52, 1),
    (53, 6),
    (56, 1),
    (57, 6),
    (60, 1),
    (62, 6),
    (63, 6),
    (65, 1),
    (66, 6),
    (69, 1),
    (70, 2),
    (71, 6);
