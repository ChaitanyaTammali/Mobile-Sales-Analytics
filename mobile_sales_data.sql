use mobilesales

select top 5 * from mobilesales

ALTER TABLE MobileSales
ALTER COLUMN Price_Per_Unit DECIMAL(10,2)

ALTER TABLE MobileSales
ALTER COLUMN Customer_Ratings DECIMAL(2,1)

SELECT Transaction_ID,COUNT(*) AS DuplicateCount
        FROM MobileSales
GROUP BY Transaction_ID HAVING COUNT(*) > 1

SELECT
    SUM(CASE WHEN Transaction_ID IS NULL THEN 1 ELSE 0 END) AS Transaction_ID,
    SUM(CASE WHEN Brand IS NULL THEN 1 ELSE 0 END) AS Brand,
    SUM(CASE WHEN Mobile_Model IS NULL THEN 1 ELSE 0 END) AS Mobile_Model,
    SUM(CASE WHEN Customer_Name IS NULL THEN 1 ELSE 0 END) AS Customer_Name,
    SUM(CASE WHEN Customer_Age IS NULL THEN 1 ELSE 0 END) AS Customer_Age
FROM MobileSales


ALTER TABLE MobileSales
ADD CONSTRAINT PK_MobileSales
PRIMARY KEY (Transaction_ID);

EXEC sp_helpconstraint 'MobileSales';


select count(*) as total_rows from mobilesales

SELECT *FROM MobileSales

SELECT Brand,Mobile_Model,Price_Per_Unit,City FROM MobileSales

select distinct brand from mobilesales

select distinct city from mobilesales

select brand,mobile_model,price_per_unit from mobilesales order by price_per_unit asc

select *from mobilesales where brand = 'samsung'

select count(*) from mobilesales

select distinct day_name from mobilesales

update mobilesales set day_name='Friday' where day_name='fri'
update mobilesales set day_name='Saturday' where day_name='sat'
update mobilesales set day_name='Sunday' where Day_Name='sun'
update mobilesales set Day_Name='Monday' where Day_Name='Mon'
update mobilesales set Day_Name='Tuesday' where Day_Name='Tue'
update mobilesales set Day_Name='Wednesday' where Day_Name='Wed'
update mobilesales set Day_Name='Thursday' where Day_Name='Thu'

select *from mobilesales

select transaction_id,day,month,day_name,brand,units_sold,price_per_unit,city,
payment_method,customer_ratings,mobile_model,customer_name,customer_age,
DENSE_RANK() over (partition by brand order by price_per_unit desc) as mobile_brands from mobilesales

select distinct brand from mobilesales

SELECT Brand,Mobile_Model,Price_Per_Unit FROM MobileSales ORDER BY Price_Per_Unit DESC

select  top 5 brand,mobile_model,price_per_unit from mobilesales order by Price_Per_Unit desc

select  top 5 brand,mobile_model,price_per_unit from mobilesales order by Price_Per_Unit asc

select *from mobilesales where brand='apple' 


---- mobile prices below 50,000

select sum(price_per_unit) from mobilesales 

select brand,sum(price_per_unit) as total_prices from mobilesales group by brand

select price_per_unit from mobilesales where Price_Per_Unit > 50000 order by Price_Per_Unit asc


select brand,price_per_unit from mobilesales order by Price_Per_Unit asc

select brand,price_per_unit from mobilesales where Price_Per_Unit < 20000 order by Price_Per_Unit asc

SELECT Brand, Mobile_Model, Price_Per_Unit FROM MobileSales WHERE Price_Per_Unit > 50000

select *from mobilesales

select brand,customer_ratings from mobilesales where Customer_Ratings > 3.5

select city,count(price_per_unit) as sales_in_particular_city from mobilesales group by city

SELECT *FROM MobileSales WHERE City = 'Hyderabad';

select *from mobilesales where city='hyderabad'

SELECT *FROM MobileSales WHERE Brand = 'Samsung' AND Price_Per_Unit > 40000;

select *from mobilesales where brand='apple' and Price_Per_Unit > 40000

select *from mobilesales where brand='samsung' or brand='apple'


select brand,price_per_unit,city from mobilesales where Price_Per_Unit between 20000 and 40000 

select *from mobilesales where brand in ('apple','samsung','oneplus') 

select customer_name,Brand,Price_Per_Unit from mobilesales where Customer_Name like 'a%'

select *from mobilesales where Brand <> 'apple'
----- notequal
select *from mobilesales where city <> 'dehli'

SELECT COUNT(*) AS Total_Transactions FROM MobileSales

SELECT SUM(Units_Sold) AS Total_Units_Sold FROM MobileSales

