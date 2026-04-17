CREATE DATABASE ShopManager;
USE ShopManager ;
CREATE TABLE categories
(
category_id CHAR(5) NOT NULL PRIMARY KEY,
category_name VARCHAR(20) NOT NULL 
);
CREATE TABLE Product(
product_id CHAR(5) NOT NULL ,
product_name VARCHAR(50) NOT NULL UNIQUE,
price DECIMAL(10,2),
stock INT NOT NULL,
category_id CHAR(6) NOT NULL ,
foreign key(product_id)  REFERENCES categories(category_id)
);

INSERT INTO categories(category_id, category_name)
VALUE(`1`,`Điện tử`),(`2`, `Thời trang`);

INSERT INTO Product(product_id, product_name,price,stock,category_id)
VALUE(`C001`,`IPhone 15`,`250000000`,10,`1`),
(`C002`,`IPhone 15 pro`,`230000000`,10,`1`),
(`C003`,`Áo sơ mi nam`,`250000`,10,`2`),
(`C003`,`Áo sơ mi nữ`,`250000`,9,`2`)
;
SELECT * FROM categories;
SELECT * FROM Product;
SELECT price FROM Product WHERE product_id =`C001` ;
UPDATE price = 2600000;



