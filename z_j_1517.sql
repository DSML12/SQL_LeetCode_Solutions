# first filter emails with 'leetcode.com' domain name, alphabetic first letter and 
# containing only letters, digits, _, . and -
With cte As (
    Select  user_id, 
        name,
        mail, 
        substring_index(mail, '@', -1) as 'domain_name'
    From Users
    Where Binary substring_index(mail, '@', -1) = 'leetcode.com'
        AND Left(mail, 1) REGEXP '^[A-Za-z]+$'
        AND mail REGEXP '^[A-Za-z0-9._@-]+$'
)

# ensure '@' is used only once
Select  user_id,
        name,
        mail
From cte
Where (Length(mail) - Length(Replace(mail, '@', ''))) = 1 
