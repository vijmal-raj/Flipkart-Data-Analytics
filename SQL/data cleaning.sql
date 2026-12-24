CREATE DATABASE flipkart_analysis;

USE flipkart_analysis;


CREATE USER 'flipkart_user'@'localhost'
IDENTIFIED BY 'iwantjob2027';

GRANT ALL PRIVILEGES ON flipkart_analysis.*
TO 'flipkart_user'@'localhost';

USE flipkart_analysis;

SELECT COUNT(*)
FROM flipkart_raw;

SELECT *
FROM flipkart_raw
LIMIT 10;

//////////////////////////////--- backup

create table flipkart_stagging like flipkart_raw;
insert into flipkart_stagging 
select * from flipkart_raw;

SELECT COUNT(*)
FROM flipkart_stagging;


 //////// -- data profiling
 
select * from flipkart_stagging limit 10;
select count(*) from flipkart_stagging;

describe flipkart_stagging;

select count(distinct(uniq_id)) from flipkart_stagging;
select count(distinct(brand)) from flipkart_stagging;
select count(distinct(pid)) from flipkart_stagging;

select distinct(is_FK_Advantage_product) from flipkart_stagging;
select distinct(product_rating) from flipkart_stagging;
select distinct(overall_rating) from flipkart_stagging;

//////////////// -- duplicate records

select pid , count(*)
from flipkart_stagging 
group by pid 
having  count(*) > 1;

select * from flipkart_stagging limit 10;

select uniq_id , count(*)
from flipkart_stagging 
group by uniq_id 
having  count(*) > 1;

SELECT COUNT(*)
FROM flipkart_stagging;

TRUNCATE TABLE flipkart_stagging;

insert into flipkart_stagging 
select * from flipkart_raw;

select count(*) from flipkart_stagging;

SELECT *
FROM flipkart_stagging
WHERE pid IN (
    'JEAEGE8Q8GXYFTGU',
    'ACCEJ6TESY7AFT5W'
)
ORDER BY pid;

select * , row_number() over(partition by pid order by pid) as row_num
from flipkart_stagging;

with duplicate_cte as
(
	select* , row_number() over(partition by pid order by uniq_id) as row_num
    from flipkart_stagging
    )
select * from duplicate_cte where row_num >1;


with duplicate_cte as
(
	select uniq_id , row_number() over(partition by pid order by uniq_id) as row_num
    from flipkart_stagging
    where pid in (
    'ACCEJ6TESY7AFT5W',
    'JEAEGE8Q8GXYFTGU'
    )
)
delete from flipkart_stagging
where uniq_id in(select uniq_id from duplicate_cte where row_num >1);

select uniq_id , row_number() over(partition by pid order by uniq_id) as row_num
    from flipkart_stagging
    where pid in (
    'ACCEJ6TESY7AFT5W',
    'JEAEGE8Q8GXYFTGU'
    );
    
select count(*) from flipkart_stagging;




 //////////// -- missing values 
 
 
 select count(*) , brand 
 from  flipkart_stagging 
 
 where brand is null
 group by brand ;
    
 select count(*) from flipkart_stagging where brand != '';   
 SELECT COUNT(*)
FROM flipkart_stagging
WHERE brand IS NULL
   OR TRIM(brand) = '';
   
   
   SELECT
    SUM(CASE WHEN brand = '' THEN 1 ELSE 0 END) AS missing_brand,
    SUM(CASE WHEN retail_price = '' THEN 1 ELSE 0 END) AS missing_price,
    SUM(CASE WHEN description = '' THEN 1 ELSE 0 END) AS missing_description
FROM flipkart_stagging;



select 
sum(case when brand is null or trim(brand) = '' then 1 else 0 end) as missing_rows,
sum(case when `description` is null or trim(description) = '' then 1 else 0 end) as missing_description,
sum(case when retail_price is null or trim(retail_price) = '' then 1 else 0 end) as missing_price
from flipkart_stagging;

///////////// -- replace some thing with missing values

select product_name , brand,description, product_specifications
from flipkart_stagging where brand is null or trim(brand) = '';

update flipkart_stagging set brand = "unknown"
where brand is null or trim(brand) = '';

select retail_price from flipkart_stagging where retail_price is null or trim(retail_price) = ''; 
update flipkart_stagging 
set retail_price = null 
where retail_price ='';


update flipkart_stagging set product_rating = null
where  product_rating = 'No rating available';


select overall_rating from flipkart_stagging
where overall_rating ='No rating available' and overall_rating ='';

update flipkart_stagging 
set overall_rating = null
where overall_rating = 'No rating available';

update flipkart_stagging 
set discounted_price = null
where discounted_price = '';

update flipkart_stagging 
set description = null
where description = '';

update flipkart_stagging 
set product_specifications = null
where product_specifications = '';

/////////// -- standardize text values

select length(brand) , length(trim(brand)) from flipkart_stagging
where length(brand) != length(trim(brand)) ;

select length(product_name) , length(trim(product_name)) from flipkart_stagging
where length(product_name) != length(trim(product_name)) ;

select length(uniq_id) , length(trim(uniq_id)) from flipkart_stagging
where length(uniq_id) != length(trim(uniq_id)) ;

# everything is perfect 

///////////  -- data type conversion 

select max(char_length(pid)) from flipkart_stagging;
select max(char_length(uniq_id)) from flipkart_stagging;
select max(char_length(brand)) from flipkart_stagging;
select max(char_length(product_name)) from flipkart_stagging;

