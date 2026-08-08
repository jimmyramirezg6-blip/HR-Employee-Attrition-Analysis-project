SELECT 
	"Department", 
	"JobRole", 
	COUNT(*) AS total_employees, 
	SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_jobrole_yes,

	-- Turnover rate per job role
	ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attrition_rol_rate_pct,

	--% of the department's losses that this role represents.
	ROUND(
		100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)/NULLIF(SUM(SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)) OVER(PARTITION BY "Department"),0),2
	) AS pct_per_rol,
	
	-- Turnover rate per department
	ROUND(100.0 * SUM(SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)) OVER(PARTITION BY "Department")/ SUM(COUNT(*)) OVER(PARTITION BY "Department"),2) AS attrition_depart_rate_pct

FROM public."HRData"
GROUP BY "Department", "JobRole"
ORDER BY "Department", attrition_jobrole_yes