# left join with Vists table, filter to visits with no transaction
Select  customer_id,
        count(*) as 'count_no_trans'
From Visits v
Left Join Transactions t
on v.visit_id = t.visit_id
where transaction_id is null
Group by customer_id