SELECT retail_price
FROM flipkart_stagging
WHERE retail_price NOT REGEXP '^[0-9]+([.][0-9]+)?$';

SELECT retail_price
FROM flipkart_stagging
WHERE CAST(retail_price AS DECIMAL(12,2)) <= 0;

alter table flipkart_stagging 
modify column retail_price decimal(12,2);
alter table flipkart_stagging 
modify column discounted_price decimal(12,2);
alter table flipkart_stagging 
modify column product_rating decimal(12,2);
alter table flipkart_stagging 
modify column overall_rating decimal(12,2);


DESCRIBE flipkart_stagging;

alter table flipkart_stagging
modify column uniq_id varchar(50);
alter table flipkart_stagging
modify column pid varchar(50);
alter table flipkart_stagging
modify column brand varchar(50);
alter table flipkart_stagging
modify column product_name text;
alter table flipkart_stagging
modify column product_url text;

select * from flipkart_stagging;

////////////////// -- convert date & time 

select crawl_timestamp from flipkart_stagging;

SELECT DISTINCT RIGHT(crawl_timestamp, 5)
FROM flipkart_stagging;

update flipkart_stagging 
set crawl_timestamp = left(crawl_timestamp , 19);
alter table flipkart_analysis.flipkart_stagging
modify column crawl_timestamp datetime;

select * from flipkart_analysis.flipkart_stagging;

alter table flipkart_stagging
rename column crawl_timestamp to date_time;

 /////////// -- product_category_tree
 
 select distinct product_category_tree from flipkart_stagging;
 
 select substring_index(product_category_tree, '>>' , 1) as main_category from flipkart_stagging;
 alter table flipkart_stagging
 add column main_category text;
 update flipkart_stagging 
 set main_category = substring_index(product_category_tree, '>>' , 1);
 update flipkart_analysis.flipkart_stagging 
 set main_category = replace (main_category , '["' , '') ;

select main_category from flipkart_stagging;

update flipkart_stagging 
set main_category = replace(main_category , '"]' , '');

UPDATE flipkart_stagging
SET main_category = TRIM(main_category);

select count(distinct main_category) from flipkart_stagging;

select main_category , count(*) 
from flipkart_stagging group by main_category
order by count(*) desc;

SELECT product_name, product_category_tree, main_category
FROM flipkart_stagging
WHERE product_category_tree NOT LIKE '%>>%';

/////////////-- checkingggg

select * from flipkart_stagging;

describe flipkart_stagging;

SELECT product_name  from flipkart_stagging where retail_price <=0 OR discounted_price <=0 OR discounted_price > retail_price;

select count(*) from flipkart_stagging where retail_price is null or discounted_price is null;

select
	count(case when retail_price is null then 1 end) as missing_retail_price,
    count(case when discounted_price is null then 1 end) as missing_discounted_price,
    count(case when retail_price & discounted_price is null then 1 end)as both_missing
from flipkart_stagging;

select pid , count(*) from flipkart_stagging group by pid having count(*) >1; 

SELECT product_name,
       product_category_tree,
       main_category
FROM flipkart_stagging
WHERE product_category_tree NOT LIKE '%>>%'
LIMIT 20;

select count(*) as affect_r from flipkart_stagging where product_category_tree not like '%>>%';
select distinct  main_category from flipkart_stagging where product_category_tree not like '%>>%';

select distinct  main_category from flipkart_stagging where product_category_tree not like '%>>%'
order by main_category;

select distinct main_category from flipkart_stagging where product_category_tree like '%>>%' order by main_category;

select distinct main_category from flipkart_stagging
where product_category_tree not like '%>>%' and main_category not in (
	select distinct main_category from flipkart_stagging where product_category_tree like'%>>%'
    and main_category is not null)
order by main_category;

SELECT DISTINCT
    a.product_name,
    a.main_category AS incorrect_category,
    b.main_category AS correct_category
FROM flipkart_stagging AS a
JOIN flipkart_stagging AS b
    ON a.product_name = b.product_name
WHERE a.product_category_tree NOT LIKE '%>>%'
AND b.product_category_tree LIKE '%>>%'
AND a.main_category <> b.main_category;

select a.product_name , count(distinct b.main_category) as category_count 
from flipkart_stagging as a
join flipkart_stagging as b
	on a.product_name = b.product_name
where a.product_category_tree not like '%>>%'
and b.product_category_tree like '%>>%'
group by a.product_name
having count(distinct b.main_category) >1;


select product_name,
       main_category AS old_category,
       'Uncategorized' AS new_category
from flipkart_stagging
where product_category_tree not like '%>>%'
and main_category not in  (
    select distinct main_category from flipkart_stagging
    where product_category_tree LIKE '%>>%' and main_category is not null
);


update flipkart_stagging as a
left join flipkart_stagging as b
	on a.main_category = b.main_category
    and b.product_category_tree like '%>>%'
set a.main_category = 'incategorized' where a.product_category_tree not like '%>>%'
and b.main_category is null;

SELECT COUNT(DISTINCT main_category) AS total_categories
FROM flipkart_stagging;

//////////////////////////////////////// -- Exploratory Data Analysis (EDA)

SELECT *
FROM flipkart_analysis.flipkart_stagging;

select count(*) from flipkart_stagging;

SELECT uniq_id,
       date_time,
       pid,
       product_name,
       main_category,
       brand,
       retail_price,
       discounted_price,
       product_rating,
       overall_rating,
       is_FK_Advantage_product
FROM flipkart_analysis.flipkart_stagging;