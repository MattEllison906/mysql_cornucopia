# CA 1; Part 3; Task 8
# Annual Transaction Queries

# Transactions Per Month
SELECT YEAR(OrderDate), MONTH(OrderDate), COUNT(*) AS TotalOrders
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY YEAR(OrderDate), MONTH(OrderDate);

# Total Value of Purchases Per Month
SELECT YEAR(Orders.OrderDate), MONTH(Orders.OrderDate),
SUM(Bills.TotalAmount) AS MonthlyTotal
FROM Orders
JOIN Bills
ON Orders.OrderID = Bills.OrderID
GROUP BY YEAR(Orders.OrderDate), MONTH(Orders.OrderDate)
ORDER BY YEAR(Orders.OrderDate), MONTH(Orders.OrderDate);

# Most Frequently Sold Menu Items Per Month
SELECT YEAR(Orders.OrderDate), MONTH(Orders.OrderDate),
MenuItem.MenuItem, COUNT(*) AS TotalSold
FROM Orders
JOIN OrderItem
ON Orders.OrderID = OrderItem.OrderID
JOIN MenuItem
ON OrderItem.MenuItemID = MenuItem.MenuItemID
GROUP BY YEAR(Orders.OrderDate), MONTH(Orders.OrderDate), MenuItem.MenuItem
ORDER BY YEAR(Orders.OrderDate), MONTH(Orders.OrderDate);
