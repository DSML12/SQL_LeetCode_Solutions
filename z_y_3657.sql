With cte As(
    Select  customer_id,
            Sum(
                Case When transaction_type = 'purchase' Then 1 Else 0 End
            ) As purchase_txn_cnt,
            Min(transaction_date) As 'first_txn',
            Max(transaction_date) As 'last_txn',
            Avg(
                Case When transaction_type = 'refund' Then 1 Else 0 End
            ) As 'refund_rate'
    From customer_transactions
    Group by customer_id
)

Select  customer_id
From cte
Where refund_rate < 0.2 
    And Datediff(last_txn, first_txn) >= 30
    And purchase_txn_cnt >= 3 
Order  by customer_id ASC
