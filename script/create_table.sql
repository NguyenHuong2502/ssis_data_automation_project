USE DWH_Staging;
GO

CREATE TABLE staging_rental (
    rental_id INT,                     -- int64
    client_id INT,                     -- int64
    client_first_name NVARCHAR(50),    -- object (string)
    client_last_name NVARCHAR(50),     -- object (string)
    client_birthday DATE,              -- object (ngày, convert sang DATE)
    client_sex NVARCHAR(1),                -- object (M/F)
    client_address NVARCHAR(255),      -- object (địa chỉ dài)
    client_phone NVARCHAR(20),         -- int64 (nên để NVARCHAR để giữ số điện thoại)
    staff_id INT,                      -- int64
    staff_name NVARCHAR(100),          -- object
    staff_phone NVARCHAR(20),          -- int64
    staff_birthday DATE,               -- object (ngày)
    staff_address NVARCHAR(255),       -- object
    staff_sex NVARCHAR(1),                 -- object (M/F)
    DVD_title_id INT,                  -- int64
    DVD_title_name NVARCHAR(255),      -- object
    DVD_description NVARCHAR(500),     -- object
    DVD_age_rating NVARCHAR(20),       -- object
    DVD_released_date DATE,            -- object (ngày)
    DVD_author NVARCHAR(100),          -- object
    DVD_status NVARCHAR(50),           -- int64 trong file nhưng nên để string (có thể “Available”, “Rented”)
    DVD_runtime INT,                   -- int64
    DVD_language NVARCHAR(50),         -- object
    DVD_type NVARCHAR(50),             -- object
    DVD_category NVARCHAR(50),         -- object
    rental_date DATE,                  -- object (ngày)
    lease_end_date DATE,               -- object (ngày, có thể NULL)
    quantity INT,                      -- float64 nhưng là số lượng → để INT
    price DECIMAL(10,2),               -- float64 → DECIMAL
    duration INT,                      -- float64 → số ngày → INT
    sales DECIMAL(10,2),               -- float64 → DECIMAL
    DVD_category_id INT,               -- float64 → INT
    DVD_type_id INT                    -- float64 → INT
);
-- Dimension Client
CREATE TABLE Dim_Client (
    client_id INT PRIMARY KEY,
    first_name NVARCHAR(50),
    last_name NVARCHAR(50),
    birthday DATE,
    sex NVARCHAR(1),
    address NVARCHAR(255),
    number_phone NVARCHAR(50)
);

-- Dimension Staff
CREATE TABLE Dim_Staff (
    staff_id INT PRIMARY KEY,
    staff_name NVARCHAR(100),
    number_phone NVARCHAR(50),
    birthday DATE,
    address NVARCHAR(255),
    sex NVARCHAR(1)
);

-- Dimension DVD Type
CREATE TABLE Dim_DVD_Type (
    DVD_type_id INT PRIMARY KEY,
    type_name NVARCHAR(50)
);

-- Dimension DVD Category
CREATE TABLE Dim_DVD_Category (
    DVD_category_id INT PRIMARY KEY,
    name_category NVARCHAR(50),
    DVD_type_id INT,
    FOREIGN KEY (DVD_type_id) REFERENCES Dim_DVD_Type(DVD_type_id)
);
-- Dimension Date
CREATE TABLE Dim_Date (
    date_id INT PRIMARY KEY, -- format YYYYMMDD
    rental_date DATE,
    lease_end_date DATE
);
-- Dimension DVD Title
CREATE TABLE Dim_DVD_Title (
    DVD_title_id INT PRIMARY KEY,
    title_name NVARCHAR(255),
    descriptions NVARCHAR(500),
    age_rating NVARCHAR(20),
    released_date DATE,
    author NVARCHAR(100),
    status INT,
    runtime INT,
    language NVARCHAR(50),
    DVD_category_id INT,
    FOREIGN KEY (DVD_category_id) REFERENCES Dim_DVD_Category(DVD_category_id)
);

-- Fact Rental
CREATE TABLE Fact_DVD_Rental (
    rental_id INT PRIMARY KEY,
    client_id INT,
    staff_id INT,
    DVD_title_id INT,
    date_id INT,
    quantity INT,
    price DECIMAL(10,2),
    duration INT,
    sales DECIMAL(10,2),

    FOREIGN KEY (client_id) REFERENCES Dim_Client(client_id),
    FOREIGN KEY (staff_id) REFERENCES Dim_Staff(staff_id),
    FOREIGN KEY (DVD_title_id) REFERENCES Dim_DVD_Title(DVD_title_id),
    FOREIGN KEY (date_id) REFERENCES Dim_Date(date_id)
);
