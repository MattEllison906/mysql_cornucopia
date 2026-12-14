# Cornucopia

## Overview
A relational database designed to imitate automated ticketing systems I've encountered in my work as a professional chef, allowing for instantaneous conversion of tableside orders to kitchen tickets by front of house staff. The system tracks staff; menu items; floor tables; bookings; customer orders; and billing. Additionally I've included SQL queries built to satisfy the brief of the college assignment this was submitted in support of.

This database was designed as part of my Higher Diploma in Cybersecurity and was submitted on November 30th, 2026. It received a First Class Honours-equivalent grade of 76%.

## Technologies
MySQL | SQL | MySQL Workbench | Mockaroo

## Technical Implementation
| Table | Responsibility |
|---|---|
| Staff | Personnel & assignments |
| Menu | Ingredients, allergens & pricing |
| Order | Customer orders & associated staff |
| Table | Seating capacity & restaurant sections |
| Bookings | Restaurant reservations |
| OrderItem | Relationships between orders and menu items |
| Bill | Billing information & gratuities |

## SQL Queries
| Operation | Purpose |
|---|---|
| JOIN | Combining information from multiple tables |
| GROUP BY | Aggregation of transaction data |
| ORDER BY | Ranking menu item popularity |
| CREATE VIEW | Reusable reporting queries
| LIKE | Pattern matching |
| UPDATE | Modification of existing records
| ALTER TABLE | Modification of database structure |

## Example Query
```sql
SELECT Staff.Name, 'Order'.OrderID, Bill.Gratuity
FROM Staff
INNER JOIN 'Order' ON Staff.FOHID = 'Order'.FOHID
INNER JOIN Bill ON 'Order'.OrderID = Bill.OrderID;
```

