-- Chitti 09/09  V0.1 Added bound query for gifts_allocation in AMS domain
-- terukula V0.1 09/28/2022 joined <fy_credited_gifts_allocation> variable to calculate credit fiscal year for gifts_allocation in AMS domain
-- kamaldeep 9/28/2022 adding not null condition for gift id ,soft credit amount,soft credit id and sequence
-- jgogineni 09/29 AMS-136 adding current_fiscal_year
-- navya 12/09/2022 AMS-317 Updating references

with gifts_allocation as
(
select
cast(ams_gifts_allocation_fulfillment.<gift id> as varchar) as gift_id,
cast(ams_gifts_allocation_fulfillment.<soft credit id> as varchar) as soft_credit_id,
cast(ams_gifts_allocation_fulfillment.<gift allocation id> as varchar) as gift_allocation_id,
ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<soft credit amount>,'[^0-9.]', '') as float), 0) as soft_credit_amount,  
cast(ams_gifts_allocation_fulfillment.<intake date> as timestamp) as intake_dt,
cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp) as gift_dt,
					 
case 
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> < 50 then to_number(concat(20,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> > 50 then to_number(concat(19,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) and (MONTH(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) + 1
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp))
  else TO_NUMBER(cast(ams_gifts_allocation_fullfillment.<credit fiscal year> as varchar))
end as credit_fiscal_year
  
from <[AMS].[gifts_allocation].{fulfillment}> as ams_gifts_allocation_fulfillment
where ams_gifts_allocation_fulfillment.<soft credit id> is not null
and ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<soft credit amount>,'[^0-9.]', '') as float), 0) >= 0

union

select
cast(ams_gifts_allocation_fulfillment.<gift id> as varchar) as gift_id,
cast(ams_gifts_allocation_fulfillment.<second soft credit id> as varchar) as soft_credit_id,
cast(ams_gifts_allocation_fulfillment.<gift allocation id> as varchar) as gift_allocation_id,
ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<second soft credit amount>,'[^0-9.]', '') as float), 0) as soft_credit_amount,  
cast(ams_gifts_allocation_fulfillment.<intake date> as timestamp) as intake_dt,
cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp) as gift_dt,
					 
case 
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> < 50 then to_number(concat(20,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> > 50 then to_number(concat(19,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) and (MONTH(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) + 1
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp))
  else TO_NUMBER(cast(ams_gifts_allocation_fullfillment.<credit fiscal year> as varchar))
end as credit_fiscal_year
					  
from <[AMS].[gifts_allocation].{fulfillment}> as ams_gifts_allocation_fulfillment
where ams_gifts_allocation_fulfillment.<second soft credit id> is not null
and ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<second soft credit amount>,'[^0-9.]', '') as float), 0) >= 0
  
union

select
cast(ams_gifts_allocation_fulfillment.<gift id> as varchar) as gift_id,
cast(ams_gifts_allocation_fulfillment.<third soft credit id> as varchar) as soft_credit_id,
cast(ams_gifts_allocation_fulfillment.<gift allocation id> as varchar) as gift_allocation_id,
ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<third soft credit amount>,'[^0-9.]', '') as float), 0) as soft_credit_amount,    
cast(ams_gifts_allocation_fulfillment.<intake date> as timestamp) as intake_dt,
cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp) as gift_dt,
					 
case 
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> < 50 then to_number(concat(20,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> > 50 then to_number(concat(19,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) and (MONTH(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) + 1
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp))
  else TO_NUMBER(cast(ams_gifts_allocation_fullfillment.<credit fiscal year> as varchar))
end as credit_fiscal_year
					  
from <[AMS].[gifts_allocation].{fulfillment}> as ams_gifts_allocation_fulfillment
where ams_gifts_allocation_fulfillment.<third soft credit id> is not null
and ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<third soft credit amount>,'[^0-9.]', '') as float), 0) >= 0

union

select
cast(ams_gifts_allocation_fulfillment.<gift id> as varchar) as gift_id,
cast(ams_gifts_allocation_fulfillment.<fourth soft credit id> as varchar) as soft_credit_id,
cast(ams_gifts_allocation_fulfillment.<gift allocation id> as varchar) as gift_allocation_id,
ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<fourth soft credit amount>,'[^0-9.]', '') as float), 0) as soft_credit_amount,   
cast(ams_gifts_allocation_fulfillment.<intake date> as timestamp) as intake_dt,
cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp) as gift_dt,
					 
case 
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> < 50 then to_number(concat(20,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> > 50 then to_number(concat(19,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) and (MONTH(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) + 1
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp))
  else TO_NUMBER(cast(ams_gifts_allocation_fullfillment.<credit fiscal year> as varchar))
end as credit_fiscal_year
					  
from <[AMS].[gifts_allocation].{fulfillment}> as ams_gifts_allocation_fulfillment
where ams_gifts_allocation_fulfillment.<fourth soft credit id> is not null
and ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<fourth soft credit amount>,'[^0-9.]', '') as float), 0)  >= 0
  
