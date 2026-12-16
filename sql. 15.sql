-- create database for_pt;
create table sales_orders (
order_id int primary key auto_increment,
customer_id int not null,
product_id int not null,
employee_id int,
region_id int,
payment_method varchar (20),
order_status varchar (20),
payment_status varchar(20),
ship_date datetime,
delivery_date datetime,
subtotal decimal(9,2),
order_discount_pct decimal(5,3),
order_discount_amount decimal (5,2),
net_sales decimal (9,2),
tax_rate decimal (6,2),
tax_amount decimal (5,2),
shipping_cost decimal (5,2),
total_amount decimal (9,2),
total_cost decimal (8,2),
gross_profit decimal (9,2)
);


CREATE TABLE sales_order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,

    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    discount_pct DECIMAL(5,3) DEFAULT 0,
    discount_amount DECIMAL(10,2) DEFAULT 0,

    line_subtotal DECIMAL(12,2),
    line_total DECIMAL(12,2),

    unit_cost DECIMAL(10,2),
    line_cost DECIMAL(12,2),
    line_profit DECIMAL(12,2)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category_id INT,
    brand VARCHAR(100),
    supplier_id INT,
    sku VARCHAR(50),
    product_description TEXT,
    unit_price DECIMAL(10,2),
    unit_cost DECIMAL(10,2),
    reorder_level INT,
    product_status VARCHAR(30),
    created_at DATETIME
);


CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(150) NOT NULL,
    customer_type VARCHAR(30),
    gender VARCHAR(20),
    date_of_birth date,
    age int,
    email VARCHAR(150),
    phone VARCHAR(30),
    country VARCHAR(100),
    city VARCHAR(100),
    region_id INT,
    customer_segment VARCHAR(50),
    registration_date DATE,
    customer_status VARCHAR(30),
    credit_limit DECIMAL(12,2),
    created_at DATETIME
);


CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(150) NOT NULL,
    supplier_type VARCHAR(50),
    contact_person VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(30),
    country VARCHAR(100),
    city VARCHAR(100),
    address VARCHAR(255),
    payment_terms VARCHAR(50),
    lead_time_days INT,
    supplier_rating DECIMAL(3,2),
    supplier_status VARCHAR(30),
    created_at DATETIME
);


CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    customer_id INT,
    payment_date DATETIME,
    payment_method VARCHAR(30),
    transaction_reference VARCHAR(100),
    payment_amount DECIMAL(12,2),
    currency VARCHAR(10),
    payment_status VARCHAR(30),
    payment_type VARCHAR(30),
    refund_amount DECIMAL(12,2),
    created_at DATETIME
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT,
    category_description TEXT,
    category_status VARCHAR(30),
    created_at DATETIME
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    warehouse_id INT,
    quantity_on_hand INT,
    quantity_reserved INT,
    quantity_available INT,
    reorder_level INT,
    maximum_stock_level INT,
    unit_cost DECIMAL(10,2),
    inventory_value DECIMAL(14,2),
    last_stock_update DATETIME,
    inventory_status VARCHAR(30)
);

CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(150),
    warehouse_type VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    address VARCHAR(255),
    manager_name VARCHAR(100),
    contact_phone VARCHAR(30),
    storage_capacity INT,
    warehouse_status VARCHAR(30),
    created_at DATETIME
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(150),
    gender VARCHAR(20),
    birth_of_date date,
    age INT,
    email VARCHAR(150),
    phone VARCHAR(30),
    department VARCHAR(100),
    job_title VARCHAR(100),
    hire_date DATE,
    employment_type VARCHAR(50),
    salary DECIMAL(12,2),
    country VARCHAR(100),
    city VARCHAR(100),
    employee_status VARCHAR(30),
    created_at DATETIME
);

CREATE TABLE purchase_orders (
    purchase_order_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id INT,
    employee_id INT,
    warehouse_id INT,
    order_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    purchase_status VARCHAR(30),
    payment_status VARCHAR(30),
    subtotal DECIMAL(12,2),
    discount_amount DECIMAL(12,2),
    tax_amount DECIMAL(12,2),
    shipping_cost DECIMAL(12,2),
    total_amount DECIMAL(12,2),
    created_at DATETIME
);

CREATE TABLE purchase_order_details (
    purchase_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    purchase_order_id INT,
    product_id INT,
    quantity_ordered INT,
    quantity_received INT,
    unit_cost DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    line_total DECIMAL(12,2),
    created_at DATETIME
);


CREATE TABLE inventory_transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    warehouse_id INT,
    transaction_type VARCHAR(50),
    reference_id INT,
    transaction_date DATETIME,
    quantity_in INT,
    quantity_out INT,
    unit_cost DECIMAL(10,2),
    total_cost DECIMAL(12,2),
    transaction_notes TEXT
);


CREATE TABLE returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    customer_id INT,
    return_date DATE,
    return_reason VARCHAR(150),
    return_status VARCHAR(30),
    refund_amount DECIMAL(12,2),
    resolution_type VARCHAR(50),
    created_at DATETIME
);


CREATE TABLE return_details (
    return_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    return_id INT,
    product_id INT,
    quantity_returned INT,
    unit_price DECIMAL(10,2),
    refund_amount DECIMAL(12,2),
    product_condition VARCHAR(50),
    restock_status VARCHAR(30)
);


CREATE TABLE regions (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    country VARCHAR(100),
    country_code VARCHAR(10),
    state_province VARCHAR(100),
    city VARCHAR(100),
    region_name VARCHAR(100),
    postal_code VARCHAR(20),
    region_status VARCHAR(30),
    created_at DATETIME
);


CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100),
    department_description TEXT,
    department_manager VARCHAR(150),
    department_budget DECIMAL(14,2),
    department_status VARCHAR(30),
    created_at DATETIME
);


CREATE TABLE payroll (
    payroll_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    department_id INT,

    pay_period_start DATE,
    pay_period_end DATE,
    payment_date DATE,

    basic_salary DECIMAL(12,2),
    overtime_hours DECIMAL(8,2),
    overtime_amount DECIMAL(12,2),
    bonus DECIMAL(12,2),
    allowances DECIMAL(12,2),

    gross_salary DECIMAL(12,2),
    tax_deduction DECIMAL(12,2),
    other_deductions DECIMAL(12,2),
    net_salary DECIMAL(12,2),

    payment_method VARCHAR(30),
    payroll_status VARCHAR(30),
    created_at DATETIME
);


CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    department_id INT,

    attendance_date DATE,
    check_in_time DATETIME,
    check_out_time DATETIME,

    regular_hours DECIMAL(5,2),
    overtime_hours DECIMAL(5,2),

    attendance_status VARCHAR(30),
    late_minutes INT,
    early_leave_minutes INT,

    remarks TEXT,
    created_at DATETIME
);


CREATE TABLE payment_details (
    payment_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    payment_id INT,

    payment_method VARCHAR(30),
    payment_provider VARCHAR(100),
    transaction_reference VARCHAR(150),

    amount DECIMAL(12,2),
    currency VARCHAR(10),

    payment_status VARCHAR(30),
    payment_date DATETIME,

    created_at DATETIME
);





















































