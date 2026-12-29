---------------------------------------------------------------------------------------
-- 3601. Find Drivers with Improved Fuel Efficiency
-- https://leetcode.com/problems/find-drivers-with-improved-fuel-efficiency/description
--------------------------------------------------------------------------------------- 

With cte As(
    Select  driver_id,
            Avg(
                Case When Month(trip_date) Between 1 And 6 Then distance_km / fuel_consumed Else Null End 
            ) As 'first_half_avg',
            Avg(
                Case When Month(trip_date) Between 7 And 12 Then distance_km / fuel_consumed Else Null End 
            ) As 'second_half_avg'
    From trips
    Group By driver_id)

Select  c.driver_id,
        driver_name,
        Round(first_half_avg, 2) As 'first_half_avg',
        Round(second_half_avg, 2) As 'second_half_avg',
        Round(second_half_avg - first_half_avg, 2) As 'efficiency_improvement'
From cte c
Join drivers d
on c.driver_id = d.driver_id
Where first_half_avg > 0 And second_half_avg > 0
    And second_half_avg > first_half_avg
Order By efficiency_improvement DESC, driver_name ASC
