SELECT
    o.`Date` AS order_date,
    pc.CategoryName AS category_name,
    p.ProdName AS product_name,
    p.Price AS product_price,
    o.Quantity AS order_qty,
    ROUND((p.Price * o.Quantity),2) as total_sales,
    SPLIT(c.CustomerEmail, '#')[OFFSET(0)] AS cust_email,
    c.CustomerCity AS cust_city,
FROM
    `rakamin-muamalat-bi.bank_muamalat.Orders` AS o
JOIN 
    `rakamin-muamalat-bi.bank_muamalat.Customers` AS c
    ON o.CustomerID = c.CustomerID
JOIN
    `rakamin-muamalat-bi.bank_muamalat.Products` As p
    ON p.ProdNumber = o.ProdNumber
JOIN
    `rakamin-muamalat-bi.bank_muamalat.ProductCategory` AS pc
    ON pc.CategoryID = p.Category
ORDER BY
    order_date;