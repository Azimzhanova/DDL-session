--todo 1) Author
--1. Создайте таблицу Author (id, name, date_of_birth, nationality);
CREATE TABLE Authors(
                        id SERIAL,
                        name VARCHAR,
                        date_of_birth DATE,
                        nationality VARCHAR
);

--Добавьте новый столбец email в таблицу Author и удалите столбец nationality .
ALTER TABLE Authors ADD COLUMN email VARCHAR;
ALTER TABLE Authors DROP COLUMN nationality;

--Добавьте ограничение к столбцу email уникальный, а к name not null.
ALTER TABLE Authors ADD CONSTRAINT unique_email UNIQUE (email);
ALTER TABLE Authors ALTER COLUMN name SET NOT NULL;


--Измените data type столбца name (varchar to text или наоборот).
ALTER TABLE Authors
ALTER COLUMN name TYPE TEXT;

--Переименуйте название таблицы Author.
    ALTER TABLE Authors
        RENAME to Writers;



--Создайте таблицу Book (id, name, published_year, author);
--Добавьте ограничение к name not null and unique;
    CREATE TABLE Books(
        id serial primary key ,
        name varchar(100) not null unique ,
        published_year varchar,
        author varchar
    );

--Добавьте 2 записей авторов и 6 записей книг.
    INSERT INTO Books(name, published_year, author)
    VALUES
    ('HjHBYH', '2020', 'Jgyhj'),
     ('Kuhvxsuh', '2021', 'Lesk'),
     ('Jgdehhy', '2022', 'Beks'),
     ('Veidh', '2019', 'Nurs'),
     ('Cedgyv', '2021', 'Aike'),
     ('Rgdhu', '2023', 'AKoa');

-- todo 2) Companies
--2. Вам нужно создать базу данных для отслеживания данных о компаниях и их
-- сотрудниках. Каждая компания имеет несколько сотрудников.
-- Требования:
--1. Создайте таблицы для компаний и сотрудников.
--2. У каждой компании должны быть следующие поля: название компании, отрасль.
--3. У каждого сотрудника должны быть следующие поля: имя, фамилия,
--должность, зарплата, компания, в которой работает.
--4. Установите связь между таблицами с использованием внешних ключей.
CREATE TABLE Companies(
                          company_id SERIAL PRIMARY KEY ,
                          company_name VARCHAR not null ,
                          industry VARCHAR not null
);

CREATE TABLE Employees(
                          employee_id SERIAL PRIMARY KEY,
                          first_name VARCHAR(100) NOT NULL,
                          last_name VARCHAR(100) NOT NULL,
                          position VARCHAR NOT NULL,
                          salary NUMERIC(10,2),
                          company_id INT REFERENCES Companies(company_id)
);

--5. Добавьте новый столбец "Дата основания" в таблицу компаний, чтобы
--отслеживать дату, когда каждая компания была основана.
    ALTER TABLE Companies
     ADD COLUMN founded_date DATE;

--6. Переименуйте столбец "Отрасль" в таблице компаний в "Сфера деятельности".
    ALTER TABLE Companies
    RENAME COLUMN industry to business_area;

--7. Добавьте новый столбец "Дата рождения" в таблицу сотрудников для
--отслеживания дня рождения каждого сотрудника.
    ALTER TABLE Employees
    ADD COLUMN birth_date DATE;

--8. Переименуйте столбец "Должность" в таблице сотрудников в "Позиция".
ALTER TABLE Employees
RENAME COLUMN position to job_title;
