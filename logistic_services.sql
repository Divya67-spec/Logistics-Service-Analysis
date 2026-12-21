--Finding total null values--
select count(*) from shipment_2026 as sh
where not(sh is not  null)

select count(*) from shipment as s
where not(s is not  null)

select count(*) from carriers as c
where not(c is not  null)

select count(*) from customers as c
where not(c is not  null)

select count(*) from routes as r
where not(r is not  null)

--spliting shipment date into two column --
alter table shipment
 add column ship_date date,
 add column ship_time time;

update shipment
set ship_date= to_timestamp(shipment_date,'DD-MM-YYYY HH24:MI')::date, 
    ship_time= to_timestamp(shipment_date,'DD-MM-YYYY HH24:MI')::time;

alter table shipment
	alter column estimated_delivery type date
	using to_date(nullif(estimated_delivery,''),'DD-MM-YYYY'),
	alter column actual_delivery type date 
	using to_date(nullif(actual_delivery,''),'DD-MM-YYYY'),
	alter column weight_kg type float
	using nullif(weight_kg,'')::float,
	alter column quantity type int
	using nullif(quantity,'')::int,
	alter column freight_revenue type float
	using nullif(freight_revenue,'')::float,
	alter column freight_rate type float
	using nullif(freight_rate,'')::float;
	
update shipment
set is_void= case upper(trim(is_void))
                 when 'Y' then 'Yes'
				 when 'N' then 'No'
				 else is_void
			 end;


select*from routes,
alter table routes
alter column distance_miles type int
using nullif(distance_miles,'')::int,
alter column estimated_transit_days type int
using nullif(estimated_transit_days,'')::int;

update routes
set is_active=case upper(trim(is_active))
                  when 'Y' then 'Yes'
				  when 'N' then 'No'
				  else is_active
			  end;

alter table shipment_2026
 add column ship_date date,
 add column ship_time time;

update shipment_2026
set ship_date= to_timestamp(shipment_date,'DD-MM-YYYY HH24:MI')::date, 
    ship_time= to_timestamp(shipment_date,'DD-MM-YYYY HH24:MI')::time;

alter table shipment_2026
	alter column estimated_delivery type date
	using to_date(nullif(estimated_delivery,''),'DD-MM-YYYY'),
	alter column actual_delivery type date 
	using to_date(nullif(actual_delivery,''),'DD-MM-YYYY'),
	alter column weight_kg type float
	using nullif(weight_kg,'')::float,
	alter column quantity type int
	using nullif(quantity,'')::int,
	alter column freight_revenue type float
	using nullif(freight_revenue,'')::float,
	alter column freight_rate type float
	using nullif(freight_rate,'')::float;
	
update shipment_2026
set is_void= case upper(trim(is_void))
                 when 'Y' then 'Yes'
				 when 'N' then 'No'
				 else is_void
			 end;



select*from carriers
 alter table carriers
 alter column contract_start type date
 using to_date(nullif(contract_start,''),'YYYY-MM-DD'),
 alter column contract_end type date
 using to_date(nullif(contract_end,''),'YYYY-MM-DD');

 update carriers
 set is_active=case upper(trim(is_active))
                   when 'N' then 'No'
				   when 'Y' then 'Yes'
				   else is_active
				end;
 
alter table carriers_2026
 alter column contract_start type date
 using to_date(nullif(contract_start,''),'DD-MM-YYYY'),
 alter column contract_end type date
 using to_date(nullif(contract_end,''),'DD-MM-YYYY');

 update carriers_2026
 set is_active=case upper(trim(is_active))
                   when 'N' then 'No'
				   when 'Y' then 'Yes'
				   else is_active
				end;
		
select*from fuel_rates 
alter table fuel_rates 
alter column fuel_surcharge_pct type float
using nullif(fuel_surcharge_pct,'')::float,
alter column diesel_price_usd type float
using nullif(diesel_price_usd,'')::float,
alter column effective_from type date
using to_date(nullif(effective_from,''),'MM-DD-YYYY'),
alter column upload_timestamp type timestamp
using to_timestamp(nullif(upload_timestamp,''),'MM-DD-YYYY HH24:MI');


