# Looking up employees, departments, and pay in PostgreSQL

A salary record has an employee number. To tell which department that person worked in, I had to follow that number through the department assignments. The [eight SQL queries](EmployeeSQL/QUERIES.sql) show how the six tables fit together.

The queries cover hires in 1986, department managers, Sales and Development staff, and the most common last names. The [salary notebook](Bonus.ipynb) takes a second look at pay in pandas. A [saved salary histogram](Histo_Employee_Salary_Range.png) is available to view without a database.

## Reproduce the queries

Create a fresh PostgreSQL database and run the [schema](schematable.sql). Supply the matching employee dataset separately. Load titles and departments first, then employees, followed by salaries, department assignments, and managers. Run the query file against the populated database.

The repository contains the table definitions, query text, notebook, and chart. The original employee CSVs are a separate input.
