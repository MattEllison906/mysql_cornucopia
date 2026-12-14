# CA 1; Part 3; Tasks 3, 4 & 7
# Show the Total Number of Transactions Your Database is Storing and the most sold item / Order By & Group By / Seven Most Frequent Transactions

USE cornucopia;

CREATE VIEW MostPopular AS

SELECT MenuItemID, Count(*) AS TotalSold FROM OrderItem
GROUP BY MenuItemID
ORDER BY TotalSold DESC
LIMIT 7;

# NOTE: My solution to Task 3 accidentally satisfied the criteria to Task 4 as well, so I came back later and tacked on queries to satisfy Task 7 with the same script, as they were related

SELECT * FROM MostPopular;
