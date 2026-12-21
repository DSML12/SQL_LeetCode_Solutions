# capitalize the first letter and make the rest small 
Select  user_id,
        Concat(
            Upper(Left(name, 1 )),
            Lower(Right(name, Length(name)-1))
        ) as name
From Users
Order by user_id
