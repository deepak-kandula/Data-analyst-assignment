-- =========================================
-- HOTEL SCHEMA SETUP
-- =========================================

-- USERS TABLE
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

-- BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- ITEMS TABLE
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

-- BOOKING COMMERCIALS TABLE
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- =========================================
-- SAMPLE DATA INSERTION
-- =========================================

INSERT INTO users VALUES
('u1','John Doe','9876543210','john@example.com','ABC Street'),
('u2','Jane Smith','9123456780','jane@example.com','XYZ Street');

INSERT INTO bookings VALUES
('b1','2021-11-10 10:00:00','r1','u1'),
('b2','2021-11-15 12:00:00','r2','u2'),
('b3','2021-10-05 09:00:00','r3','u1');

INSERT INTO items VALUES
('i1','Paratha',20),
('i2','Curry',100),
('i3','Rice',50);

INSERT INTO booking_commercials VALUES
('bc1','b1','bill1','2021-11-10','i1',2),
('bc2','b1','bill1','2021-11-10','i2',1),
('bc3','b2','bill2','2021-11-15','i3',5),
('bc4','b3','bill3','2021-10-05','i2',15);