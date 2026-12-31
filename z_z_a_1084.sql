# find product to exclude
With to_exclude As (
    Select Distinct(product_id) as 'dst_prod_id'
    From Sales
    Where Year(sale_date) <> 2019 
        Or Month(sale_date) >  3
)

# exlude products in the cte and those that were not sold
Select  product_id,
        product_name 
From Product 
Where product_id Not in (Select dst_prod_id From to_exclude)
    And product_id in (Select Distinct(product_id) From sales)
