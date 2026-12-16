--------------------------------------------------------------------------
-- 1164. Product Price at a Given Date
-- https://leetcode.com/problems/product-price-at-a-given-date/description
--------------------------------------------------------------------------

# get the last price change before '2019-08-16' and unique products from Products table
With cte As (
    Select  product_id,
                     new_price As 'price'
    From (
            Select  *,
                    Row_Number() Over(Partition by product_id Order by change_date Desc) As rnk
            From Products
            Where change_date <= '2019-08-16') sub
    where rnk = 1),

prods As (
    Select product_id 
    From Products
    Group by product_id
)

# right join and set default price of 10
Select  p.product_id,
        Ifnull(c.price, 10) As 'price'
From cte c
Right Join prods p
on c.product_id = p.product_id

