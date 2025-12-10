PRAGMA foreign_keys = ON;
BEGIN;

DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL,
    signup_date DATE NOT NULL,
    country TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price_usd REAL NOT NULL,
    inventory INTEGER NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    status TEXT NOT NULL,
    total_usd REAL NOT NULL,
    payment_method TEXT NOT NULL,
    shipping_country TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    item_price_usd REAL NOT NULL,
    PRIMARY KEY (order_id, product_id, item_price_usd, quantity),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE reviews (
    review_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    rating INTEGER NOT NULL,
    review_date DATE NOT NULL,
    comment TEXT,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO users (user_id, first_name, last_name, email, signup_date, country) VALUES
(1,'Alice','Chen','alice.chen@example.com','2024-01-05','USA'),
(2,'Ben','Patel','ben.patel@example.com','2024-01-12','USA'),
(3,'Carla','Gomez','carla.gomez@example.com','2024-02-03','Canada'),
(4,'Diego','Ramirez','diego.ramirez@example.com','2024-02-18','Mexico'),
(5,'Elena','Khan','elena.khan@example.com','2024-03-02','UK'),
(6,'Fred','Nguyen','fred.nguyen@example.com','2024-03-15','USA'),
(7,'Grace','Lee','grace.lee@example.com','2024-03-28','South Korea'),
(8,'Hassan','Ali','hassan.ali@example.com','2024-04-09','UAE'),
(9,'Isabel','Silva','isabel.silva@example.com','2024-04-21','Brazil'),
(10,'Jamal','Owens','jamal.owens@example.com','2024-05-04','USA'),
(11,'Karen','Smith','karen.smith@example.com','2024-05-17','USA'),
(12,'Liam','O''Connor','liam.oconnor@example.com','2024-05-29','Ireland'),
(13,'Mina','Tanaka','mina.tanaka@example.com','2024-06-10','Japan'),
(14,'Niko','Petrov','niko.petrov@example.com','2024-06-23','Bulgaria'),
(15,'Olivia','Martin','olivia.martin@example.com','2024-07-05','France'),
(16,'Paul','Richards','paul.richards@example.com','2024-07-18','USA'),
(17,'Quinn','Brown','quinn.brown@example.com','2024-07-31','Canada'),
(18,'Rosa','Diaz','rosa.diaz@example.com','2024-08-12','Spain'),
(19,'Samira','Haddad','samira.haddad@example.com','2024-08-25','Morocco'),
(20,'Toby','Walker','toby.walker@example.com','2024-09-06','Australia');

INSERT INTO products (product_id, name, category, price_usd, inventory) VALUES
(101,'Wireless Mouse','Electronics',24.99,320),
(102,'Mechanical Keyboard','Electronics',79.99,180),
(103,'USB-C Hub','Electronics',34.50,260),
(104,'Noise-Canceling Headphones','Electronics',129.00,140),
(105,'4K Monitor','Electronics',299.99,90),
(106,'Laptop Stand','Accessories',45.00,200),
(107,'Webcam 1080p','Electronics',59.95,150),
(108,'Ergonomic Chair','Furniture',189.00,75),
(109,'Desk Lamp','Home Office',39.99,220),
(110,'Portable SSD 1TB','Electronics',119.00,110),
(111,'Ceramic Mug','Home & Kitchen',12.00,400),
(112,'Stainless Water Bottle','Home & Kitchen',22.50,350),
(113,'Notebook Set','Stationery',9.99,500),
(114,'Gel Pen Pack','Stationery',7.50,480),
(115,'Wireless Charger','Electronics',29.99,210),
(116,'Smartwatch Band','Accessories',16.00,260),
(117,'Bluetooth Speaker','Electronics',54.00,130),
(118,'Travel Backpack','Accessories',74.99,160),
(119,'Yoga Mat','Fitness',25.00,190),
(120,'Foam Roller','Fitness',18.50,210);

INSERT INTO orders (order_id, user_id, order_date, status, total_usd, payment_method, shipping_country) VALUES
(5001,3,'2024-06-01','shipped',129.00,'card','Canada'),
(5002,1,'2024-06-03','shipped',49.98,'card','USA'),
(5003,7,'2024-06-04','processing',299.99,'paypal','South Korea'),
(5004,12,'2024-06-05','shipped',59.95,'card','Ireland'),
(5005,5,'2024-06-06','cancelled',299.99,'card','UK'),
(5006,9,'2024-06-07','shipped',74.99,'paypal','Brazil'),
(5007,14,'2024-06-08','delivered',189.00,'card','Bulgaria'),
(5008,10,'2024-06-09','delivered',108.00,'card','USA'),
(5009,2,'2024-06-10','shipped',37.50,'card','USA'),
(5010,6,'2024-06-11','shipped',119.00,'card','USA'),
(5011,15,'2024-06-12','processing',79.98,'card','France'),
(5012,8,'2024-06-13','delivered',90.00,'card','UAE'),
(5013,4,'2024-06-14','delivered',159.98,'card','Mexico'),
(5014,17,'2024-06-15','shipped',75.00,'card','Canada'),
(5015,20,'2024-06-16','delivered',59.98,'paypal','Australia'),
(5016,11,'2024-06-17','processing',120.00,'card','USA'),
(5017,13,'2024-06-18','shipped',67.50,'card','Japan'),
(5018,16,'2024-06-19','delivered',129.00,'card','USA'),
(5019,18,'2024-06-20','shipped',37.00,'card','Spain'),
(5020,19,'2024-06-21','delivered',39.96,'paypal','Morocco');

INSERT INTO order_items (order_id, product_id, quantity, item_price_usd) VALUES
(5001,104,1,129.00),
(5002,101,2,24.99),
(5003,105,1,299.99),
(5004,107,1,59.95),
(5005,105,1,299.99),
(5006,118,1,74.99),
(5007,108,1,189.00),
(5008,117,2,54.00),
(5009,114,5,7.50),
(5010,110,1,119.00),
(5011,109,2,39.99),
(5012,106,2,45.00),
(5013,102,2,79.99),
(5014,119,3,25.00),
(5015,115,2,29.99),
(5016,111,10,12.00),
(5017,112,3,22.50),
(5018,104,1,129.00),
(5019,120,2,18.50),
(5020,113,4,9.99);

INSERT INTO reviews (review_id, product_id, user_id, rating, review_date, comment) VALUES
(9001,101,1,5,'2024-06-08','Great mouse, very responsive.'),
(9002,105,5,4,'2024-06-10','Sharp display, colors pop.'),
(9003,118,9,5,'2024-06-12','Backpack fits everything for travel.'),
(9004,110,4,4,'2024-06-13','Fast drive, compact size.'),
(9005,108,14,5,'2024-06-15','Chair is comfortable for long hours.'),
(9006,115,2,4,'2024-06-16','Charges phone quickly.'),
(9007,117,20,4,'2024-06-17','Good sound for the price.'),
(9008,112,6,5,'2024-06-18','Keeps drinks cold all day.'),
(9009,102,13,5,'2024-06-19','Keys feel great for typing.'),
(9010,104,16,4,'2024-06-20','Cancels noise well on flights.'),
(9011,119,17,5,'2024-06-21','Non-slip and perfect thickness.'),
(9012,106,8,4,'2024-06-22','Sturdy stand, improves posture.'),
(9013,111,3,4,'2024-06-23','Nice mug, good handle.'),
(9014,103,10,3,'2024-06-24','Adds ports but gets warm.'),
(9015,120,18,4,'2024-06-25','Helps with muscle recovery.'),
(9016,109,15,5,'2024-06-26','Lamp has great brightness levels.'),
(9017,114,11,5,'2024-06-27','Smooth ink, lasts a while.'),
(9018,116,7,4,'2024-06-28','Band fits perfectly.'),
(9019,113,12,4,'2024-06-29','Great value notebooks.'),
(9020,107,19,4,'2024-06-30','Clear picture on calls.');

COMMIT;

