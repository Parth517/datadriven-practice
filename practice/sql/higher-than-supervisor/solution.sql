select *,(emp.salary-emp_2.salary) as pay_gap from employees emp
join employees emp_2 on emp.manager_id=emp_2.employee_id
where emp.salary>emp_2.salary
order by pay_gap  desc
