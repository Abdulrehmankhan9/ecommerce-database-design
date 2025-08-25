CREATE TYPE order_status_enum AS ENUM ('Pending', 'Completed', 'Cancelled');
CREATE TYPE payment_method_enum AS ENUM ('Card', 'PayPal', 'Bank');
CREATE TYPE payment_status_enum AS ENUM ('Pending', 'Completed', 'Failed');
CREATE TYPE shipment_status_enum AS ENUM ('In Transit', 'Delivered', 'Returned');

CREATE TABLE areas (
    area_id SERIAL PRIMARY KEY,
    area_name VARCHAR(150)
);

CREATE TABLE nations (
    nation_id SERIAL PRIMARY KEY,
    nation_name VARCHAR(150),
    area_id INT REFERENCES areas(area_id)
);

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    address TEXT,
    postal_code VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(100),
    nation_id INT REFERENCES nations(nation_id)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150),
    location_id INT REFERENCES locations(location_id)
);

CREATE TABLE product_groups (
    group_id SERIAL PRIMARY KEY,
    group_name VARCHAR(150)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    email VARCHAR(150),
    phone VARCHAR(20),
    address TEXT,
    country_id INT REFERENCES nations(nation_id)
);

CREATE TABLE warehouse_centers (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150),
    location_id INT REFERENCES locations(location_id),
    capacity INT
);

CREATE TABLE staff (
    staff_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE,
    manager_id INT REFERENCES staff(staff_id),
    position VARCHAR(100),
    salary NUMERIC(12,2),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    billing_address TEXT,
    shipping_address TEXT,
    account_balance NUMERIC(12,2) DEFAULT 0
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20),
    client_id INT REFERENCES clients(client_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    standard_cost NUMERIC(10,2),
    list_price NUMERIC(10,2),
    stock_alert_level INT DEFAULT 0,
    category_id INT REFERENCES product_groups(group_id),
    supplier_id INT REFERENCES suppliers(supplier_id)
);

CREATE TABLE inventory (
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INT REFERENCES warehouse_centers(warehouse_id) ON DELETE CASCADE,
    available_quantity INT DEFAULT 0,
    reserved_quantity INT DEFAULT 0,
    PRIMARY KEY (product_id, warehouse_id)
);

CREATE TABLE sales_orders (
    order_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES clients(client_id),
    order_status order_status_enum DEFAULT 'Pending',
    order_date DATE NOT NULL,
    delivery_date DATE,
    sales_rep_id INT REFERENCES staff(staff_id)
);

CREATE TABLE order_lines (
    order_id INT REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    line_id INT,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    discount NUMERIC(5,2) DEFAULT 0,
    PRIMARY KEY (order_id, line_id)
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    payment_date DATE NOT NULL,
    payment_method payment_method_enum,
    amount NUMERIC(12,2) NOT NULL,
    status payment_status_enum DEFAULT 'Pending'
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    shipped_date DATE,
    delivered_date DATE,
    carrier_name VARCHAR(100),
    tracking_number VARCHAR(100),
    status shipment_status_enum DEFAULT 'In Transit'
);
