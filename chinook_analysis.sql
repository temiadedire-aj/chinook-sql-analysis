-- Q1 — Which countries have the most customers?

SELECT
    Country,
    COUNT(CustomerId) AS Total_Customers
FROM Customer
GROUP BY Country
ORDER BY Total_Customers DESC;


-- Q2 — Which cities have the most customers?

SELECT
    City,
    COUNT(CustomerId) AS Total_Customers
FROM Customer
GROUP BY City
ORDER BY Total_Customers DESC;


-- Q3 — Who are the highest spending customers?

SELECT
    c.FirstName || ' ' || c.LastName AS Customer,
    ROUND(SUM(i.Total),2) AS Total_Spent
FROM Customer c
JOIN Invoice i
ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
ORDER BY Total_Spent DESC
LIMIT 10;


-- Q4 — Revenue by Country

SELECT
    BillingCountry AS Country,
    ROUND(SUM(Total),2) AS Revenue
FROM Invoice
GROUP BY BillingCountry
ORDER BY Revenue DESC;


-- Q5 — Which music genres generate the most revenue?

SELECT
    g.Name AS Genre,
    ROUND(SUM(il.UnitPrice * il.Quantity),2) AS Revenue
FROM Genre g
JOIN Track t
ON g.GenreId = t.GenreId
JOIN InvoiceLine il
ON t.TrackId = il.TrackId
GROUP BY g.GenreId
ORDER BY Revenue DESC;


-- Q6 — Which artists generate the most revenue?

SELECT
    ar.Name AS Artist,
    ROUND(SUM(il.UnitPrice * il.Quantity),2) AS Revenue
FROM Artist ar
JOIN Album al
ON ar.ArtistId = al.ArtistId
JOIN Track t
ON al.AlbumId = t.AlbumId
JOIN InvoiceLine il
ON t.TrackId = il.TrackId
GROUP BY ar.ArtistId
ORDER BY Revenue DESC
LIMIT 10;


-- Q7 — Which tracks generate the most revenue?

SELECT
    t.Name AS Track,
    ROUND(SUM(il.UnitPrice * il.Quantity),2) AS Revenue
FROM Track t
JOIN InvoiceLine il
ON t.TrackId = il.TrackId
GROUP BY t.TrackId
ORDER BY Revenue DESC
LIMIT 10;


-- Q8 — Which employees support the most customers?

SELECT
    e.FirstName || ' ' || e.LastName AS Employee,
    COUNT(c.CustomerId) AS Customers_Managed
FROM Employee e
JOIN Customer c
ON e.EmployeeId = c.SupportRepId
GROUP BY e.EmployeeId
ORDER BY Customers_Managed DESC;


-- Q9 — Average Invoice Value

SELECT
    ROUND(AVG(Total),2) AS Average_Invoice_Value
FROM Invoice;


-- Q10 — Monthly Revenue Trend

SELECT
    strftime('%Y-%m', InvoiceDate) AS Month,
    ROUND(SUM(Total),2) AS Revenue
FROM Invoice
GROUP BY Month
ORDER BY Month;