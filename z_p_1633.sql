Select  contest_id,
        Round(count(distinct user_id) * 100 / (Select count(distinct user_id) From Users), 2) As 'percentage'  
From Register 
Group by contest_id
Order by 2 DESC, 1 ASC
