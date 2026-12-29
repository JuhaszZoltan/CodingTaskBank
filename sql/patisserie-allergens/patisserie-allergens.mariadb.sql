-- Mentes cukrászda: MariaDB (MySQL-ben is fut)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS patisserie_allergens;
CREATE DATABASE patisserie_allergens
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_hungarian_ci;
USE patisserie_allergens;

CREATE TABLE packagings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    price INT NOT NULL,
    packaging_id INT NOT NULL,
    carbohydrate DECIMAL(5, 2) NULL,
    calories INT NULL,
    lactose_free BOOLEAN NOT NULL,
    milk_free BOOLEAN NOT NULL,
    egg_free BOOLEAN NOT NULL,
    CONSTRAINT fk_products_packaging FOREIGN KEY (packaging_id) REFERENCES packagings (id)
);

CREATE TABLE allergens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE product_allergens (
    product_id INT NOT NULL,
    allergen_id INT NOT NULL,
    PRIMARY KEY (product_id, allergen_id),
    CONSTRAINT fk_product_allergens_product FOREIGN KEY (product_id) REFERENCES products (id),
    CONSTRAINT fk_product_allergens_allergen FOREIGN KEY (allergen_id) REFERENCES allergens (id)
);

INSERT INTO packagings (name) VALUES
    ('200g'),
    ('250g'),
    ('500g'),
    ('darab'),
    ('pohár'),
    ('szelet');

