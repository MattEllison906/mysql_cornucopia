# CA 1; Part 2; Task 2

# Access DB
USE cornucopia;

# Create Entities
CREATE TABLE Staff (
FOHID INT,
Name VARCHAR(255),
DateofBirth DATE,
SpecialistTraining VARCHAR(255),
Assignment VARCHAR(255),
Section VARCHAR(8),
PRIMARY KEY (FOHID)
);

CREATE TABLE Menu (
MenuItemID INT,
MenuItem VARCHAR(255),
Ingredients VARCHAR(255),
Allergenics VARCHAR(255),
Stations VARCHAR(255),
WholesaleCost DECIMAL(10,2),
RetailPrice DECIMAL(10,2),
PRIMARY KEY (MenuItemID)
);

CREATE TABLE `Order`(
OrderID INT,
Covers INT,
Time TIME,
Date DATE,
FOHID INT,
FOREIGN KEY (FOHID) REFERENCES Staff (FOHID),
PRIMARY KEY (OrderID)
);

CREATE TABLE `Table` (
TableNo INT,
Covers INT,
Section VARCHAR(8),
PRIMARY KEY (TableNo)
);

CREATE TABLE Bookings (
BookingID INT,
Date DATE,
Time TIME,
TableNo INT,
FOHID INT,
FOREIGN KEY (TableNo) REFERENCES `Table` (TableNo),
FOREIGN KEY (FOHID) REFERENCES Staff (FOHID),
PRIMARY KEY (BookingID)
);

CREATE TABLE OrderItem (
OrderItemID INT,
Quantity INT,
OrderID INT,
MenuItemID INT,
FOREIGN KEY (OrderID) REFERENCES `Order` (OrderiD),
FOREIGN KEY (MenuItemID) REFERENCES Menu (MenuItemID),
PRIMARY KEY (OrderItemID)
);

CREATE TABLE Bill (
BillID INT,
TimePaid TIME,
Gratuity VARCHAR(255),
FOHID INT,
OrderID INT,
FOREIGN KEY (FOHID) REFERENCES Staff (FOHID),
FOREIGN KEY (OrderId) References `Order` (OrderID),
PRIMARY KEY (BillID)
);
