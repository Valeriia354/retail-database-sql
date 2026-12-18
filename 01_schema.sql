-- 1. Магазины
CREATE TABLE shops 
(
    id_shop SERIAL PRIMARY KEY,
    address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(100),
    area NUMERIC(10,2),
    utilities_cost NUMERIC(10,2)
);

-- 2. Залы
CREATE TABLE halls 
(
    id_hall SERIAL PRIMARY KEY,
    id_shop INTEGER REFERENCES shops(id_shop),
    hall_num VARCHAR(100),
    area_hall NUMERIC(10,2),
    employee_count INTEGER
);

-- 3. Поставщики
CREATE TABLE suppliers 
(
    id_supplier SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    phone_number VARCHAR(20),
    email VARCHAR(100)
);

-- 4. Товары
CREATE TABLE products 
(
    id_product SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL
);

-- 5. Покупатели
CREATE TABLE customers 
(
    id_customer SERIAL PRIMARY KEY,
    surname VARCHAR(255),
    phone_number VARCHAR(20),
    email VARCHAR(100),
    discount_card VARCHAR(50),
    discount_percent NUMERIC(5,2)
);

-- 6. Продажи
CREATE TABLE sales 
(
    id_sale SERIAL PRIMARY KEY,
    id_product INTEGER REFERENCES products(id_product),
    id_shop INTEGER REFERENCES shops(id_shop),
    id_customer INTEGER REFERENCES customers(id_customer),
    date DATE NOT NULL,
    quantity INTEGER,
    price NUMERIC(10,2)
);

-- 7. Поставки
CREATE TABLE deliveries 
(
    id_delivery SERIAL PRIMARY KEY,
    id_supplier INTEGER REFERENCES suppliers(id_supplier),
    id_product INTEGER REFERENCES products(id_product),
    date DATE NOT NULL,
    quantity INTEGER,
    price NUMERIC(10,2)
);

-- 8. Перемещение товаров между магазинами
CREATE TABLE transfers 
(
    id_transfer SERIAL PRIMARY KEY,
    id_product INTEGER REFERENCES products(id_product),
    from_shop INTEGER REFERENCES shops(id_shop),
    to_shop INTEGER REFERENCES shops(id_shop),
    date DATE NOT NULL,
    quantity INTEGER
);

-- 9. История цен на товары
CREATE TABLE product_prices 
(
    id_price SERIAL PRIMARY KEY,
    id_product INTEGER REFERENCES products(id_product),
    id_shop INTEGER REFERENCES shops(id_shop),
    date_from DATE NOT NULL,
    price NUMERIC(10,2)
);
