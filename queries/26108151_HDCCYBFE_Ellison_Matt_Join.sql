# CA 1; Part 3; Task 6
# Join Information from Three Tables

SELECT Staff.Name, `Order`.OrderID, Bill.Gratuity
FROM Staff INNER JOIN `Order` ON Staff.FOHID = `Order`.FOHID
INNER JOIN Bill ON `Order`.OrderID = Bill.OrderID;