union

select
cast(ams_gifts_allocation_fulfillment.<gift id> as varchar) as gift_id,
cast(ams_gifts_allocation_fulfillment.<fifth soft credit id> as varchar) as soft_credit_id,
cast(ams_gifts_allocation_fulfillment.<gift allocation id> as varchar) as gift_allocation_id,
ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<fifth soft credit amount>,'[^0-9.]', '') as float), 0) as soft_credit_amount,  
cast(ams_gifts_allocation_fulfillment.<intake date> as timestamp) as intake_dt,
cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp) as gift_dt,
					 
case 
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> < 50 then to_number(concat(20,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when ams_gifts_allocation_fullfillment.<credit fiscal year> is not null and len(ams_gifts_allocation_fullfillment.<credit fiscal year>) < 4 and ams_gifts_allocation_fullfillment.<credit fiscal year> > 50 then to_number(concat(19,ams_gifts_allocation_fullfillment.<credit fiscal year>))
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) and (MONTH(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp)) + 1
when (ams_gifts_allocation_fullfillment.<credit fiscal year> is null or len(ams_gifts_allocation_fullfillment.<credit fiscal year>) > 4) 
	then YEAR(cast(ams_gifts_allocation_fulfillment.<gift date> as timestamp))
  else TO_NUMBER(cast(ams_gifts_allocation_fullfillment.<credit fiscal year> as varchar))
end as credit_fiscal_year					 
		 
from <[AMS].[gifts_allocation].{fulfillment}> as ams_gifts_allocation_fulfillment
where ams_gifts_allocation_fulfillment.<fifth soft credit id> is not null
	and ifnull(cast(regexp_replace(ams_gifts_allocation_fulfillment.<fifth soft credit amount>,'[^0-9.]', '') as float), 0) >= 0
)

select
ga.gift_id as gift_id,
ga.soft_credit_id as soft_credit_id,
ga.gift_allocation_id as gift_allocation_id,
row_number() over (partition by ga.gift_id order by ga.soft_credit_id desc, intake_dt desc) as soft_credit_sequence,
ga.soft_credit_amount as soft_credit_amount,
ga.intake_dt as intake_dt,
ga.gift_dt as gift_dt,

case 
when ga.credit_fiscal_year is not null and len(ga.credit_fiscal_year) < 4 and ga.credit_fiscal_year < 50 then to_number(concat(20,ga.credit_fiscal_year))
when ga.credit_fiscal_year is not null and len(ga.credit_fiscal_year) < 4 and ga.credit_fiscal_year > 50 then to_number(concat(19,ga.credit_fiscal_year))
when (ga.credit_fiscal_year is null or len(ga.credit_fiscal_year) > 4) and (MONTH(cast(ga.gift_date as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(ga.gift_date as timestamp)) + 1
when (ga.credit_fiscal_year is null or len(ga.credit_fiscal_year) > 4) 
	then YEAR(cast(GS.gift_date as timestamp))
  else TO_NUMBER(cast(ga.credit_fiscal_year as varchar))
end as credit_fiscal_year,

case
when ga.current_fiscal_year is not null and len(ga.current_fiscal_year) < 4 and ga.current_fiscal_year < 50 then to_number(concat(20,ga.current_fiscal_year))
when ga.current_fiscal_year is not null and len(ga.current_fiscal_year) < 4 and ga.current_fiscal_year > 50 then to_number(concat(19,ga.current_fiscal_year))
when (ga.current_fiscal_year is null or len(ga.current_fiscal_year) > 4) and (MONTH(cast(getdate() as timestamp)) between <fy_month_1> and <fy_month_2>) 
	then YEAR(cast(getdate() as timestamp)) + 1
when (ga.current_fiscal_year is null or len(ga.credit_fiscal_year) > 4) 
	then YEAR(cast(getdate() as timestamp))
else TO_NUMBER(cast(ga.current_fiscal_year as varchar))
end  as  current_fiscal_year
						  
from gifts_allocation as ga
join <fy_credited_gifts_allocation> as gb
on coalesce(ga.gift_id,'') = coalesce(gb.gift_id,'')
and coalesce(ga.soft_credit_id,'') = coalesce(gb.soft_credit_id,'')

where 
(cast(regexp_replace(ga.<gift amount>,'[^0-9.]', '') as float) > 0
	OR (
ifnull(cast(regexp_replace(ga.<gift amount>,'[^0-9.]', '') as float), 0) = 0
))
AND
 cast(ga.<gift id> as varchar) is not null
AND
cast(ga.<soft credit id> as varchar) is not null
and 
cast(ga.<soft credit amount> as varchar) is not null
						  
--where ga.gift_id is not null
--and ga.soft_credit_id is not null
--and ga.soft_credit_amount is not null
