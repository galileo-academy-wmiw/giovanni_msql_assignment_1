-- creates table for customers

CREATE TABLE Klanten (
    klant_id INT AUTO_INCREMENT PRIMARY KEY,
    voornaam VARCHAR(100) NOT NULL,
    achternaam VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    adres VARCHAR(255)
);

-- creates table for products
CREATE TABLE Producten (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    naam VARCHAR(150) NOT NULL,
    beschrijving TEXT,
    prijs DECIMAL(10,2) NOT NULL,
    voorraad INT NOT NULL
);


-- creates table for orders
CREATE TABLE Bestellingen (
    bestelling_id INT AUTO_INCREMENT PRIMARY KEY,
    klant_id INT NOT NULL,
    datum DATE NOT NULL,
    FOREIGN KEY (klant_id) REFERENCES Klanten(klant_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- creates table for order details
CREATE TABLE BestellingDetails (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    bestelling_id INT NOT NULL,
    product_id INT NOT NULL,
    aantal INT NOT NULL,
    totaalprijs DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (bestelling_id) REFERENCES Bestellingen(bestelling_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Producten(product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- adds new customers into the database
INSERT INTO Klanten (voornaam, achternaam, email, adres)
VALUES
('Jan', 'Jansen', 'jan.jansen@example.com', 'Kerkstraat 12, Amsterdam'),
('Sophie', 'Vermeer', 'sophie.vermeer@example.com', 'Marktplein 4, Rotterdam'),
('Mohamed', 'El Amrani', 'mohamed.amrani@example.com', 'Lindelaan 89, Utrecht'),
('Lisa', 'De Vries', 'lisa.devries@example.com', 'Dorpstraat 22, Den Haag'),
('Thomas', 'Bakker', 'thomas.bakker@example.com', 'Boslaan 15, Eindhoven'),
('Anna', 'Smit', 'anna.smit@example.com', 'Groenewoud 3, Groningen'),
('Mark', 'Visser', 'mark.visser@example.com', 'Houtstraat 7, Haarlem'),
('Karin', 'Bos', 'karin.bos@example.com', 'Heuvel 10, Maastricht'),
('Pieter', 'van Dijk', 'pieter.vandijk@example.com', 'Rijnstraat 2, Leiden'),
('Emma', 'Groen', 'emma.groen@example.com', 'Nijverheidstraat 8, Nijmegen'),
('Bas', 'Kuiper', 'bas.kuiper@example.com', 'Oeverstraat 5, Zwolle'),
('Noor', 'van den Berg', 'noor.vandenberg@example.com', 'Spoorlaan 11, Tilburg'),
('Ruben', 'Maas', 'ruben.maas@example.com', 'Havenkade 6, Almere'),
('Iris', 'Peters', 'iris.peters@example.com', 'Kerkplein 1, Breda'),
('Alex', 'de Lange', 'alex.delange@example.com', 'Stationsweg 20, Enschede');

-- adds new available products into the database
INSERT INTO Producten (naam, beschrijving, prijs, voorraad)
VALUES
('Laptop Pro 15"', 'Krachtige laptop met 16GB RAM', 1299.99, 12),
('Bluetooth Koptelefoon', 'Draadloze noise-cancelling koptelefoon', 199.95, 50),
('Mechanisch Toetsenbord', 'RGB toetsenbord met brown switches', 89.50, 34),
('4K Monitor 27"', 'UHD-monitor met hoge verversingssnelheid', 349.00, 20),
('USB-C Kabel 1m', 'Snellaadkabel compatibel met alle USB-C apparaten', 12.99, 120),
('Smartphone X', 'Flagship smartphone met 128GB opslag', 999.00, 25),
('Tablet S', '10" tablet met stylus-ondersteuning', 499.00, 30),
('Wireless Mouse', 'Ergonomische draadloze muis', 29.99, 200),
('Webcam HD', 'Full HD webcam voor videovergaderingen', 69.99, 40),
('External SSD 1TB', 'Snelle externe SSD, 1TB', 159.99, 60),
('Laser Printer', 'Snel zwart-wit laserprinter voor kantoor', 199.00, 15),
('Office Chair Ergonomic', 'Comfortabele bureaustoel met lendensteun', 249.00, 10),
('Monitor 24"', '24 inch Full HD monitor', 179.00, 25),
('Docking Station USB-C', 'Multiport docking station voor laptops', 89.99, 18),
('Smart Speaker', 'Slimme speaker met spraakassistent', 59.99, 80),
('32GB RAM stick DDR5', 'Snelle memorykaart voor in de PC', 159.99, 60);

-- adds new orders into the database
INSERT INTO Bestellingen (bestelling_id, klant_id, datum)
VALUES
(1, 1, '2025-01-12'),
(2, 2, '2025-01-28'),
(3, 1, '2025-02-03'),
(4, 4, '2025-02-17'),
(5, 3, '2025-03-01'),
(6, 5, '2025-03-12'),
(7, 2, '2025-01-05'),
(8, 4, '2025-02-22'),
(9, 1, '2025-03-18'),
(10, 3, '2025-01-20'),
(11, 5, '2025-02-11'),
(12, 2, '2025-03-27'),
(13, 4, '2025-01-09'),
(14, 1, '2025-02-14'),
(15, 3, '2025-03-22'),
(16, 6, '2025-01-29'),
(17, 7, '2025-02-02'),
(18, 8, '2025-02-10'),
(19, 9, '2025-03-05'),
(20, 10, '2025-03-11'),
(21, 11, '2025-01-08'),
(22, 12, '2025-02-20'),
(23, 13, '2025-03-15'),
(24, 14, '2025-01-18'),
(25, 15, '2025-02-25');

-- adds order information into order details
INSERT INTO BestellingDetails (bestelling_id, product_id, aantal, totaalprijs)
VALUES

-- Order 1 (klant 1)
(1, 1, 1, 1299.99),
(1, 5, 2, 25.98),

-- Order 2 (klant 2)
(2, 2, 1, 199.95),
(2, 3, 1, 89.50),

-- Order 3 (klant 3)
(3, 4, 1, 349.00),

-- Order 4 (klant 4)
(4, 5, 3, 38.97),
(4, 2, 1, 199.95),

-- Order 5 (klant 5)
(5, 1, 1, 1299.99),
(5, 3, 2, 179.00),

-- Order 6 (klant 6)
(6, 6, 1, 999.00),
(6, 8, 1, 29.99),

-- Order 7 (klant 7)
(7, 7, 1, 499.00),
(7, 14, 1, 89.99),

-- Order 8 (klant 8)
(8, 10, 2, 319.98),
(8, 9, 1, 69.99),

-- Order 9 (klant 9)
(9, 11, 1, 199.00),
(9, 12, 1, 249.00),

-- Order 10 (klant 10)
(10, 13, 2, 358.00),
(10, 5, 5, 64.95),

-- Order 11 (klant 11)
(11, 15, 3, 179.97),

-- Order 12 (klant 12)
(12, 1, 1, 1299.99),
(12, 10, 1, 159.99),

-- Order 13 (klant 13)
(13, 2, 2, 399.90),
(13, 3, 1, 89.50),

-- Order 14 (klant 14)
(14, 7, 1, 499.00),
(14, 15, 2, 119.98),

-- Order 15 (klant 15)
(15, 14, 1, 89.99),
(15, 8, 2, 59.98),
(15, 5, 1, 12.99),

-- Order 16 (klant 6)
(16, 6, 1, 999.00),
(16, 8, 1, 29.99),

-- Order 17 (klant 7)
(17, 7, 1, 499.00),
(17, 14, 1, 89.99),

-- Order 18 (klant 8)
(18, 10, 2, 319.98),
(18, 9, 1, 69.99),

-- Order 19 (klant 9)
(19, 11, 1, 199.00),
(19, 12, 1, 249.00),

-- Order 20 (klant 10)
(20, 13, 2, 358.00),
(20, 5, 5, 64.95),

-- Order 21 (klant 11)
(21, 15, 3, 179.97),

-- Order 22 (klant 12)
(22, 1, 1, 1299.99),
(22, 10, 1, 159.99),

-- Order 23 (klant 13)
(23, 2, 2, 399.90),
(23, 3, 1, 89.50),

-- Order 24 (klant 14)
(24, 7, 1, 499.00),
(24, 15, 2, 119.98),

-- Order 25 (klant 15)
(25, 14, 1, 89.99),
(25, 8, 2, 59.98),
(25, 5, 1, 12.99);


-- Query to update a product's price
UPDATE Producten
SET prijs = 179.95
WHERE product_id = 2;

-- Query to update customer's address
UPDATE Klanten
SET adres = 'Nieuweweg 55, Utrecht'
WHERE klant_id = 3;

-- Query to Delete a product
DELETE FROM Producten
WHERE product_id = 5;

-- Queries to retrieve various customer and order data
-- Retrieve all customers, products, orders, and order details
-- These SELECT statements fetch all records from the respective tables
-- allowing for a complete view of the data stored in each table
-- The asterisk (*) indicates that all columns should be selected
SELECT * FROM Klanten;
SELECT * FROM Producten;
SELECT * FROM Bestellingen;
SELECT * FROM BestellingDetails;

-- Query to find all customers from Amsterdam
-- The WHERE clause filters addresses containing 'Amsterdam'
-- ensuring only customers from that city are returned
-- The '%' wildcard allows for any characters before or after 'Amsterdam'
SELECT *
FROM Klanten
WHERE adres LIKE '%Amsterdam%';

-- Query to find all products in stock
-- The WHERE clause filters products with voorraad greater than 0
-- ensuring only products that are currently available are returned
SELECT *
FROM Producten
WHERE voorraad > 0;

-- Query to find all orders placed after January 15, 2025
-- The WHERE clause filters orders with datum greater than '2025-01-15'
-- ensuring only orders placed after this date are returned
SELECT *
FROM Bestellingen
WHERE datum > '2025-01-15';

-- Query to find all products with a price greater than 200, ordered by name ascending
-- The WHERE clause filters products with prijs > 200
-- The ORDER BY clause sorts the results by naam in ascending order
SELECT *
FROM Producten
WHERE prijs > 200
ORDER BY naam ASC;


-- Query to display total amount spent per order along with customer name and order date
-- Using JOINs to combine Bestellingen, Klanten, and BestellingDetails
-- Grouping by bestelling_id to aggregate total spent per order
-- Ordering results by bestelling_id for clarity
-- The SUM function calculates the total amount spent on each order
-- The GROUP BY clause groups results by bestelling_id, klant_naam, and datum
-- The ORDER BY clause sorts the results by bestelling_id
-- ensuring the orders are displayed in order of their IDs
-- The CONCAT function combines voornaam and achternaam into a single klant_naam field
-- The result is aliased as 'totaal_bestelbedrag' for clarity
SELECT 
    b.bestelling_id,
    CONCAT(k.voornaam, ' ', k.achternaam) AS klant_naam,
    b.datum,
    SUM(d.totaalprijs) AS totaal_bestelbedrag
FROM Bestellingen b
JOIN Klanten k 
    ON b.klant_id = k.klant_id
JOIN BestellingDetails d 
    ON b.bestelling_id = d.bestelling_id
GROUP BY 
    b.bestelling_id,
    klant_naam,
    b.datum
ORDER BY 
    b.bestelling_id;


-- Query to find all products with 'monitor' or 'screen' in the name
-- Using the LIKE operator with wildcards to match partial strings
-- The OR operator combines the two conditions to find products matching either term
-- The result will include any product names containing 'monitor' or 'screen'
-- ensuring a comprehensive search for related products
-- The '%' wildcard allows for any characters before or after the search term
SELECT *
FROM Producten
WHERE naam LIKE '%monitor%'
   OR naam LIKE '%screen%';


-- Query to display total number of customers
-- The COUNT function counts all entries in the Klanten table
-- The result is aliased as 'totaal_klanten' for clarity
SELECT COUNT(*) AS totaal_klanten
FROM Klanten;

-- Query to display average price of all products
-- Formatting the average price as currency with Euro symbol
-- The AVG function calculates the average price from the prijs column
-- The CONCAT function is used to prepend the Euro symbol
-- The FORMAT function formats the number to 2 decimal places
-- The result is aliased as 'gemiddelde_productprijs' for clarity
SELECT CONCAT('€ ', FORMAT(AVG(prijs), 2)) AS gemiddelde_productprijs
FROM Producten;


-- Query to display number of orders per customer
-- Using LEFT JOIN to include customers with zero orders
-- Grouping by klant_id to aggregate order counts
-- Ordering results by aantal_bestellingen in descending order
-- The COUNT function counts the number of orders per customer
-- The GROUP BY clause groups results by klant_id and klant_naam
-- The ORDER BY clause sorts the results by aantal_bestellingen in descending order
-- ensuring the customers with the most orders appear first
-- The CONCAT function combines voornaam and achternaam into a single klant_naam field
-- The LEFT JOIN ensures all customers are included, even those without orders
-- The result is aliased as 'aantal_bestellingen' for clarity
SELECT 
    k.klant_id,
    CONCAT(k.voornaam, ' ', k.achternaam) AS klant_naam,
    COUNT(b.bestelling_id) AS aantal_bestellingen
FROM Klanten k
LEFT JOIN Bestellingen b 
    ON k.klant_id = b.klant_id
GROUP BY 
    k.klant_id, klant_naam
ORDER BY 
    aantal_bestellingen DESC;
   

-- Total revenue from all orders
-- Summing totaalprijs from BestellingDetails
-- Formatting the result as currency with Euro symbol
-- The SUM function calculates the total revenue
-- The CONCAT function is used to prepend the Euro symbol
-- The FORMAT function formats the number to 2 decimal places
-- The result is aliased as 'totale_omzet' for clarity
SELECT CONCAT('€ ', FORMAT(SUM(totaalprijs), 2)) AS totale_omzet
FROM BestellingDetails;


-- Adding a category column to the Producten table
-- The new column 'categorie' will store the category name as a string
-- The VARCHAR(50) data type is chosen to allow for a variety of category names
-- After adding the column, we will update existing products with appropriate categories
ALTER TABLE Producten
ADD categorie VARCHAR(50);

-- Laptop
UPDATE Producten SET categorie = 'Laptop'
WHERE naam = 'Laptop Pro 15"';

-- Audio
UPDATE Producten SET categorie = 'Audio'
WHERE naam IN ('Bluetooth Koptelefoon', 'Smart Speaker');

-- Toetsenbord
UPDATE Producten SET categorie = 'Toetsenbord'
WHERE naam = 'Mechanisch Toetsenbord';

-- Monitors
UPDATE Producten SET categorie = 'Monitor'
WHERE naam IN ('4K Monitor 27"', 'Monitor 24"');

-- Cables & Docking stations
UPDATE Producten SET categorie = 'Kabels'
WHERE naam IN ('USB-C Kabel 1m', 'Docking Station USB-C');

-- Mobile devices
UPDATE Producten SET categorie = 'Mobiel'
WHERE naam IN ('Smartphone X', 'Tablet S');

-- Peripherals
UPDATE Producten SET categorie = 'Peripherals'
WHERE naam IN ('Wireless Mouse', 'Webcam HD', 'External SSD 1TB');

-- Office equipment
UPDATE Producten SET categorie = 'Kantoor'
WHERE naam IN ('Laser Printer', 'Office Chair Ergonomic');

-- Hardware
UPDATE Producten SET categorie = 'Hardware'
WHERE naam = '32GB RAM stick DDR5';

-- Query to count products per category
-- Grouping by category and ordering by count descending
-- This provides insight into product distribution across categories
-- The COUNT function counts the number of products in each category
-- The GROUP BY clause groups results by category
-- The ORDER BY clause sorts the results by the count in descending order
-- ensuring the most populated categories appear first
SELECT 
    categorie,
    COUNT(*) AS aantal_producten
FROM Producten
GROUP BY categorie
ORDER BY aantal_producten DESC;

-- Query to find total stock value per category
-- Stock value is calculated as prijs * voorraad
-- Filtering categories with total stock value >= 5000
-- Ordering results by total stock value in descending order
-- Using HAVING clause to filter aggregated results
-- This ensures only categories meeting the criteria are displayed
-- The SUM function calculates the total stock value for each category
-- The GROUP BY clause groups results by category
SELECT 
    categorie,
    SUM(prijs * voorraad) AS totaal_bedrag
FROM Producten
GROUP BY categorie
HAVING SUM(prijs * voorraad) >= 5000
ORDER BY totaal_bedrag DESC;

-- Query to display in depth order details for specific customers
-- Using JOINs to combine Klanten, Bestellingen, BestellingDetails, and Producten
-- Filtering for customer 'Jan Jansen'
-- Ordering results by bestelling_id and detail_id for clarity
-- Calculating total order amount using a subquery
-- for each bestelling_id
-- The subquery sums totaalprijs from BestellingDetails for each bestelling_id
-- This provides the total amount spent on that order
-- The main query retrieves customer name, order details, and product names
SELECT 
    CONCAT(k.voornaam, ' ', k.achternaam) AS klant_naam,
    b.bestelling_id,
    b.datum AS bestel_datum,
    p.naam AS product_naam,
    d.aantal,
    d.totaalprijs AS regel_totaal,
    (
        SELECT SUM(d2.totaalprijs)
        FROM BestellingDetails d2
        WHERE d2.bestelling_id = b.bestelling_id
    ) AS totaal_order_bedrag
FROM Klanten k
JOIN Bestellingen b 
    ON k.klant_id = b.klant_id
JOIN BestellingDetails d
    ON b.bestelling_id = d.bestelling_id
JOIN Producten p
    ON d.product_id = p.product_id
WHERE k.voornaam = 'Jan'
  AND k.achternaam = 'Jansen'
ORDER BY b.bestelling_id, d.detail_id;

-- Query to search total amount spent by each customer
-- Using JOINs to combine Klanten, Bestellingen, and BestellingDetails
-- Grouping by klant_id to aggregate total spent per customer
-- Ordering results by total spent in descending order
SELECT 
    k.klant_id,
    CONCAT(k.voornaam, ' ', k.achternaam) AS klant_naam,
    SUM(d.totaalprijs) AS totaal_besteld_bedrag
FROM Klanten k
JOIN Bestellingen b 
    ON k.klant_id = b.klant_id
JOIN BestellingDetails d 
    ON b.bestelling_id = d.bestelling_id
GROUP BY 
    k.klant_id, klant_naam
ORDER BY 
    totaal_besteld_bedrag DESC;

-- Query to search customers with more than one order
-- Using a subquery to filter customers based on order count
-- The subquery groups by klant_id and uses HAVING to filter those with COUNT(*) > 1
-- The outer query retrieves customer details and counts their orders
SELECT 
    k.klant_id,
    CONCAT(k.voornaam, ' ', k.achternaam) AS klant_naam,
    (
        SELECT COUNT(*)
        FROM Bestellingen b
        WHERE b.klant_id = k.klant_id
    ) AS aantal_bestellingen
FROM Klanten k
WHERE k.klant_id IN (
    SELECT klant_id
    FROM Bestellingen
    GROUP BY klant_id
    HAVING COUNT(*) > 1
);

-- Query to search for products that have never been ordered
-- Using LEFT JOIN to find products without matching order details
-- These products have no entries in BestellingDetails
-- Thus, we filter where d.product_id IS NULL
-- This indicates no orders exist for those products
SELECT 
    p.product_id,
    p.naam,
    p.categorie,
    p.prijs,
    p.voorraad
FROM Producten p
LEFT JOIN BestellingDetails d
    ON p.product_id = d.product_id
WHERE d.product_id IS NULL;
