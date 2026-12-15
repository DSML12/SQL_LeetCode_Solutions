# filter top performing students
With cte As (
    Select user_id
    From course_completions
    Group by user_id
    Having count(course_id) >= 5
        And Avg(course_rating) >= 4
)

# find course pairs and get transition count for top performing students 
Select  first_course,
        course_name as 'second_course',
        count(*) as 'transition_count'
From 
    (Select  *,
            Lag(course_name, 1) Over(Partition By user_id Order By completion_date ASC) as 'first_course'
    From course_completions
    Where user_id in (Select user_id From cte)) sub
Where first_course is not null
Group by first_course, course_name
Order By transition_count DESC, first_course ASC, second_course ASC
