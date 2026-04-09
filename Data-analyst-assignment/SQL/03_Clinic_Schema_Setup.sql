-- =========================================
-- CLINIC SCHEMA SETUP
-- =========================================

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- SAMPLE DATA

INSERT INTO clinics VALUES
('c1','Clinic A','Hyderabad','Telangana','India'),
('c2','Clinic B','Hyderabad','Telangana','India');

INSERT INTO customer VALUES
('u1','John','9999999999'),
('u2','Jane','8888888888');

INSERT INTO clinic_sales VALUES
('o1','u1','c1',5000,'2021-09-10','online'),
('o2','u2','c2',8000,'2021-09-15','offline');

INSERT INTO expenses VALUES
('e1','c1','medicines',2000,'2021-09-12'),
('e2','c2','rent',3000,'2021-09-18');