# compute first quarter percentage
With firstq As (
    Select  product_id,
            Avg (
                Case When Year(sale_date) = 2019 And
                        Month(sale_date) Between 1 and 3 Then 1 
                    Else 0 End
            ) As pct_1st_q
    From Sales
    Group by product_id
)

Select  f.product_id,
        product_name
From firstq f
Join Product p
on f.product_id = p.product_id
Where pct_1st_q = 1
