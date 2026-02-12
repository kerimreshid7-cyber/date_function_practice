/*🔹 Challenge 1 — Orders Per Month

Business Question:
How many orders did we receive each month?
*/

 
 select date_trunc('month',order_date) as month ,count (*) 
 from orders group by date_trunc('month',order_date) order by month; 



/*🔹 Challenge 2 — Monthly Revenue
Calculate:
(price × quantity) - discount
Grouped by month.
*/

with revenue as (select total_revenue=(amount*quantity)-coalesce(discount,0),sum (total_revenue) group by total_revenue)
  select total_revenue from sales










