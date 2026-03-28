CREATE database Business;

CREATE TABLE Business.customers
 (
     cust_id      int primary key,
     name         varchar(25),
     email        varchar(25) UNIQUE,
     phone_number BIGINT,
     city         varchar(25),
     created_at_time   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE Business.customers;
  DESC Business.customers;
create table Business.products
 (
     product_id     int primary key,
     name           varchar(25),
     category       varchar(25),
     product_price    DECIMAL(10, 2) NOT NULL,
     stock_qty        int
 );
 DESC Business.products;
DROP TABLE Business.products;        
create table Business.orders
 (
     order_id       int primary key,
		 order_date     date not null,
		 Total_amount   int ,
		 customer_id    int REFERENCES customers(cust_id),-- Foreign Key enforce
     status         varchar(20)
 );
 DESC Business.orders;
 create table Business.order_items
 (
     order_item_id int primary key,
     order_id       int REFERENCES orders(order_id),
     product_id     int REFERENCES products(product_id),
     quantity       int,
     price          DECIMAL(10, 2)
 );
DESC Business.order_items;

INSERT INTO Business.customers VALUES (2, 'Sumit', 'er@gmail.com', 9099934523,'Pune',DEFAULT);
INSERT INTO Business.customers VALUES (3, 'Lalit', 'lalit@gmail.com', 9180934567,'Nashik',DEFAULT);
INSERT INTO Business.customers VALUES (4, 'Sunil Patil','sunil@gmail.com', 7890345672,'Mumbai', DEFAULT);
INSERT INTO Business. customers VALUES (5, 'Kathy','kathya@gmail.com',7988445566, 'Bandra Mumbai',DEFAULT);
INSERT INTO Business.customers VALUES (6, 'Onkar','onkar@gmail.com',8877665544, 'Kharadi Pune', DEFAULT);
INSERT INTO Business.customers VALUES (7, 'Rahul','rahul@gmail.com',7733456702, 'Shivajinagar Pune', DEFAULT);
INSERT INTO Business.customers VALUES (8, 'Priya','priya@gmail.com',7845902345, 'Deccan Pune', DEFAULT);
INSERT INTO Business.customers VALUES (9, 'Suresh','suresh@gmail.com',9145672389, 'Dadar Mumbai',DEFAULT );
INSERT INTO Business.customers VALUES (10, 'Deepa','deepa@gmail.com',8883456902 ,'Vashi Navi Mumbai', DEFAULT);
INSERT INTO Business.customers VALUES (11, 'Alok','alok@gmail.com',7734590234, 'Thane West',DEFAULT);
INSERT INTO Business.customers VALUES (12, 'Neha','neha@gmailcom',9834220045, 'Nerul Navi Mumbai', DEFAULT);
INSERT INTO Business.customers VALUES (13, 'Rajesh','rajesh@gmail.com',9934657302, 'Panvel', DEFAULT);
INSERT INTO Business.customers VALUES (14, 'Sonal','sonal@gmail.com',7756998833, 'Airoli Navi Mumbai', DEFAULT);
INSERT INTO Business.customers VALUES (15, 'Vikas','vikas@gmail.com',8934768709, 'Kalyan', DEFAULT);
INSERT INTO Business.customers VALUES (16, 'Anjali','anjali@gmail.com',9132658709, 'Dombivli', DEFAULT);
INSERT INTO Business.customers VALUES (17, 'Manoj','manoj@gmail.com',7890543212, 'Virar', DEFAULT);
INSERT INTO Business.customers VALUES (18, 'Pooja','pooja@gmail.com',9065873322, 'Nalasopara', DEFAULT);
INSERT INTO Business.customers VALUES (19, 'Rakesh','rakesh@gmail.com',6755449900, 'Vasai', DEFAULT);
INSERT INTO Business.customers VALUES (20, 'Sneha','sneha@gmail.com',9955773245, 'Mira Road', DEFAULT);
INSERT INTO Business.customers VALUES (21, 'Arun','arun@gmail.com',9177550034, 'Bhayandar', DEFAULT);

INSERT INTO Business.products VALUES (101, 'Laptop','Notebook', 50000, 20);
INSERT INTO Business.products VALUES (102, 'Mouse','wireless', 500,15);
INSERT INTO Business.products VALUES (103, 'Keyboard','wireless', 1000, 30);
INSERT INTO Business.products VALUES (104, 'Monitor', 'OLED',15000, 20);
INSERT INTO Business.products VALUES (105, 'Webcam','wireless',2000, 15);
INSERT INTO Business.products VALUES (106, 'Printer','Laser', 8000, 30);
INSERT INTO Business.products VALUES (107, 'Scanner','flatbed', 6000, 15);
INSERT INTO Business.products VALUES (108, 'Router','wireless', 3000, 20);
INSERT INTO Business.products VALUES (109, 'External Hard Drive','HDDs', 4000, 25);
INSERT INTO Business.products VALUES (110, 'USB Drive','USB-A', 500, 20);

INSERT INTO Business.orders VALUES (10003, '2025-07-10', 1000, 2, 'completed');
INSERT INTO Business.orders VALUES (10004, '2025-07-10', 2000, 3, 'completed');
INSERT INTO Business.orders VALUES (10005, '11-jul-2025', 1500, 4, 'completed');
INSERT INTO Business.orders VALUES (10006, '12-jul-2025', 500, 5, 'completed');
INSERT INTO Business.orders VALUES (10007, '12-jul-2025', 3000, 6,'completed');
INSERT INTO Business.orders VALUES (10008, '13-jul-2025', 2500, 7,'completed');
INSERT INTO Business.orders VALUES (10009, '13-jul-2025', 1200, 8,'completed');
INSERT INTO Business.orders VALUES (10010, '14-jul-2025', 800, 9,'completed');
INSERT INTO Business.orders VALUES (10011, '14-jul-2025', 4000, 10,'completed');
INSERT INTO Business.orders VALUES (10012, '15-jul-2025', 3500, 11,'completed');
INSERT INTO Business.orders VALUES (10013, '15-jul-2025', 1800, 12,'completed');
INSERT INTO Business.orders VALUES (10014, '16-jul-2025', 700, 13,'completed');
INSERT INTO Business.orders VALUES (10015, '16-jul-2025', 4500, 14,'completed');
INSERT INTO Business.orders VALUES (10016, '17-jul-2025', 3200, 15,'completed');
INSERT INTO Business.orders VALUES (10017, '17-jul-2025', 2100, 16,'completed');
INSERT INTO Business.orders VALUES (10018, '18-jul-2025', 900, 17,'completed');
INSERT INTO Business.orders VALUES (10019, '18-jul-2025', 5000, 18,'completed');
INSERT INTO Business.orders VALUES (10020, '19-jul-2025', 2800, 19,'completed');
INSERT INTO Business.orders VALUES (10021, '19-jul-2025', 1600, 20,'completed');
INSERT INTO Business.orders VALUES (10022, '20-jul-2025', 1100, 21,'completed');
INSERT INTO Business.orders VALUES (10023, '20-jul-2025', 4200, 2,'completed');
INSERT INTO Business.orders VALUES (10024, '21-jul-2025', 3800, 3,'completed');
INSERT INTO Business.orders VALUES (10025, '21-jul-2025', 2400, 4,'completed');
INSERT INTO Business.orders VALUES (10026, '22-jul-2025', 600, 5,'completed');
INSERT INTO Business.orders VALUES (10027, '22-jul-2025', 3100, 6,'completed');
INSERT INTO Business.orders VALUES (10028, '23-jul-2025', 2700, 7,'completed');
INSERT INTO Business.orders VALUES (10029, '23-jul-2025', 1300, 8,'completed');
INSERT INTO Business.orders VALUES (10030, '24-jul-2025', 1000, 9,'completed');
INSERT INTO Business.orders VALUES (10031, '24-jul-2025', 4700, 10,'completed');
INSERT INTO Business.orders VALUES (10032, '25-jul-2025', 3300, 11,'completed');


INSERT INTO Business.order_items VALUES (201,10003,102,1,500);
INSERT INTO Business.order_items VALUES (202,10004,103,2,2000);
INSERT INTO Business.order_items VALUES (203,10005,104,1,15000);
INSERT INTO Business.order_items VALUES (204,10006,105,2,4000);
INSERT INTO Business.order_items VALUES (205,10007,106,2,16000);
INSERT INTO Business.order_items VALUES (206,10008,107,1,6000);
INSERT INTO Business.order_items VALUES (207,10009,108,1,500);
INSERT INTO Business.order_items VALUES (208,10010,109,1,4000);
INSERT INTO Business.order_items VALUES (209,10011,110,1,500);
INSERT INTO Business.order_items VALUES (210,10012,101,1,50000);
INSERT INTO Business.order_items VALUES (211,10013,102,2,1000);
INSERT INTO Business.order_items VALUES (212,10014,103,4,4000);
INSERT INTO Business.order_items VALUES (213,10015,104,2,30000);
INSERT INTO Business.order_items VALUES (214,10016,105,1,2000);
INSERT INTO Business.order_items VALUES (215,10017,106,1,8000);
INSERT INTO Business.order_items VALUES (216,10018,107,2,12000);
INSERT INTO Business.order_items VALUES (217,10019,108,2,6000);
INSERT INTO Business.order_items VALUES (218,10020,109,2,8000);
INSERT INTO Business.order_items VALUES (219,10021,110,2,1000);
INSERT INTO Business.order_items VALUES (220,10022,101,3,150000);
INSERT INTO Business.order_items VALUES (221,10023,102,4,2000);
INSERT INTO Business.order_items VALUES (222,10024,103,1,1000);
INSERT INTO Business.order_items VALUES (223,10025,104,1,15000);
INSERT INTO Business.order_items VALUES (224,10026,105,3,6000);
INSERT INTO Business.order_items VALUES (225,10027,106,3,24000);
INSERT INTO Business.order_items VALUES (226,10028,107,1,6000);
INSERT INTO Business.order_items VALUES (227,10029,108,1,3000);
INSERT INTO Business.order_items VALUES (228,10020,109,1,4000);
INSERT INTO Business.order_items VALUES (229,10031,110,1,500);
INSERT INTO Business.order_items VALUES (230,10032,101,2,100000);


USE Business;

DELIMITER $$

CREATE TRIGGER check_and_reduce_stock
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    -- Your trigger logic goes here.
    -- Example: Check stock and potentially raise an error or adjust values
    IF NEW.quantity > (SELECT stock_qty FROM Business.products WHERE product_id = NEW.product_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock level';
    END IF;
    -- More statements can follow, delimited by ;
END$$

DELIMITER ;


DELIMITER $$

-- 1. Trigger for INSERT
CREATE TRIGGER trg_update_total_insert
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE orders 
    SET total_amount = (
        SELECT COALESCE(SUM(quantity * price), 0) 
        FROM order_items 
        WHERE order_id = NEW.order_id
    )
    WHERE order_id = NEW.order_id;
END$$

-- 2. Trigger for UPDATE
CREATE TRIGGER trg_update_total_update
AFTER UPDATE ON order_items
FOR EACH ROW
BEGIN
    -- Update new order
    UPDATE orders 
    SET total_amount = (
        SELECT COALESCE(SUM(quantity * price), 0) 
        FROM order_items 
        WHERE order_id = NEW.order_id
    )
    WHERE order_id = NEW.order_id;
    
    -- If order_id changed, update old order as well
    IF OLD.order_id <> NEW.order_id THEN
        UPDATE orders 
        SET total_amount = (
            SELECT COALESCE(SUM(quantity * price), 0) 
            FROM order_items 
            WHERE order_id = OLD.order_id
        )
        WHERE order_id = OLD.order_id;
    END IF;
END$$

-- 3. Trigger for DELETE
CREATE TRIGGER trg_update_total_delete
AFTER DELETE ON order_items
FOR EACH ROW
BEGIN
    UPDATE orders 
    SET total_amount = (
        SELECT COALESCE(SUM(quantity * price), 0) 
        FROM order_items 
        WHERE order_id = OLD.order_id
    )
    WHERE order_id = OLD.order_id;
END$$

DELIMITER ;


DELIMITER //

CREATE TRIGGER trg_prevent_cancel
BEFORE UPDATE ON orders
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' AND NEW.status = 'Cancelled' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot cancel a completed order';
    END IF;
END;
//

DELIMITER ;



DELIMITER $$

CREATE PROCEDURE validate_order(
    IN p_email VARCHAR(255),
    IN p_phone VARCHAR(20),
    IN p_quantity INT,
    IN p_price DECIMAL(10,2),
    IN p_stock_qty INT,
    IN p_status VARCHAR(50),
    IN p_old_status VARCHAR(50)
)
BEGIN
    -- 1. Email validation
    IF p_email NOT REGEXP '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid email format';
    END IF;

    -- 2. Phone validation (Assuming standard format, adjusted for regex differences)
    IF p_phone NOT REGEXP '^\\+?1?\\d{9,15}$' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid phone number';
    END IF;

    -- 3. Price & quantity validation
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    IF p_price < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Price cannot be negative';
    END IF;

    -- 4. Stock availability check
    IF p_quantity > p_stock_qty THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;

    -- 5. Status transition validation
    IF p_status = 'Cancelled' AND p_old_status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot cancel a completed order';
    END IF;

    -- If all checks pass, optionally perform actions here (e.g., INSERT)
    SELECT 'Validation Passed' AS result;

END$$

DELIMITER ;