INSERT INTO products (name, price, packaging_id, carbohydrate, calories, lactose_free, milk_free, egg_free) VALUES
    ('Áfonyás citromos sajttorta', 1350, 6, 40.10, 248, TRUE, FALSE, FALSE),
    ('Almás krémes', 1390, 6, 24.80, 150, TRUE, TRUE, TRUE),
    ('Barackos köles', 1190, 6, 22.40, 236, TRUE, TRUE, FALSE),
    ('Baritúró', 1190, 6, 7.40, 99, TRUE, FALSE, FALSE),
    ('Belga csoki torta', 1350, 6, 20.00, 303, TRUE, TRUE, FALSE),
    ('Bounty éden', 1190, 6, 12.30, 146, TRUE, TRUE, FALSE),
    ('Diós hókifli', 2100, 1, NULL, NULL, TRUE, TRUE, TRUE),
    ('Duplacsokis tallér', 2100, 1, 23.15, 198, TRUE, TRUE, TRUE),
    ('Eklerfánk', 1150, 4, 18.00, 179, TRUE, FALSE, FALSE),
    ('Eperkrém szelet', 1190, 6, 14.50, 170, TRUE, TRUE, FALSE),
    ('Epres fehércsoki', 1390, 6, 15.60, 288, TRUE, TRUE, TRUE),
    ('Epres sajttorta', 990, 6, 18.00, 314, TRUE, FALSE, TRUE),
    ('Erdei túró', 1190, 6, 15.20, 195, TRUE, FALSE, FALSE),
    ('Eszterke', 1190, 6, 26.00, 228, FALSE, FALSE, FALSE),
    ('Feri dobosa', 1190, 6, 21.00, 281, TRUE, TRUE, FALSE),
    ('Gesztenye alagút', 1190, 6, 14.20, 157, TRUE, TRUE, FALSE),
    ('Képviselőfánk', 1190, 4, 18.00, 169, TRUE, FALSE, FALSE),
    ('Kerekerdő', 1190, 5, 16.80, 228, TRUE, TRUE, FALSE),
    ('Kókuszgolyó', 690, 4, 29.00, 215, TRUE, TRUE, FALSE),
    ('Kókuszos hókifli', 2100, 1, NULL, NULL, TRUE, TRUE, TRUE),
    ('Kókuszos málnás tallér', 2100, 1, 23.15, 198, TRUE, TRUE, TRUE),
    ('Madártej szelet', 1190, 6, 15.90, 155, TRUE, TRUE, FALSE),
    ('Málnakrém szelet', 1190, 6, 14.40, 275, TRUE, TRUE, FALSE),
    ('Málnás citromkrém', 1190, 5, 14.80, 275, TRUE, TRUE, FALSE),
    ('Málnás kókusz mousse', 1190, 5, 10.60, NULL, TRUE, TRUE, FALSE),
    ('Málnás linzervirág', 1150, 4, 23.40, 330, TRUE, TRUE, TRUE),
    ('Málnás túró mousse', 1350, 5, 22.40, 186, TRUE, FALSE, FALSE),
    ('Mangós sajttorta', 990, 6, 18.00, 314, TRUE, FALSE, TRUE),
    ('Meggyes fehércsokis isler', 4200, 3, 45.00, 493, FALSE, FALSE, TRUE),
    ('Nagyi Kedvence', 1350, 6, 11.90, NULL, FALSE, FALSE, FALSE),
    ('Növényi sajtos sós pogácsa', 1900, 2, NULL, NULL, TRUE, TRUE, FALSE),
    ('Oroszkrém', 1190, 6, 16.00, 248, TRUE, TRUE, FALSE),
    ('Paleo Eszti', 1350, 6, 10.90, 268, TRUE, TRUE, FALSE),
    ('Paleo Ferrero', 1350, 6, 27.00, 465, TRUE, TRUE, FALSE),
    ('Paleo körtés diókrém', 1350, 5, 19.00, 249, TRUE, TRUE, FALSE),
    ('Paleo málnás csoki mousse', 1350, 5, 18.00, 301, TRUE, TRUE, FALSE),
    ('Puncstorta', 990, 6, 25.00, 226, TRUE, TRUE, FALSE),
    ('Répatorta', 1190, 6, 18.00, 169, TRUE, FALSE, FALSE),
    ('Részeges meggyes', 1190, 6, 13.80, 192, TRUE, TRUE, FALSE),
    ('Rudi szelet', 1190, 6, 7.40, 99, TRUE, FALSE, FALSE),
    ('Sacher', 1190, 6, 25.00, 296, TRUE, TRUE, FALSE),
    ('Snickers sajttorta', 990, 6, 15.00, 259, TRUE, FALSE, TRUE),
    ('Somlói revolúció', 1190, 6, 17.20, 333, FALSE, FALSE, FALSE),
    ('Sós karamellás túrótorta', 1350, 6, 29.20, 229, TRUE, FALSE, FALSE),
    ('Sós omlós pogácsa', 1900, 2, NULL, NULL, TRUE, TRUE, FALSE),
    ('Szabolcsi almás mák', 1190, 6, 11.20, 135, TRUE, TRUE, FALSE),
    ('Szamóca szelet', 990, 6, 11.00, 145, TRUE, FALSE, FALSE),
    ('Tejmentes feketeerdő', 1350, 6, 17.00, 240, TRUE, TRUE, FALSE),
    ('Tejmentes kókusztekercs', 290, 6, 20.00, 297, TRUE, TRUE, FALSE),
    ('Tiramisu pohárkrém', 1190, 5, 19.00, 235, FALSE, FALSE, FALSE),
    ('Tiramisu szelet', 1190, 6, 18.00, 169, TRUE, FALSE, FALSE),
    ('Tojásmentes túrós pite', 990, 4, 36.00, 484, TRUE, FALSE, TRUE),
    ('Túró rudi gömb', 820, 4, 11.50, 134, FALSE, FALSE, TRUE),
    ('Vaníliás hókifli', 2100, 1, NULL, NULL, TRUE, TRUE, TRUE),
    ('Vegán almás karamellás csoki', 1350, 4, 29.30, 119, TRUE, TRUE, TRUE),
    ('Vegán almás pite', 990, 4, 36.00, 484, TRUE, TRUE, TRUE),
    ('Vegán barackos islerke', 4200, 3, 45.00, 493, TRUE, TRUE, TRUE),
    ('Vegán barackos linzike', 4200, 3, 46.00, 484, TRUE, TRUE, TRUE),
    ('Vegán citromos málna', 1350, 6, 21.40, 217, TRUE, TRUE, TRUE),
    ('Vegán diós szilvás linzike', 4200, 3, 46.00, 484, TRUE, TRUE, TRUE),
    ('Vegán erdei sajttorta', 1290, 6, 21.00, 232, TRUE, TRUE, TRUE),
    ('Vegán gesztenyegolyó', 820, 4, 11.00, 124, TRUE, TRUE, TRUE),
    ('Vegán gesztenyepüré', 990, 5, 14.20, 157, TRUE, TRUE, TRUE),
    ('Vegán habos meggyes', 1350, 6, 14.60, 223, TRUE, TRUE, TRUE),
    ('Vegán mákos pite', 990, 4, 26.00, 484, TRUE, TRUE, TRUE),
    ('Vegán meggyes bounty', 1350, 6, 32.60, 242, TRUE, TRUE, TRUE),
    ('Vegán meggyes gesztenye', 1350, 6, 34.60, 189, TRUE, TRUE, TRUE),
    ('Vegán meggyes kakaós linzer', 4200, 3, 36.00, 384, TRUE, TRUE, TRUE),
    ('Vegán meggyes pite', 990, 4, 36.00, 484, TRUE, TRUE, TRUE),
    ('Vegán nutellás sajttorta', 1290, 6, 26.00, 228, TRUE, TRUE, TRUE),
    ('Vegán pilóta keksz', 390, 4, 34.80, 419, TRUE, TRUE, TRUE),
    ('Vegán tejszínes vaníliás eper', 1350, 6, 25.70, 232, TRUE, TRUE, TRUE);

INSERT INTO allergens (name) VALUES
    ('diófélék'),
    ('földimogyoró'),
    ('kén-dioxid'),
    ('mandula'),
    ('szója'),
    ('szójalecitin'),
    ('szójabab');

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
