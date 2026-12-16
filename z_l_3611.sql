# get weekly meeting hours per employee then compute meeting heavy weeks
With emp_weekly As(
    Select  employee_id,
            Weekofyear(meeting_date),
            Year(meeting_date),
            sum(duration_hours) as meeting_hours
    From meetings
    Group by employee_id, Year(meeting_date), Weekofyear(meeting_date)
),
emp As(
    Select  employee_id,
            Sum(Case When meeting_hours > 20 Then 1 Else 0 End) as meeting_heavy_weeks 
    From emp_weekly
    Group by employee_id
)

Select  e.employee_id,
        employee_name,  
        department,   
        meeting_heavy_weeks
From emp e
Join employees em
on e.employee_id = em.employee_id
Where meeting_heavy_weeks >= 2
Order by meeting_heavy_weeks DESC, employee_name ASC