SELECT *FROM mobilesales

select sum(UNITS_SOLD * PRICE_PER_UNIT) AS TOTAL_REVENUE FROM mobilesales

SELECT AVG(Customer_Ratings) AS AVG_PRICE_PER_UNIT FROM Mobilesales

SELECT MIN(PRICE_PER_UNIT) AS MIN_PRICE_PHONE FROM mobilesales

SELECT MAX(PRICE_PER_UNIT) AS MIN_PRICE_PHONE FROM mobilesales

SELECT *FROM mobilesales

SELECT COUNT(*) FROM mobilesales WHERE Customer_Age > 30

SELECT SUM(UNITS_SOLD * PRICE_PER_UNIT) AS WHO_BUY_APPLE FROM mobilesales WHERE Brand='APPLE'

SELECT AVG(UNITS_SOLD * PRICE_PER_UNIT) AS AVG_PRICE_OF_SAMSUNG_MOBILE FROM mobilesales WHERE Brand='SAMSUNG'

SELECT Brand,SUM(Units_Sold) AS Total_Units_Sold FROM MobileSales GROUP BY Brand

SELECT *FROM mobilesales

SELECT BRAND,SUM(UNITS_SOLD * PRICE_PER_UNIT) AS TOTAL_UNITS_SOLD_BY_BRAND FROM Mobilesales GROUP BY BRAND 

SELECT BRAND,AVG(PRICE_PER_UNIT) AS AVG_PRICE_BY_BRAND FROM mobilesales GROUP BY BRAND

SELECT Brand,AVG(Customer_Ratings) AS Average_Rating FROM MobileSales GROUP BY Brand

SELECT City,COUNT(*) AS Total_Transactions FROM MobileSales GROUP BY City

SELECT CITY,SUM(UNITS_SOLD * PRICE_PER_UNIT) AS T_R_B_C FROM mobilesales GROUP BY CITY

SELECT Payment_Method,SUM(Units_Sold) AS Total_Units_Sold FROM MobileSales GROUP BY Payment_Method

SELECT DAY,SUM(DAY) AS N_U_S_B_D FROM Mobilesales GROUP BY DAY ORDER BY DAY ASC

SELECT DAY_NAME,COUNT(*) AS N_U_S_B_D FROM Mobilesales GROUP BY DAY_NAME

SELECT BRAND,AVG(CUSTOMER_AGE) AS AVG_CUS_AGE_BY_BRAND FROM Mobilesales GROUP BY BRAND

SELECT BRAND,COUNT(DISTINCT MOBILE_MODEL) AS TOTAL_MODELS FROM mobilesales GROUP BY BRAND

SELECT	BRAND,SUM(UNITS_SOLD) AS TOTAL_UNITS_SOLD FROM Mobilesales GROUP BY BRAND HAVING SUM(UNITS_SOLD) > 500

SELECT *FROM mobilesales

SELECT CITY,COUNT(*) AS TOTAL_TARNSACTIONS FROM Mobilesales GROUP BY CITY HAVING COUNT(*) > 100

SELECT BRAND,AVG(CUSTOMER_RATINGS) AS RATINGS FROM Mobilesales GROUP BY BRAND HAVING AVG(CUSTOMER_RATINGS) > 3.5

SELECT CITY,SUM(UNITS_SOLD * PRICE_PER_UNIT) AS REVENUE FROM Mobilesales GROUP BY CITY HAVING SUM(UNITS_SOLD * PRICE_PER_UNIT) > 1000000

SELECT PAYMENT_METHOD,COUNT(PAYMENT_METHOD) AS PAYMENT_METHON_USED_MORE_THAN_100_TIMES FROM Mobilesales 
GROUP BY PAYMENT_METHOD HAVING COUNT(PAYMENT_METHOD) > 300

SELECT Brand,AVG(Price_Per_Unit) AS Average_Price FROM MobileSales GROUP BY Brand HAVING AVG(Price_Per_Unit) > 40000;

SELECT City,SUM(Units_Sold) AS Total_Units_Sold FROM MobileSales GROUP BY City HAVING SUM(Units_Sold) > 1000;

SELECT Brand,SUM(Units_Sold) AS Total_Units_Sold FROM MobileSales WHERE Brand IN ('Samsung', 'Apple') GROUP BY Brand HAVING SUM(Units_Sold) > 500;

SELECT BRAND,MOBILE_MODEL,PRICE_PER_UNIT, CASE WHEN PRICE_PER_UNIT < 20000 THEN 'BUDGET_PHONES' 
                                               WHEN PRICE_PER_UNIT BETWEEN 20000 AND 40000 THEN 'MIDIUAM_PHONES' 
											   ELSE 'PREMIUM'
											   END AS PRICE_RANGE
											   FROM mobilesales

