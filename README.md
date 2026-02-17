Manufacturing & Logistics Database System 
Course: COP 5725 – Database

Systems Database: MySQL Design Methodology: EER Modeling → 3NF
Normalization → SQL Implementation → Reverse Engineering

PROJECT OVERVIEW This project demonstrates the complete lifecycle of
relational database design and implementation for a manufacturing and
logistics company. The system models core business operations including
employee management, inventory tracking, product manufacturing, truck
delivery, customer orders, and supplier relationships.

DATABASE ARCHITECTURE The system consists of 12 main entities: - Plant -
Employee - Supervisor - Truck - Customer - Order - Inventory -
Material - Supplier - Product - ProductMaterial (Junction Table) -
MaterialPlant (Junction Table)

KEY DESIGN FEATURES - Supertype/Subtype Modeling: Employee → Supervisor
Inventory → Product and Material

-   Strong and Weak Entities: Order is identified through Customer and
    Product

-   Composite Primary Keys: Product (ItemID, ProductID) Material
    (ItemID, MaterialID) Order (OrderID, ItemID, ProductID, CustomerID)

-   Many-to-Many Relationships: Product ↔ Material Material ↔ Plant

-   Referential Integrity: CASCADE, RESTRICT, and SET NULL constraints
    enforced

NORMALIZATION All tables are normalized to Third Normal Form (3NF): - No
partial dependencies - No transitive dependencies - All non-key
attributes depend only on the primary key

IMPLEMENTATION 1. Create Database: CREATE DATABASE DBMS_PROJECT; USE
DBMS_PROJECT;

2.  Run table creation scripts with:
    -   Primary Keys
    -   Foreign Keys
    -   CHECK constraints
    -   NOT NULL constraints
    -   Cascading rules
3.  Insert sample data for plants, customers, employees, supervisors,
    trucks, inventory, suppliers, materials, products, and orders.

SAMPLE ANALYTICAL QUERIES - Customer order analysis (total orders per
product) - Raw material tracking by supplier and stock - Expiry risk
detection - Workforce and plant inspection - Delivery trace for missing
products - Production utilization reporting

BUSINESS LOGIC COVERAGE - Each truck is assigned to exactly one
employee - A plant must have at least one employee - Every product must
be manufactured at one plant - Every material must be supplied by
exactly one supplier - Orders cannot exist without a customer

LEARNING OUTCOMES This project demonstrates: - EER modeling -
Cardinality and participation analysis - Composite and foreign key
design - Supertype/Subtype modeling - Referential integrity
constraints - 3NF normalization - Complex SQL joins and aggregation -
Reverse engineering in MySQL

Author: Patrick Ansah MSc Computer Science – Data Analytics University
of West Florida
