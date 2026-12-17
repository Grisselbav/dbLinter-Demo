-- Core G-3194: Always specify INNER or OUTER within JOIN TO ONE.

select e.first_name
       || ' '
       || e.last_name as employee_full_name,
       e.salary,
       d.department_name,
       j.job_title,
       mgr.first_name || ' ' || mgr.last_name as manager_full_name,
       mgr.salary                             as manager_salary
  from employees e
  join to one (
          departments d,
          jobs j,
          employees mgr on e.manager_id = mgr.employee_id
       )
 where e.salary > mgr.salary
    or mgr.employee_id is null;
