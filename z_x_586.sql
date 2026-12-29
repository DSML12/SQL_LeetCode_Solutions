Select customer_number
From
  (Select customer_number,
          Rank() Over(Order By Count(*) Desc) As 'rnk'
  From Orders
  Group By customer_number) sub
Where rnk = 1
