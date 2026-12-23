With cte As(
    Select  customer_id,
            Count(*) As 'total_orders',
            Avg(
                    Case    When Hour(order_timestamp) Between 11 And 13 Then 1
                            When Hour(order_timestamp) Between 18 And 20 Then 1
                            Else 0 End
            ) as 'peak_hour_percentage',
            Avg(order_rating) As 'average_rating',
            Avg(
                Case When order_rating is not Null Then 1 Else 0 End
            ) As 'rated_orders_pct'
    From restaurant_orders
    Group by customer_id
    Having count(*) >= 3
)

Select  customer_id,
        total_orders,
        Round(peak_hour_percentage * 100, 0) As 'peak_hour_percentage',
        Round(average_rating, 2) As 'average_rating'
From cte
Where rated_orders_pct >= 0.5
    And average_rating >= 4.0
    And peak_hour_percentage >= 0.6
Order by average_rating DESC, customer_id DESC;
