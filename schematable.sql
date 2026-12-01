CREATE TABLE "Employee" (
    "emp_no" int   NOT NULL,
    "emp_title_id" varchar(30)   NOT NULL,
    "birth_date" date   NOT NULL,
    "first_name" varchar(30)   NOT NULL,
    "last_name" varchar(30)   NOT NULL,
    "sex" char(1)   NOT NULL,
    "hire_date" date   NOT NULL,
    CONSTRAINT "pk_Employee" PRIMARY KEY (
        "emp_no"
     )
);

CREATE TABLE "Salaries" (
    "emp_no" int   NOT NULL,
    "salary" int   NOT NULL
);

CREATE TABLE "dept_manager" (
    "dept_no" varchar(10)   NOT NULL,
    "emp_no" int   NOT NULL
);

CREATE TABLE "dept_employee" (
    "emp_no" int   NOT NULL,
    "dept_no" varchar(10)   NOT NULL
);

CREATE TABLE "department" (
    "dept_no" varchar(10)   NOT NULL,
    "dept_name" varchar(30)   NOT NULL,
    CONSTRAINT "pk_department" PRIMARY KEY (
        "dept_no"
     )
);

CREATE TABLE "titles" (
    "title_no" varchar(10)   NOT NULL,
    "title" varchar(30)   NOT NULL,
    CONSTRAINT "pk_titles" PRIMARY KEY (
        "title_no"
     )
);

ALTER TABLE "Employee" ADD FOREIGN KEY ("emp_title_id") REFERENCES "titles" ("title_no");
ALTER TABLE "Salaries" ADD FOREIGN KEY ("emp_no") REFERENCES "Employee" ("emp_no");
ALTER TABLE "dept_employee" ADD FOREIGN KEY ("emp_no") REFERENCES "Employee" ("emp_no");
ALTER TABLE "dept_employee" ADD FOREIGN KEY ("dept_no") REFERENCES "department" ("dept_no");
ALTER TABLE "dept_manager" ADD FOREIGN KEY ("emp_no") REFERENCES "Employee" ("emp_no");
ALTER TABLE "dept_manager" ADD FOREIGN KEY ("dept_no") REFERENCES "department" ("dept_no");
