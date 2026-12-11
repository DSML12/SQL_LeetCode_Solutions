With cte As(
    Select  book_id,
            max(session_rating) - min(session_rating) As rating_spread,
            Avg(
                Case When session_rating >= 4 Then 1
                     When session_rating <= 2 Then 1 
                     Else 0 End
            ) as polarization_score
    From reading_sessions
    Group by book_id
    Having count(*) >= 5 
        And min(session_rating) <= 2
        And max(session_rating) >= 4
)

Select  c.book_id,
        title,
        author,
        genre,
        pages,
        rating_spread,
        Round(polarization_score, 2) As 'polarization_score'
From cte c
Join books b
on c.book_id = b.book_id
Where polarization_score >= 0.6
Order by polarization_score DESC, title DESC
