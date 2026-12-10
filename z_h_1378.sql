Select IFNull(eu.unique_id, Null) as 'unique_id',
       e.name
From Employees e
Left Join EmployeeUNI eu
on e.id = eu.id
