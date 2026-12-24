use flipkart_analysis;
select * from flipkart_stagging limit 5;

select count( distinct product_name) from flipkart_stagging;

select product_name , count(product_name) from flipkart_stagging group by product_name;
select count( distinct brand) from flipkart_stagging;  #3371

select count( distinct main_category) from flipkart_stagging;   #265

select avg(retail_price) from flipkart_stagging;
select avg(discounted_price) from flipkart_stagging;
select avg(product_rating) from flipkart_stagging;

select main_category  , count(*) as total_products from flipkart_stagging
group by main_category order by total_products desc;

select brand  , count(*) as total_products from flipkart_stagging
group by brand order by total_products desc;

select main_category , round(avg((retail_price - discounted_price) / retail_price * 100 ), 2) as avg_discount
from flipkart_stagging group by main_category order by avg_discount desc;




select main_category , round(avg((retail_price - discounted_price) / retail_price * 100), 2) as discount_p 
from flipkart_stagging
group by main_category
having main_category <> 'uncategorized'
order by round(avg((retail_price - discounted_price) / retail_price * 100), 2) desc ;

describe flipkart_stagging;

select main_category , round(avg(discounted_price),2) as avg_dp ,  round(avg(retail_price),2) as avg_rp ,
count(*) as total_pc from flipkart_stagging
where main_category <> 'uncategorized'
group by main_category order by round(avg(discounted_price),2) desc 
limit 10; 

select brand ,count(product_rating) rated_products , round(avg(product_rating),2) as avg_pr from flipkart_stagging
where product_rating is not null and brand is not null and trim(brand)<>''
group by brand having count(*) > 10 
order by avg_pr desc limit 10;


select product_name , brand , product_rating , overall_rating from flipkart_stagging
where product_rating is not null and product_name is not null
and lower(trim(brand)) <>'unknown'
order by product_rating desc 
limit 10;


select product_name , brand , retail_price , discounted_price , 
round((retail_price - discounted_price )/ retail_price * 100, 2) as discount_percentage
from flipkart_stagging
where retail_price is not null and discounted_price is not null and trim(brand) <> 'unknown'
and retail_price >0
order by discount_percentage desc 
limit 10;


select brand , count(product_name) , round(avg(retail_price),2) as avg_retail , round(avg(discounted_price),2) as avg_dis
from flipkart_stagging 
where brand is not null and lower(trim(brand)) <> 'unknown' 
group by brand
having avg_retail is not null and avg_dis is not null
order by avg_dis desc limit 10;



select  count(*) as count ,  
case
	when  discounted_percentage < 10 then 'low discount'
    when  discounted_percentage < 30 then 'moderate discount'
    when  discounted_percentage < 50 then 'high discount'
    when  discounted_percentage <= 70 then 'very high discount'
	else 'extreme discount' 
end as category
from 
	(select product_name , round( (retail_price - discounted_price) / retail_price * 100 ,2) as discounted_percentage
		from flipkart_stagging where retail_price > 0 and discounted_price is not null)
as discount_data
group by category
order by count(*) desc;


select count(*) , 
case 	
	when discounted_price < 500 then 'budget'
    when discounted_price < 1000 then 'affordable'
    when discounted_price < 5000 then 'mid-range'
	when discounted_price < 10000 then 'premium'
else 'luxury' end as segment
from flipkart_stagging
group by segment
order by count(*) desc;

describe flipkart_stagging;

select main_category , count(product_rating) as total_rated_products , round(avg(product_rating) ,2) as avg_rating
from flipkart_stagging
where main_category <> 'uncategorized'
group by main_category
having total_rated_products >= 10
order by avg_rating desc limit 10
;

select brand , count(product_name) as total_products , round(avg((retail_price - discounted_price) / retail_price * 100),2) as avg_ds
from flipkart_stagging
where brand is not null and lower(trim(brand)) <> 'unknown'and retail_price is not null and retail_price >0
group by brand
having total_products >=10 
order by avg_ds desc limit 10;



select product_name , discounted_price
from flipkart_stagging
where discounted_price > (select avg(discounted_price) from flipkart_stagging);

select product_name , discounted_price , (select avg(discounted_price) from flipkart_stagging) as avg_price , 
discounted_price - (select avg(discounted_price) from flipkart_stagging) as price_diff
from flipkart_stagging;


select product_name , main_category, discounted_price ,avg_price , discounted_price - avg_price as price_diff
from 
(
	select product_name , main_category ,discounted_price, 
			(
				select avg(t2.discounted_price) from flipkart_stagging as t2 
				where t1.main_category = t2.main_category
			) as avg_price
    from flipkart_stagging as t1
) as sub
where discounted_price > avg_price
;



select product_name ,main_category , discounted_price , price_rank
from (select  product_name ,main_category , discounted_price ,
 row_number() over(partition by main_category order by discounted_price desc) as price_rank 
from  flipkart_stagging)as sub
WHERE price_rank <= 3;

select product_name , main_category , discounted_price , 
row_number() over(partition by main_category order by discounted_price) as row_num , 
rank() over(partition by main_category order by discounted_price ) as `rank`,
dense_rank() over(partition by main_category order by discounted_price) as `dense_rank`
from flipkart_stagging;

select product_name , main_category , discounted_price , 
sum(discounted_price) over(partition by main_category) as category_total , 
(discounted_price / category_total) *100 as contribution_percentage
from (
	select product_name , main_category , discounted_price , 
    sum(discounted_price) over(partition by main_category) as category_total from flipkart_stagging
) as sub;


select product_name , main_category , discounted_price , previous_price , discounted_price - previous_price as price_diff
 from 
		(
			select product_name , main_category , discounted_price ,
		    lag(discounted_price) over(partition by main_category order by discounted_price) as previous_price
            from flipkart_stagging
		)
as sub;

select product_name , main_category , discounted_price , 
sum(discounted_price) over(partition by main_category order by discounted_price 
rows between unbounded preceding and current row) as running_row

from flipkart_stagging;

ALTER USER 'root'@'localhost'
IDENTIFIED BY 'YourNewPassword';