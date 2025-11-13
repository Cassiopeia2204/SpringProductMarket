CREATE DATABASE SPRINGMVCDB DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci ;

USE SPRINGMVCDB;

CREATE TABLE IF NOT EXISTS product(
	p_productId VARCHAR(10) NOT NULL,
	p_pname VARCHAR(30),
	p_unitPrice  INTEGER,	
	p_description TEXT,
	p_manufacturer VARCHAR(20),
	p_category VARCHAR(20),
	p_unitsInStock LONG,		
	p_condition VARCHAR(20),
	p_fileName  VARCHAR(20),
	PRIMARY KEY (p_productId)
)DEFAULT CHARSET=utf8;

DELETE FROM product;
INSERT INTO product VALUES('P1234', 'iPhone 15', 1000000, '6.1-inch, 2556 x 1179 Super Retina XDR display, 48-megapixel iSight Camera', 'Apple','Smart Phone',1000, 'New', 'P1234.png');
INSERT INTO product VALUES('P1235','LG PC 그램', 1800000, '17-inch, AGLR OLED display, 13 Generation Intel Core processors', 'LG', 'Notebook', 1000, 'Refurbished', 'P1235.png'); 
INSERT INTO product VALUES('P1236', 'Galaxy Tab S9', 800000, '11-inch,  AMOLED display, Octa-Core processor', 'Samsung', 'Tablet', 1000, 'Old', 'P1236.png');