/*🔹 Challenge 1 — Orders Per Month

Business Question:
How many orders did we receive each month?
*/

 
 select date_trunc('month',order_date) as month ,count (*) 
 from orders group by date_trunc('month',order_date) order by month; 

--This query helps us to show total orders per month using grouping.

/*🔹 Challenge 2 — Monthly Revenue
Calculate:
(price × quantity) - discount
Grouped by month.
*/

bi_project=# select month,total_revenue from (select  date_trunc('month',order_date)as month ,
 sum(amount*quantity- coalesce(discount,0))as total_revenue from orders_manual 
 group by  date_trunc('month',order_date) order by total_revenue desc) t;
       




/*🔹 Challenge 3 — Orders Per Month  (its similar to challenge 1 but 
the differece is what if null values in order date )

Business Question:
How many orders did we receive each month?

*/

select coalesce(date_trunc('month',order_date)::text,'pending')as month ,count(*)as total_order_permonth 
from orders_manual group by month order by total_order_permonth desc; 




/*🔹 Challenge 4— Management asks:
How many orders do we receive each month?
They want to understand seasonality.
*/


select coalesce(date_trunc('month',order_date):: text,'pending') as month , count(*) as total_orders_per_month 
from orders_manual   group by month order by total_orders_per_month desc;

--In this query coalsce is used for if there is ordera-date null then it gives pending as month then .
--count(*) counts all null values  in the out we will show total  orders per month 



/*🔹 ✅ Challenge 5 — Monthly Revenue Trend (Trend Analysis)
Business Scenario
Finance team asks:
How is revenue changing month by month?
They want to see growth or decline.
*/

select  date_trunc('month',order_date)as month,sum(amount*quantity -coalesce(discount,0) ) as revenue_per_month from orders_manual 
group by month order by month;




/*🔹 ✅ Challenge 6 — Delivery Time Analysis (Date Functions + Business Logic)
Business Scenario
Operations manager asks:
What is the average delivery time in days per month?
Delivery time = shipped_date − order_date
*/


select date_trunc('month',order_date) as month ,avg(shipped_date-order_date) as average_delivery_time 
from orders_manual where order_date is not null and shipped_date is not null   group by month order by month;

/*✅ Challenge 7 — Month-to-Month Growth Using LAG
Business Scenario
CEO asks:
Compared to last month, did we grow or decline? */











































