-- 1. Список поставщиков, поставляющих указанный товар, 
-- либо некоторый товар в объеме не менее заданного, за весь период или за указанный период
-- а) За весь период, по названию товара:

SELECT DISTINCT s.company_name, s.phone_number, s.email
FROM deliveries d
JOIN suppliers s ON d.id_supplier = s.id_supplier
JOIN products p ON d.id_product = p.id_product
WHERE p.product_name = 'Яблоки Гала';

-- б) Только те, кто поставил не менее определенного объема (например, 400):

SELECT s.company_name, SUM(d.quantity) AS total_quantity
FROM deliveries d
JOIN suppliers s ON d.id_supplier = s.id_supplier
JOIN products p ON d.id_product = p.id_product
WHERE p.product_name = 'Яблоки Гала'
GROUP BY s.company_name
HAVING SUM(d.quantity) >= 400;

SELECT s.company_name, SUM(d.quantity) AS total_quantity, p.product_name
FROM deliveries d
JOIN suppliers s ON d.id_supplier = s.id_supplier
JOIN products p ON d.id_product = p.id_product
GROUP BY s.company_name, p.product_name
HAVING SUM(d.quantity) >= 600;

-- в) За указанный период (например, с 2024-04-01 по 2024-04-30):

SELECT s.company_name, SUM(d.quantity) AS total_quantity
FROM deliveries d
JOIN suppliers s ON d.id_supplier = s.id_supplier
JOIN products p ON d.id_product = p.id_product
WHERE p.product_name = 'Яблоки Гала'
  AND d.date BETWEEN '2024-04-01' AND '2024-04-30'
GROUP BY s.company_name;

SELECT s.company_name, p.product_name, SUM(d.quantity) AS total_quantity
FROM deliveries d
JOIN suppliers s ON d.id_supplier = s.id_supplier
JOIN products p ON d.id_product = p.id_product
WHERE d.date BETWEEN '2024-04-01' AND '2024-04-30'
GROUP BY s.company_name, p.product_name
HAVING SUM(d.quantity) >= 400;

-- 2. Данные о наиболее активных покупателях (по количеству покупок/сумме)
-- а) По всем торговым точкам (топ-3):

SELECT c.surname, COUNT(s.id_sale) AS sale_count, SUM(s.quantity * s.price) AS total_spent
FROM sales s
JOIN customers c ON s.id_customer = c.id_customer
GROUP BY c.id_customer, c.surname
ORDER BY total_spent DESC
LIMIT 3;

-- б) По конкретной торговой точке (например, магазин с id = 1):

SELECT c.surname, COUNT(s.id_sale) AS sale_count, SUM(s.quantity * s.price) AS total_spent
FROM sales s
JOIN customers c ON s.id_customer = c.id_customer
WHERE s.id_shop = 1
GROUP BY c.id_customer, c.surname
ORDER BY total_spent DESC
LIMIT 3;

-- в) По магазинам, отобранным по адресу (приближение к фильтру по типу):
-- Тип магазина отсутствует в исходной схеме; адрес не является его заменой.

SELECT c.surname, COUNT(s.id_sale) AS sale_count, SUM(s.quantity * s.price) AS total_spent
FROM sales s
JOIN customers c ON s.id_customer = c.id_customer
JOIN shops sh ON s.id_shop = sh.id_shop
WHERE sh.address LIKE '%Мира%'
GROUP BY c.id_customer, c.surname
ORDER BY total_spent DESC
LIMIT 3;

-- 3. Сведения об объеме и ценах на указанный товар
-- а) По всем торговым точкам:
SELECT sh.address, SUM(s.quantity) AS total_quantity, AVG(s.price) AS avg_price
FROM sales s
JOIN shops sh ON s.id_shop = sh.id_shop
JOIN products p ON s.id_product = p.id_product
WHERE p.product_name = 'Яблоки Гала'
GROUP BY sh.address;

-- б) По магазинам, отобранным по адресу:
SELECT sh.address, SUM(s.quantity) AS total_quantity, AVG(s.price) AS avg_price
FROM sales s
JOIN shops sh ON s.id_shop = sh.id_shop
JOIN products p ON s.id_product = p.id_product
WHERE p.product_name = 'Молоко 2,5%'
  AND sh.address LIKE '%Ленина%'
GROUP BY sh.address;

-- в) По конкретной торговой точке (id_shop = 1):

SELECT sh.address, SUM(s.quantity) AS total_quantity, AVG(s.price) AS avg_price
FROM sales s
JOIN shops sh ON s.id_shop = sh.id_shop
JOIN products p ON s.id_product = p.id_product
WHERE p.product_name = 'Яблоки Гала' AND sh.id_shop = 1
GROUP BY sh.address;

SELECT sh.address, p.product_name, SUM(s.quantity) AS total_quantity, AVG(s.price) AS avg_price
FROM sales s
JOIN shops sh ON s.id_shop = sh.id_shop
JOIN products p ON s.id_product = p.id_product
WHERE sh.id_shop = 1
GROUP BY sh.address, p.product_name;

-- 4. Список поставок определенного товара указанным поставщиком за все время
SELECT d.date, d.quantity, d.price
FROM deliveries d
JOIN suppliers s ON d.id_supplier = s.id_supplier
JOIN products p ON d.id_product = p.id_product
WHERE s.company_name = 'ООО "Фрукты-Юг"' AND p.product_name = 'Яблоки Гала'
ORDER BY d.date;

-- 5. Список количества работников в каждом зале определенного магазина
SELECT h.hall_num, h.area_hall, h.employee_count
FROM halls h
WHERE h.id_shop = 1;