alter table fuel_rates
alter column effective_to type date 
 using case
       when trim(effective_to)='2023-02-30'
	       then date '2023-02-28'
	   when trim(effective_to)='2024-02-30'
	        then date '2024-02-28'
       when trim(effective_to)~'^\d{4}[-/]\d{1,2}[-/]\d{1,2}'
	        then to_date(trim(effective_to),'YYYY-MM-DD')
	   when trim(effective_to)~'^\d{1,2}[-/]\d{1,2}[-/]\d{4}'
	        then to_date(trim(effective_to),'DD-MM-YYYY')
	   end; 


alter table fuel_rates_2025
alter column fuel_surcharge_pct type float
using nullif(fuel_surcharge_pct,'')::float,
alter column diesel_price_usd type float
using nullif(diesel_price_usd,'')::float,
alter column effective_from type date
using to_date(nullif(effective_from,''),'MM-DD-YYYY'),
alter column effective_to type date
using to_date(nullif(effective_to,''),'DD-MM-YYYY'),
alter column upload_timestamp type timestamp
using to_timestamp(nullif(upload_timestamp,''),'MM-DD-YYYY HH24:MI');

alter table customers
alter column credit_limit type int
using nullif(credit_limit,'')::int,
alter column join_date type date
using to_date(nullif(join_date,''),'YYYY-MM-DD');

update customers 
set is_active=case upper(trim(is_active))
                  when 'Y' then 'Yes'
				  when 'N' then 'No'
				  else is_active
			  end;
				  

select*from shipment
update shipment
set freight_revenue=null
where freight_revenue=0;
update shipment_2026
set freight_revenue=null
where freight_revenue=0;



select count(weight_kg) from shipment_2026
where weight_kg=-1;

update shipment 
set weight_kg=null
where weight_kg<0 or weight_kg=0;





select shipment_id, count(*)from shipment
group by shipment_id
having count(*)>1

update shipment_2026 
set weight_kg=null
where weight_kg<0 or weight_kg=0;

alter table shipment
drop column shipment_date 
drop column ingestion_timestamp


alter table shipment_2026
drop column shipment_date,
drop column ingestion_timestamp;


select customer_id,count(*)from customers
group by customer_id
having count(*)>1


alter table shipment
add column month_ int,
add column year_ int,
add column week_ int,
add column month_name varchar(15),
add column weekday_ varchar(15);

update shipment
set month_= extract(month from ship_date),
    year_=extract(year from ship_date),
    week_= extract(week from ship_date),
    month_name =to_char(ship_date,'FMMonth'),
    weekday_= to_char(ship_date,'FMDay');

alter table shipment_2026
add column month_ int,
add column year_ int,
add column week_ int,
add column month_name varchar(15),
add column weekday_ varchar(15);

update shipment_2026
set month_= extract(month from ship_date),
    year_=extract(year from ship_date),
    week_= extract(week from ship_date),
     month_name =to_char(ship_date,'FMMonth'),
     weekday_= to_char(ship_date,'FMDay');

--Adding year column in fuel table--
alter table fuel_rates
add column year_ int

update fuel_rates
set year_= extract(year from effective_from)

alter table fuel_rates_2025
add column year_ int

update fuel_rates_2025
set year_= extract(year from effective_from)

alter table carriers
add column year_ int

update carriers
set year_= extract(year from contract_start)

alter table carriers_2026
add column year_ int

update carriers_2026
set year_= extract(year from contract_start)

alter table carriers
rename column year_ to start_year;
alter table carriers
add column end_year int;
update carriers
set end_year=extract(year from contract_end);

select*from carriers

alter table carriers_2026
rename column  year_ to start_year;

alter table carriers_2026
add column end_year int;

update carriers_2026
set end_year= extract(year from contract_end);
--Adding delay in delivery column--
alter table shipment
add column delay_in_delivery int
alter table shipment_2026
add column delay_in_delivery int


update shipment 
set delay_in_delivery=actual_delivery-estimated_delivery;
update shipment_2026 
set delay_in_delivery=actual_delivery-estimated_delivery;

