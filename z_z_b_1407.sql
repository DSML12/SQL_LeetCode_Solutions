With travel_dist As (
    Select  user_id,
            Sum(distance) As 'travelled_distance'
    From Rides
    Group by user_id
)

Select  name,
        IfNull(travelled_distance, 0) As 'travelled_distance'
From travel_dist t
Right Join Users u
On t.user_id = u.id
Order by 2 DESC, 1 ASC
