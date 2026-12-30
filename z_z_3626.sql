# Write your MySQL query statement below
With cte_1 As (
    Select store_id
    From inventory
    Group by store_id
    Having count(distinct product_name) >= 3
),

cte_2 As (
    Select  *,
            First_Value(product_name) Over(Partition by store_id Order by price DESC) As 'most_exp_product',
            First_Value(product_name) Over(Partition by store_id Order by price ASC) As 'cheapest_product',
            First_Value(quantity) Over(Partition by store_id Order by price DESC) As 'most_exp_product_qnt',
            First_Value(quantity) Over(Partition by store_id Order by price ASC) As 'cheapest_product_qnt'
    From inventory
    Where store_id in (Select store_id From cte_1)
),

cte_3 As (
    Select  store_id,
            Max(most_exp_product) As 'most_exp_product',
            Max(cheapest_product) As 'cheapest_product',
            Max(cheapest_product_qnt) / Max(most_exp_product_qnt) As 'imbalance_ratio'
    From cte_2
    Group By store_id
)

Select  c.store_id,
        store_name,
        location,
        most_exp_product,
        cheapest_product,
        Round(imbalance_ratio, 2) As 'imbalance_ratio'
From cte_3 c
Join stores s
On c.store_id = s.store_id
Where imbalance_ratio > 1
Order by 6 DESC, 2 ASC