update shipment
set delay_in_delivery=0
where delay_in_delivery<0;
update shipment_2026
set delay_in_delivery=0
where delay_in_delivery<0;
 --Analyzing customer churn--
select c.customer_id, c.customer_name,c.sector,sum(s.quantity) as quantity,round(sum(s.freight_revenue)::numeric,2) as revenue,
round(avg(s.delay_in_delivery)::numeric,2)as avg_delay,c.is_active as active
from customers as c
right join new_ship as s
on s.customer_id=c.customer_id
group by c.customer_id,c.customer_name,c.sector,c.is_active 
order by avg(s.delay_in_delivery) desc;


--create view with shipment tables-- 
 create view new_ship as (select*from shipment
Union all
select*from shipment_2026
order by ship_date)


--Find route with most delay in delivery--
select r.route_id,r.origin_city,r.region,sum(n.delay_in_delivery)as delay_in_days,
dense_rank() over(order by sum(n.delay_in_delivery) desc)as ranking
from new_ship as n
left join routes as r
on r.route_id=n.route_id
group by r.route_id,r.origin_city,r.region
order by ranking

--Count total shipment together total revenue and total quantity--
select c.carrier_id,c.carrier_name,coalesce(sum(n.quantity),0)as quantity,coalesce(round(sum(n.freight_revenue)::numeric,2),0)as revenue,count(n.shipment_id)as total_shipment,
dense_rank() over(order by count(n.shipment_id) desc)as carrier_rank
from carriers as c
left join new_ship as n
on n.carrier_id=c.carrier_id
group by c.carrier_id,c.carrier_name
order by carrier_rank

--Finding total shipment based on shipment status--
select shipment_status,count(shipment_id) as total_shipment
from new_ship
group by shipment_status
order by count(shipment_status) desc


--Analyzing customer activity_status--
create view customer_analyse as ( with gaps as(
select c.customer_id,c.customer_name,c.account_tier,n.shipment_id,n.ship_date,
lead(n.ship_date) over (partition by c.customer_id order by n.ship_date)-n.ship_date as days_next_order from customers as c
left join new_ship as n
on n.customer_id=c.customer_id)
,customer_stats as (select customer_id,customer_name,account_tier,
count(shipment_id)as total_orders, max(ship_date) as last_order_date,
round(avg(days_next_order)::numeric,2)avg_days, 
(select max(ship_date) from new_ship)-Max(ship_date) as days_since_last_order
from gaps group by customer_id,customer_name,account_tier)
 select*,
         case 
		     when total_orders=0 then 'Never ordered'
             when days_since_last_order>180 then 'Inactive'
             when days_since_last_order>90 then 'At risk'
		     when total_orders=1 then 'One time'
             else 'Active'
		 end as activity_status
from customer_stats
order by days_since_last_order  desc nulls last);

--Year over year analysis of revenue--
with yearly as(select year_,round(sum(freight_revenue)::numeric,2) as revenue
      from new_ship
	  group by year_
),
prev_year as (
      select year_,revenue, 
      lag(revenue)over (order by year_) as previous_revenue
from yearly 
)
select year_,
revenue as current_year,
previous_revenue as previous_year,
round((revenue-previous_revenue)/nullif(previous_revenue,0)*100,2) as yoy_growth
from prev_year
order by year_;

--How many rows for every year have null freight revenue--
select year_,count(*) as total_rows,count(freight_revenue) as total_rows_with_revenue
from new_ship
group by year_
order by year_



--How many rows for every month have null freight revenue--
select month_,count(*) as total_rows,count(freight_revenue) as total_rows_with_revenue
from new_ship
group by month_
order by month_
--creating view for fuel spending--
create view fuel_spending as (select*
from fuel_rates
union all
select*from fuel_rates_2025
order by effective_from)


--Net spending on fuel over years--
select year_,
(total_spending-shipping_charges)as net_spending from(
select year_,round(sum(diesel_price_usd)::numeric,3)as total_spending,round(sum(fuel_surcharge_pct)::numeric,3)as shipping_charges
from fuel_spending
group by year_
order by year_
)

--Total shipments for each and every year--
select year_,month_,count(shipment_id)
from new_ship
group by year_,month_
order by year_,month_












