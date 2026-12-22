Select * from Bike_Data

-- top 5 state of customer by brand sale

select top 5 state , format(sum(price_inr),'C0','en-IN') as total_price
from bike_data
group by state
order by total_price

-- what is active or expired of per brand 

select brand, format(count(case when Insurance_Status='Active' then 1 end) * 100.0/COUNT(*),'N2')+'%' AS Active_percent
from Bike_Data
group by Brand
order by Active_percent desc

-- Tier wise Engine capacity

select city_tier, AVG(engine_capacity_cc) as engine from Bike_Data
group by City_Tier
order by engine

-- year wise resale price 

select registration_year, FORMAT(AVG(Resale_price_inr),'C0','en-IN') as Resale, format(avg(avg_daily_distance_km),'N2')+'km' as daily_km
from Bike_Data
group by Registration_Year
order by Registration_Year

-- State wise model fuel_tyep and owner type

select state, fuel_type, owner_type,model, COUNT(*) as _cnt_model from Bike_Data
group by State,Model,Fuel_Type, Owner_Type
order by State, _cnt_model

--Method 2

select * from(select State,owner_type from Bike_Data) as Soruce_data
pivot(count(owner_type) for owner_type in([First],[Second],[Third])) as pivot_table
order by State


