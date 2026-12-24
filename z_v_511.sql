# group by player_id and find the min event date
Select  player_id,
        Min(event_date) As 'first_login'
From Activity
Group By player_id;
