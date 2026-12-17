# group by student_id and subject_name, get retake count
 With cte As(
    Select  student_id,
            subject_name,
            count(*) as cnt
    From Examinations e
    Group by student_id, subject_name)

# cross join to get each subject for all students then join with cte
Select  st.student_id,
        st.student_name,
        sb.subject_name,
        Ifnull(cnt, 0) As 'attended_exams'
From Students st
Cross Join Subjects sb
Left Join cte c
On st.student_id = c.student_id 
    AND sb.subject_name = c.subject_name
Order by 1, 3
