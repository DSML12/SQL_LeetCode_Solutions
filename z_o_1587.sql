Select  name,
        balance
From(
    Select  account, 
            sum(amount) as balance
    From Transactions
    Group by account) sub
Join Users u
on sub.account = u.account
where balance > 10000
