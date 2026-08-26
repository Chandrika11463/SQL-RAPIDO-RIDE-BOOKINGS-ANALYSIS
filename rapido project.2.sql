create database booking;
use booking;

select * from rapido;
-- 1. Retrieve all successful bookings;

select *
from rapido
where booking_status = 'completed';

create view successfu_bookings as
select *
from rapido
where booking_status = 'completed';

select * from successfu_bookings ;
 
-- 2. Average ride distance for each vehicle type

create view avg_ride_distance_for_each_vehicle_type as
SELECT Vehicle_Type,
       AVG(Ride_Distance) AS Avg_Distance
FROM rapido
GROUP BY Vehicle_Type;

select * from avg_ride_distance_for_each_vehicle_type ;

-- 3. Total number of canceled rides by customer
create view canceled_rides_by_customer as
SELECT COUNT(*) AS Total_Cancelled_By_Customer
FROM rapido
WHERE Booking_Status = 'Cancelled by Customer';

select * from canceled_rides_by_customer ;

-- 4. Top 5 customers who booked the highest number of rides

create view Top_5_customers_who_booked_the_highest_number_of_rides AS
SELECT Customer_ID,
       COUNT(Booking_ID) AS Total_Rides
FROM rapido
GROUP BY Customer_ID
ORDER BY Total_Rides DESC
LIMIT 5;

SELECT * FROM Top_5_customers_who_booked_the_highest_number_of_rides ;

-- 5. Total number of canceled rides by drivers due to personal & car-related issues

create view canceled_rides_by_drivers_due_to_personal_and_car_related_issues as
SELECT COUNT(Canceled_Rides_by_Driver) as Canceled_Rides_by_Driver
FROM rapido
WHERE Canceled_Rides_by_Driver = 'yes'
  AND  Incompleted_Rides_Reasons = 'Driver Issue & Vehicle Breakdown';
  
  select * from canceled_rides_by_drivers_due_to_personal_and_car_related_issues ;

-- 6. Min & Max driver rating for Auto bookings

create view  Min_and_Max_driver_rating_for_Auto_bookings as
SELECT MIN(Driver_Ratings) AS Min_Driver_Ratings,
       MAX(Driver_Ratings) AS Max_Driver_Ratings
FROM rapido
WHERE Vehicle_Type = 'Auto';

select * from Min_and_Max_driver_rating_for_Auto_bookings ;

-- 7. All rides where payment was made using UPI
create view  All_rides_where_payment_was_made_using_UPI as
SELECT *
FROM rapido
WHERE Payment_Method = 'UPI';

select * from All_rides_where_payment_was_made_using_UPI ;

-- 8. Average customer rating per vehicle type

create view Average_customer_rating_per_vehicle_type as
SELECT Vehicle_Type,
       AVG(Customer_Ratings) AS Avg_Customer_Ratings
FROM rapido
GROUP BY Vehicle_Type;

select * from Average_customer_rating_per_vehicle_type ;

-- 9. Total booking value of successfully completed bookings
CREATE View Total_booking_value_of_successfully_completed_booking as
SELECT SUM(Booking_Value) AS Total_Successful_Booking_Value
FROM rapido
WHERE Booking_Status = 'Completed';

select * from Total_booking_value_of_successfully_completed_booking ;

-- 10. List all incomplete rides along with the reason
create view List_all_incomplete_rides_along_with_the_reason as
SELECT Booking_ID,
       Customer_ID,
       Incompleted_Rides_Reasons
FROM rapido
WHERE Booking_Status = 'Cancelled';

select * from List_all_incomplete_rides_along_with_the_reason ;