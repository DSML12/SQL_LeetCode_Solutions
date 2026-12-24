# filter to active subscribers
With cte As (
    Select *
    From (
        Select  *,
                First_Value(event_type) Over(Partition by user_id Order by event_date DESC) As 'last_event',
                First_Value(monthly_amount) Over(Partition by user_id Order by event_date DESC) As 'current_monthly_amount',
                First_Value(plan_name) Over(Partition by user_id Order by event_date DESC) As 'current_plan'
        From subscription_events) sub
    Where last_event <> 'cancel'
),

# get aggregates for active subscribers
cte_2 As (
    Select  user_id,
            Max(current_plan) As 'current_plan',
            Max(current_monthly_amount) As 'current_monthly_amount',
            Max(monthly_amount) As 'max_historical_amount',
            Datediff(Max(event_date), Min(event_date)) As 'days_as_subscriber',
            Sum(
                Case When event_type = 'downgrade' Then 1 Else 0 End
            ) As 'downgrade_cnt'
    From cte
    Group by user_id)

# filter users with at least one downgrade, subscribed for at least 60 days and whose current plan revenue is less than 50% of their historical maximum plan revenue
Select  user_id,
        current_plan,
        current_monthly_amount,
        max_historical_amount,
        days_as_subscriber 
From cte_2
Where current_monthly_amount < 0.5 * max_historical_amount
    And days_as_subscriber >= 60
    And downgrade_cnt >= 1
Order by days_as_subscriber DESC, user_id ASC
