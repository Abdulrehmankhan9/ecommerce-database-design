# E-Commerce Database (PostgreSQL)

This project contains the database schema design for an E-Commerce application.  
The schema is first designed using **dbdiagram.io** and then implemented in **PostgreSQL**.

## Features
- Well-structured schema for products, customers, orders, and payments.
- Includes relationships between tables (FK constraints).
- Easy to extend for real-world e-commerce applications.

## Files
- `schema.sql` → SQL script to create the database schema.
- `sample_data.sql` → Dummy data for testing the schema.
- `README.md` → Documentation for the project.
- `dbdiagram.io ERD.png` → ERD exported from dbdiagram.io.
- `PostgreSQL ERD.png` → ERD exported from pgAdmin (PostgreSQL).

## Tools Used
- PostgreSQL  
- dbdiagram.io  

## How to Use
1. Clone the repository:
   ```bash
   git clone https://github.com/Abdulrehmankhan9/ecommerce-database-design.git

## Database Setup

1. Open PostgreSQL:
   ```bash
   psql -U postgres

2. Create a new database
- CREATE DATABASE ecommerce_db;

3. Connect to the database
- \c ecommerce_db

4. Run the schema file to create all tables and relations
- \i schema.sql

(Optional) Insert sample data for testing
\i sample_data.sql

