# dashboard
# SQL-Based Student Performance Dashboard
- What I Built

This project is a SQL-based Student Performance Dashboard designed to analyze and visualize student academic and attendance performance using MySQL, Power BI, and Google Data Studio.

The system collects data about students, their marks, and attendance, and generates key insights like:

Average marks per student

Attendance percentage

Performance category (Excellent, Good, Average, Needs Improvement)

The goal is to provide an interactive dashboard for monitoring student performance and attendance trends in an academic institution.

-  Why I Built This

Educational institutions often store data in databases but lack data-driven insights to support decisions.

This project helps:

Identify top-performing and underperforming students

Correlate attendance with academic performance

Improve transparency for teachers and administrators

By using SQL queries and data visualization tools, we can easily create performance reports that are insightful and easy to interpret.

-  How I Built It
 Tools & Technologies

Database: MySQL

Visualization Tools: Power BI / Google Data Studio (via SQL connector)

Language: SQL

- Steps Involved
1. Database Design

Created three main tables:

students – stores student details

marks – stores marks in various subjects

attendance – stores attendance records

2. Data Insertion

Added sample data to simulate real-world student performance.

3. Query Development

Used SQL queries to:

Calculate average marks using AVG()

Compute attendance percentage

Categorize students based on performance using the CASE statement

4. Dashboard Creation

Created a SQL view (student_dashboard_view) that combines all metrics, and connected this view to Power BI / Google Data Studio for visualization.
<img width="889" height="497" alt="dashbord screenshot" src="https://github.com/user-attachments/assets/1a3718cd-69b3-409b-8dc2-37804d550789" />
