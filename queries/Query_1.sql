-- Employee retention and turnover rate 
SELECT 
	-- Total Employees 
	COUNT(*) AS employees,
	SUM(CASE WHEN "Attrition" = 'No' THEN 1 ELSE 0 END) AS employees_retained,
	SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,

	-- Employee retention rate
	ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'No' THEN 1 ELSE 0 END)/COUNT(*),2) AS employee_retention_rate,

	-- Employee turnover rate
	ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS employee_turnover_rate

FROM public."HRData";

