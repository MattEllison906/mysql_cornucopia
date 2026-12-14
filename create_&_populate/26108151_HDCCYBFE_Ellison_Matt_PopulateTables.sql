# CA 1; Part 2; Task 3

# Access DB
USE cornucopia;

# Populate Staff Table
INSERT INTO Staff (FOHID, Name, DateofBirth, SpecialistTraining, Assignment, Section)
VALUES
(1, 'Kara Thrace', '1999-06-15', 'First Aid', 'Runner', 'Indoors'),
(2, 'Omar Little', '1992-02-14', 'Stock Management', 'Runner', 'Outdoors'),
(3, 'George Smiley', '1987-09-10', 'First Aid', 'Waiter', 'Indoors'),
(4, 'Lúthien Tinuviel', '1973-03-15', 'Sommelier', 'Bar', 'Indoors'),
(5, 'Kathryn Janeway', '1981-11-22', 'Management', 'Waitress', 'Outdoors');

# Populate Menu Table
INSERT INTO Menu (MenuItemID, MenuItem, Ingredients, Allergenics, Stations, WholesaleCost, RetailPrice)
VALUES
(1, 'Cheesy Nachos', 'Cheese', 'Dairy', 'Salamander', 4.50, 18.00),
(2, 'Irish Beef Burger', 'Beef Patty', 'Gluten', 'Grill', 6.00, 21.00),
(3, 'Salmon Darne', 'Salmon', 'Fish', 'Grill', 7.00, 28.00),
(4, 'Risotto', 'Rice', 'Gluten', 'Cold Prep', 5.00, 20.00),
(5, 'Caesar Salad', 'Lettuce', 'Dairy', 'Cold Prep', 3.00, 12.00);

# Populate `Table` Table
INSERT INTO `Table` (TableNo, Covers, Section)
VALUES
(1, 4, 'Indoors'),
(2, 2, 'Indoors'),
(3, 6, 'Indoors'),
(4, 2, 'Outdoors'),
(5, 4, 'Outdoors');
