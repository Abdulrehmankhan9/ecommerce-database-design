-- AREAS
INSERT INTO areas (area_name) VALUES
('North America'),
('Europe'),
('Asia');

-- NATIONS
INSERT INTO nations (nation_name, area_id) VALUES
('United States', 1),
('Germany', 2),
('India', 3);

-- LOCATIONS
INSERT INTO locations (address, postal_code, city, state, nation_id) VALUES
('123 Main St', '10001', 'New York', 'NY', 1),
('456 Berlin Str', '10115', 'Berlin', 'Berlin', 2),
('789 MG Road', '560001', 'Bangalore', 'Karnataka', 3);

-- DEPARTMENTS
INSERT INTO departments (department_name, location_id) VALUES
('Sales', 1),
('HR', 2),
('IT', 3);

-- PRODUCT_GROUPS
INSERT INTO product_groups (group_name) VALUES
('Electronics'),
('Furniture'),
('Clothing');

-- SUPPLIERS
INSERT INTO suppliers (supplier_name, email, phone, address, country_id) VALUES
('Tech Supplier Inc.', 'contact@techsup.com', '123-456-7890', 'Silicon Valley, CA', 1),
('Euro Furnish Ltd.', 'sales@eurofurnish.de', '987-654-3210', 'Munich, Germany', 2),
('India Fashion House', 'info@ifh.in', '9876543210', 'Mumbai, India', 3);

-- WAREHOUSE_CENTERS
INSERT INTO warehouse_centers (warehouse_name, location_id, capacity) VALUES
('NY Warehouse', 1, 5000),
('Berlin Central WH', 2, 3000),
('Bangalore Storage', 3, 4000);

-- STAFF
INSERT INTO staff (first_name, last_name, email, phone, hire_date, manager_id, position, salary, department_id) VALUES
('John', 'Doe', 'john.doe@company.com', '111-222-3333', '2020-01-15', NULL, 'Manager', 75000, 1),
('Alice', 'Smith', 'alice.smith@company.com', '222-333-4444', '2021-03-10', 1, 'Sales Rep', 55000, 1),
('Bob', 'Brown', 'bob.brown@company.com', '333-444-5555', '2019-07-20', NULL, 'HR Lead', 60000, 2);

-- CLIENTS
INSERT INTO clients (full_name, email, phone, billing_address, shipping_address, account_balance) VALUES
('Michael Johnson', 'michael.johnson@gmail.com', '444-555-6666', '12 Baker St, NY', '12 Baker St, NY', 200.50),
('Sophia Muller', 'sophia.muller@gmail.com', '777-888-9999', 'Berlin Mitte', 'Berlin Mitte', 350.00),
('Rajesh Kumar', 'rajesh.kumar@gmail.com', '9998887776', 'Bangalore', 'Bangalore', 150.75);

-- CLIENT_CONTACTS
INSERT INTO client_contacts (first_name, last_name, email, phone, client_id) VALUES
('Emily', 'Johnson', 'emily.j@gmail.com', '123-111-2222', 1),
('Karl', 'Muller', 'karl.m@gmail.com', '456-222-3333', 2),
('Anita', 'Kumar', 'anita.k@gmail.com', '789-333-4444', 3);

-- PRODUCTS
INSERT INTO products (product_name, description, standard_cost, list_price, stock_alert_level, category_id, supplier_id) VALUES
('iPhone 14', 'Latest Apple smartphone', 700.00, 999.00, 10, 1, 1),
('Office Chair', 'Ergonomic chair for office', 120.00, 250.00, 5, 2, 2),
('Kurta', 'Traditional Indian wear', 15.00, 40.00, 20, 3, 3);

-- INVENTORY
INSERT INTO inventory (product_id, warehouse_id, available_quantity, reserved_quantity) VALUES
(1, 1, 100, 10),
(2, 2, 50, 5),
(3, 3, 200, 20);

-- SALES_ORDERS
INSERT INTO sales_orders (client_id, order_status, order_date, delivery_date, sales_rep_id) VALUES
(1, 'Pending', '2025-08-01', '2025-08-05', 2),
(2, 'Completed', '2025-08-02', '2025-08-06', 2),
(3, 'Cancelled', '2025-08-03', NULL, 2);

-- ORDER_LINES
INSERT INTO order_lines (order_id, line_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 2, 999.00, 0),
(2, 1, 2, 1, 250.00, 10),
(3, 1, 3, 3, 40.00, 5);

-- PAYMENTS
INSERT INTO payments (order_id, payment_date, payment_method, amount, status) VALUES
(1, '2025-08-01', 'Card', 1998.00, 'Pending'),
(2, '2025-08-02', 'PayPal', 240.00, 'Completed'),
(3, '2025-08-03', 'Bank', 120.00, 'Failed');

-- SHIPMENTS
INSERT INTO shipments (order_id, shipped_date, delivered_date, carrier_name, tracking_number, status) VALUES
(1, '2025-08-02', NULL, 'FedEx', 'TRK12345', 'In Transit'),
(2, '2025-08-03', '2025-08-06', 'DHL', 'TRK67890', 'Delivered'),
(3, NULL, NULL, NULL, NULL, 'Returned');