SELECT Customer_Name,Customer_Ratings, CASE WHEN Customer_Ratings >= 4.5 THEN 'Excellent'
                                            WHEN Customer_Ratings >= 4.0 THEN 'Good'
                                            WHEN Customer_Ratings >= 3.0 THEN 'Average'
                                            ELSE 'Poor'
                                            END AS Rating_Category
                                            FROM MobileSales

SELECT Customer_Name,Customer_Age, CASE WHEN Customer_Age < 20 THEN 'Teen'
                                        WHEN Customer_Age BETWEEN 20 AND 35 THEN 'Young Adult'
                                        WHEN Customer_Age BETWEEN 36 AND 50 THEN 'Adult'
                                        ELSE 'Senior' END AS Age_Group
                                        FROM MobileSales

SELECT *FROM mobilesales

SELECT Mobile_Model,LEFT(Mobile_Model, 3) AS First_3_Characters FROM MobileSales


SELECT Year,COUNT(*) AS Total_Transactions FROM MobileSales GROUP BY Year ORDER BY Year;

SELECT Year,SUM(Units_Sold * Price_Per_Unit) AS Total_Revenue FROM MobileSales GROUP BY Year ORDER BY Year;

SELECT Month,COUNT(*) AS Total_Transactions FROM MobileSales GROUP BY Month ORDER BY Month

SELECT Month,SUM(Units_Sold * Price_Per_Unit) AS Total_Revenue FROM MobileSales GROUP BY Month ORDER BY Total_Revenue DESC

SELECT Day_Name,COUNT(*) AS Total_Transactions FROM MobileSales GROUP BY Day_Name ORDER BY Total_Transactions DESC

SELECT *FROM Mobilesales WHERE Price_Per_Unit = (SELECT MAX(PRICE_PER_UNIT) FROM mobilesales)
SELECT *FROM Mobilesales WHERE Price_Per_Unit = (SELECT MIN(PRICE_PER_UNIT) FROM mobilesales)

SELECT MAX(PRICE_PER_UNIT) AS SECOND_HIGHEST_MOBILE FROM mobilesales
WHERE ( Price_Per_Unit < (SELECT MAX(PRICE_PER_UNIT) AS SECOND_HIGHEST_MOBILE FROM mobilesales) )

WITH PremiumMobiles AS (SELECT *FROM MobileSales WHERE Price_Per_Unit > 50000)
SELECT *FROM PremiumMobiles

SELECT *FROM MobileSales WHERE Price_Per_Unit > 50000 AND Brand='Apple';

WITH PremiumMobiles AS (SELECT *FROM MobileSales WHERE Price_Per_Unit > 50000)
SELECT *FROM PremiumMobiles

WITH BrandRevenue AS (SELECT Brand,SUM(Units_Sold * Price_Per_Unit) AS Total_Revenue FROM MobileSales GROUP BY Brand)
SELECT *FROM BrandRevenue ORDER BY Total_Revenue DESC

WITH BrandRatings AS (SELECT Brand,AVG(Customer_Ratings) AS Avg_Rating FROM MobileSales GROUP BY Brand)
SELECT *FROM BrandRatings WHERE Avg_Rating > 4.5

WITH BrandPrice AS (SELECT Brand,AVG(Price_Per_Unit) AS Avg_Price FROM MobileSales GROUP BY Brand)
SELECT *FROM BrandPrice WHERE Avg_Price > 40000

WITH BrandUnits AS(SELECT Brand,SUM(Units_Sold) AS Total_Units FROM MobileSales GROUP BY Brand)
,BrandRevenue AS(SELECT Brand,SUM(Units_Sold * Price_Per_Unit) AS Total_Revenue FROM MobileSales GROUP BY Brand)
SELECT BU.Brand,BU.Total_Units,BR.Total_Revenue FROM BrandUnits BU JOIN BrandRevenue BR ON BU.Brand = BR.Brand


WITH BrandSales AS(
    SELECT Brand, SUM(Units_Sold) AS Total_Units FROM MobileSales GROUP BY Brand)
SELECT *FROM BrandSales WHERE Total_Units > 500;

WITH BrandSales AS(
    SELECT Brand,SUM(Units_Sold) AS Total_Units FROM MobileSales GROUP BY Brand)
SELECT *FROM BrandSales WHERE Total_Units > 500;

