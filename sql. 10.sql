-- classify employees based on their monthly salaries:
with salary_ret as (
	select
		employee_id,
		job_title,
		base_salary_annual,
	case
		when base_salary_annual >= 70000 then "high salary"
		when base_salary_annual >= 30000 then "medium salary"
		else "low salary"
	end salary_label
	from employees
)
select 
	count(case when salary_label = "high salary" then 1 end) as high_salary,
	count(case when salary_label = "medium salary" then 1 end ) as medium_salary,
	count(case when salary_label = "low salary" then 1 end ) as low_salary,
	count(*) total_employee
from salary_ret;
