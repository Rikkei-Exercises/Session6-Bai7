create schema bai_7;

create table bai_7.dapartment (
    id serial primary key ,
    name varchar(50)
);

create table bai_7.Employee (
    id serial primary key ,
    full_name varchar(100),
    department_id int,
    salary numeric(10,2)
);

INSERT INTO bai_7.dapartment (name)
VALUES
    ('IT'),
    ('HR'),
    ('Marketing'),
    ('Finance'),
    ('Sales');

INSERT INTO bai_7.Employee (full_name, department_id, salary)
VALUES
    ('Nguyen Van An', 1, 15000000),
    ('Tran Thi Binh', 1, 12000000),
    ('Le Hoang Nam', 2, 8000000),
    ('Pham Minh Anh', 3, 9000000),
    ('Do Thi Lan', 4, 18000000);

-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ --
SELECT
    e.id,
    e.full_name,
    e.salary,
    d.name AS department_name
FROM bai_7.Employee e
    INNER JOIN bai_7.dapartment d
        ON e.department_id = d.id;

-- Tính lương trung bình của từng phòng ban --
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM bai_7.dapartment d
         INNER JOIN bai_7.Employee e
                    ON d.id = e.department_id
GROUP BY d.name;

-- Hiển thị các phòng ban có lương trung bình > 10 triệu --
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM bai_7.dapartment d
         INNER JOIN bai_7.Employee e
                    ON d.id = e.department_id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;

-- Liệt kê phòng ban không có nhân viên nào --
SELECT
    d.id,
    d.name AS department_name
FROM bai_7.dapartment d
         LEFT JOIN bai_7.Employee e
                   ON d.id = e.department_id
WHERE e.id IS NULL;
