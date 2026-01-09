-- 1) Retrieve all successful bookings
select * from ola_rides
where Booking_Status = "success";

-- 2) Find the avg ride distance for each vehicle type
select distinct vehicle_type, avg(Ride_Distance) as Avg_Ride_Distance
from ola_rides
where booking_status = "success"
group by vehicle_type;

-- 3) Get the total number of cancelled rides by customers
select count(*) as cancelled_rides_by_customer
from ola_rides
where Canceled_Rides_by_Customer is not null;

-- 4) List the top 5 customers who booked the highest number of rides
select customer_id, count(booking_id) as Total_Rides
from ola_rides
group by customer_id
order by total_rides desc limit 5;

-- 5) Get the number of rides cancelled by drivers due to personal and car-related issues
select count(*) as cancelled_rides_by_driver
from ola_rides
where Canceled_Rides_by_Driver is not null
and (
Canceled_Rides_by_Driver like "%personal & car related issue%"
);

-- 6) Find the maximum and minimum driver ratings for Prime Sedan bookings
select max(driver_ratings) as max_driver_ratings,
min(driver_ratings) as min_driver_ratings
from ola_rides
where Vehicle_Type = "Prime Sedan"
and driver_ratings is not null;

-- 7) Retrieve all rides where payment was made using UPI
select * from ola_rides;
select count(*) as UPI_Payment
from ola_rides
where Payment_Method = "upi";

-- 8) Find the average customer rating per vehicle type
select vehicle_type, avg(customer_rating) as Avg_Customer_Rating
from ola_rides
where Booking_Status = "success" and Customer_Rating is not null
group by vehicle_type
order by avg_customer_rating desc;

-- 9) Calculate the total booking value of rides completed successfully
select sum(booking_value) as Total_Booking_Value
from ola_rides
where Booking_Status = "success";

-- 10) List all incomplete rides along with the reason
select booking_id, incomplete_rides, incomplete_rides_reason
from ola_rides
where Incomplete_Rides = "Yes";

select * from ola_rides;