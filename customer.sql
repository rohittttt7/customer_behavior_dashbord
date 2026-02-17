select * from customer limit 20;

-- q1 what is the total revenue generted by male and female customer
select gender ,sum(purchase_amount) as revenue
from customer
group by gender;

-- q2 which customer used a discount but still spent more thn average purchase amount

select customer_id ,purchase_amount 
from customer 
where discount_applied = 'Yes' and 
purchase_amount>=(select AVG(purchase_amount) from customer);

-- q3 which are the top 5 product with the highst average review rating

select item_purchased, ROUND(AVG(review_rating::numeric),2)
from customer
group by item_purchased
order by AVG(review_rating)
desc limit 5;

-- q4 compare the average purchaseamount between stander and express shipping
select shipping_type,ROUND(AVG(purchase_amount),2)
from customer
where shipping_type in ('Standard','Express')
group by shipping_type

-- q5 do subscribe customer spend more compare average and total revenu between subscriber and non subscriber

select subscription_status,
COUNT(customer_id) as total_customer,
ROUND(AVG(purchase_amount),2) as avg_spend,
ROUND(SUM(purchase_amount),2) as total_revenue
from customer
group by subscription_status
order by total_revenue,avg_spend desc;

-- q6 which 5 product have the highst percentage of purchase with discount applied

select item_purchased,
round(100 * sum(case when discount_applied= 'Yes'
then 1 else 0 end)/count(*),2) as discount_rate
from customer
group by item_purchased
order by discount_rate desc
limit 5


-- q.7 segement customer nto new returning , and loyal based their total numer of previos purchase and show the count of each sagment 

select * from customer

with customer_type as(
select customer_id,previous_purchases,
case
when previous_purchases =1 then 'new'
when previous_purchases between 2 and 10 then 'returning'
else 'loyal'
end as customer_segment
from customer
)
select customer_segment,count(*) as "number of customer"
from customer_type
group by customer_segment

-- q7 what are the top 3 most purchased product with in each category

with item_counts as(
select category,item_purchased,
count(customer_id) as total_orders,
ROW_NUMBER()over(partition by category
order by count(customer_id)desc)as item_rank
from customer
group by category,item_purchased
)
select item_rank, category,item_purchased,total_orders
from item_counts
where item_rank <=3;

-- q9 are customer who are repeat buyer(more than 5 previouss purchased) also likely to subscibe
select subscription_status,
count (customer_id) as repeat_buyers
from customer
where previous_purchases >5
group by subscription_status

-- q10 what is the revenue contribution of each age group
select age_group,
sum(purchase_amount)as total_revenue
from customer
group by age_group
order by total_revenue desc