WITH RevenueCTE AS(SELECT Brand,SUM(Units_Sold * Price_Per_Unit) AS Revenue FROM MobileSales GROUP BY Brand)
SELECT Brand,Revenue, CASE
        WHEN Revenue >= 10000000 THEN 'High Revenue'
        WHEN Revenue >= 5000000 THEN 'Medium Revenue'
        ELSE 'Low Revenue'
        END AS Revenue_Category
        FROM RevenueCTE


WITH BrandRevenue AS(SELECT Brand,SUM(Units_Sold * Price_Per_Unit) AS Revenue FROM MobileSales GROUP BY Brand)
SELECT *FROM BrandRevenue WHERE Revenue > 
(SELECT AVG(Revenue)FROM BrandRevenue)

WITH RankedSales AS(SELECT Brand,Mobile_Model,Price_Per_Unit,ROW_NUMBER() OVER(ORDER BY Price_Per_Unit DESC) AS Row_Num FROM MobileSales)
SELECT *FROM RankedSales WHERE Row_Num <= 10

SELECT Brand,SUM(Units_Sold) AS Total_Units FROM MobileSales GROUP BY Brand


SELECT Brand,Units_Sold,
    SUM(Units_Sold) OVER(PARTITION BY Brand) AS Total_Units FROM MobileSales

SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,
    ROW_NUMBER() OVER(ORDER BY Price_Per_Unit DESC) AS Row_Number FROM MobileSales

SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,ROW_NUMBER() OVER(PARTITION BY Brand ORDER BY Price_Per_Unit DESC) AS Brand_Rank FROM MobileSales

SELECT Brand,Mobile_Model,Price_Per_Unit, RANK() OVER(ORDER BY Price_Per_Unit DESC) AS Price_Rank FROM MobileSales


SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,
    DENSE_RANK() OVER(ORDER BY Price_Per_Unit DESC) AS Dense_Rank
FROM MobileSales


WITH RankedMobiles AS(SELECT Brand,Mobile_Model,Price_Per_Unit,ROW_NUMBER() OVER(ORDER BY Price_Per_Unit DESC) AS RN FROM MobileSales)
SELECT *FROM RankedMobiles WHERE RN <= 3

WITH RankedMobiles AS(SELECT
        Brand,
        Mobile_Model,
        Price_Per_Unit,ROW_NUMBER() OVER(ORDER BY Price_Per_Unit DESC) AS RN FROM MobileSales)
SELECT *FROM RankedMobiles WHERE RN <= 3


SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,LAG(Price_Per_Unit) OVER(PARTITION BY Brand ORDER BY Price_Per_Unit) AS Previous_Price FROM MobileSales


SELECT Brand,Mobile_Model,Price_Per_Unit,LEAD(Price_Per_Unit) OVER(PARTITION BY Brand ORDER BY Price_Per_Unit) AS Next_Price
FROM MobileSales

SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,
    FIRST_VALUE(Price_Per_Unit) OVER
    (PARTITION BY Brand ORDER BY Price_Per_Unit) AS Lowest_Price FROM MobileSales

SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,
    LAST_VALUE(Price_Per_Unit) OVER
    (PARTITION BY Brand ORDER BY Price_Per_Unit ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Highest_Price FROM MobileSales


SELECT
    Brand,
    Mobile_Model,
    Price_Per_Unit,
    LAG(Price_Per_Unit) OVER
    (PARTITION BY Brand ORDER BY Price_Per_Unit) AS Previous_Price,Price_Per_Unit - LAG(Price_Per_Unit) OVER
    (PARTITION BY Brand ORDER BY Price_Per_Unit) AS Price_Difference FROM MobileSales

SELECT TOP 1
    Transaction_ID,
    Brand,
    Mobile_Model,
    Units_Sold,
    Price_Per_Unit,Units_Sold * Price_Per_Unit AS Revenue FROM MobileSales ORDER BY Revenue ASC

SELECT City,SUM(Units_Sold) AS Total_Units_Sold
FROM MobileSales GROUP BY City ORDER BY Total_Units_Sold DESC

SELECT CASE
        WHEN Customer_Age < 20 THEN 'Teen'
        WHEN Customer_Age BETWEEN 20 AND 35 THEN 'Young Adult'
        WHEN Customer_Age BETWEEN 36 AND 50 THEN 'Adult'
        ELSE 'Senior' END AS Age_Group,AVG(Customer_Ratings) AS Average_Rating FROM MobileSales
        GROUP BY
        CASE
        WHEN Customer_Age < 20 THEN 'Teen'
        WHEN Customer_Age BETWEEN 20 AND 35 THEN 'Young Adult'
        WHEN Customer_Age BETWEEN 36 AND 50 THEN 'Adult'
        ELSE 'Senior'
        END ORDER BY Average_Rating DESC