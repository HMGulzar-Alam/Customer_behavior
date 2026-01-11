select * from customer_behavior.eda_summary;

-- what is the total revenue generate by male vs female customers?
	select gender, sum(purchase_amount) as Revenue 
	from customer_behavior.eda_summary
	group by gender;
  
-- which customer used a discount but still spent more than the average purchace amount?  
select customer_id,purchase_amount 
from customer_behavior.eda_summary
where discount_applied = 'Yes' and purchase_amount >= (select avg(purchase_amount) from customer_behavior.eda_summary);

-- which are the top 5 products with the highest average review rating?
select item_purchased, round(avg(review_rating),2) as "Avg Products Rating"
from customer_behavior.eda_summary
group by item_purchased
order by avg(review_rating) desc
limit 5;

-- compare the average purchased amount between standard & express shipping?
select shipping_type, round(avg(purchase_amount),2) as "Avg Purchased Amount"  
from customer_behavior.eda_summary
where shipping_type in ('standard','express')
group by shipping_type;

-- Do subscribed customers spend more? compare average spend & total revenue between subscribers & not subscribers? 
select subscription_status, 
count(customer_id) as total_customers,
avg(purchase_amount) as avg_spend
group by 
 from customer_behavior.eda_summary;
 
 