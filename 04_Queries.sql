
-- Calculate total sales amount by multiplying product price with quantity sold

 SELECT SUM(P.PRICE * OD.QUANTITY) AS TOTAL_SALES
 FROM ORDER_DETAILS OD
 JOIN PRODUCTS P ON
 OD.PRODUCT_ID = P.PRODUCT_ID;


-- Find total quantity sold for each product and display in descending order

 SELECT P.PRODUCTS_NAME, SUM(OD.QUANTITY) AS
 TOTAL_QTY
 FROM ORDER_DETAILS OD
 JOIN PRODUCTS P ON
 OD.PRODUCT_ID = P.PRODUCT_ID
 GROUP BY P.PRODUCTS_NAME
 ORDER BY TOTAL_QTY DESC;


-- Calculate total amount spent by each customer based on product price and quantity purchased

 SELECT C.NAME,SUM(P.PRICE * OD.QUANTITY)
 AS TOTAL_SPENT
 FROM CUSTOMERS C
 JOIN ORDERS O ON
 C.CUSTOMER_ID = O.CUSTOMER_ID
 JOIN ORDER_DETAILS OD ON
 O.ORDER_ID = OD.ORDER_ID
 JOIN PRODUCTS P ON
 OD.PRODUCT_ID =P.PRODUCT_ID
 GROUP BY C.NAME;


-- Calculate total sales for each month based on order date

 SELECT EXTRACT(MONTH FROM O.ORDER_DATE) AS
 MONTH,
       SUM(P.PRICE * OD.QUANTITY) AS
 TOTAL_SALES
 FROM ORDERS O
 JOIN ORDER_DETAILS OD ON O.ORDER_ID =
 OD.ORDER_ID
 JOIN PRODUCTS P ON
 OD.PRODUCT_ID = P.PRODUCT_ID
 GROUP BY EXTRACT(MONTH FROM O.ORDER_DATE)
 ORDER BY MONTH;



-- Rank products based on total quantity sold in descending order

 SELECT P.PRODUCTS_NAME ,
 SUM(OD.QUANTITY) AS TOTAL_QTY,
 RANK() OVER (ORDER BY SUM(OD.QUANTITY) DESC) AS
 RANK_NO
 FROM ORDER_DETAILS OD
 JOIN PRODUCTS P ON OD.PRODUCT_ID =
 P.PRODUCT_ID
 GROUP BY P.PRODUCTS_NAME;


-- Find products whose total quantity sold is greater than 2

 SELECT PRODUCTS_NAME
 FROM PRODUCTS
 WHERE PRODUCT_ID IN (
    SELECT PRODUCT_ID FROM ORDER_DETAILS
    GROUP BY PRODUCT_ID
    HAVING SUM(QUANTITY) > 2
 );


-- Create a view to display customer, product, quantity, and price details from multiple tables

 CREATE VIEW SALES_SUMMARY AS
 SELECT C.NAME , P.PRODUCTS_NAME, OD.QUANTITY,P.PRICE
 FROM CUSTOMERS C
 JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID
 JOIN ORDER_DETAILS OD ON
 O.ORDER_ID = OD.ORDER_ID
 JOIN PRODUCTS P ON OD.PRODUCT_ID =
 P.PRODUCT_ID;

SELECT * FROM sales_summary;


-- Create an index on CUSTOMER_ID column in ORDERS table to improve query performance

 CREATE INDEX IDX_CUSTOMER ON
 ORDERS(CUSTOMER_ID);

