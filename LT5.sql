CREATE TABLE employees
(
    emp_id   SERIAL PRIMARY KEY,
    name     VARCHAR(50),
    position VARCHAR(50)
);

CREATE TABLE employee_log
(
    log_id      SERIAL PRIMARY KEY,
    emp_name    VARCHAR(50),
    action_time TIMESTAMP
);

INSERT INTO employees (name, position)
VALUES ('Nguyen Thi A', 'Manager'),
       ('Tran Van B', 'Developer'),
       ('Le Thi C', 'Designer'),
       ('Pham Minh D', 'Sales Executive'),
       ('Hoang Van E', 'HR Specialist');

create or replace function fn_log_emp()
    returns trigger
    language plpgsql
as
$$
begin
    insert into employee_log(emp_name, action_time)
    values (old.name, now());
    return new;
end;
$$;

create trigger tg_log_emp after update on employees
    for each row
    execute function fn_log_emp();

update employees set name = 'NGUYEN VAN ABCEFG' where emp_id = 1;

select * from employee_log;