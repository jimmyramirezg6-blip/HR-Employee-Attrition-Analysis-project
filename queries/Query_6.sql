SELECT
	"Department",
	"OverTime",
	-- Stuff count
	COUNT(*) AS attrition_yes, 
	-- Average Tenure
	ROUND(AVG("YearsAtCompany"),2) as avg_seniority_overtime,
	--Turnover rate per average tenure 
	ROUND(SUM(SUM("YearsAtCompany")) OVER(PARTITION BY "Department")/ SUM(COUNT(*)) OVER(PARTITION BY "Department"), 2) AS avg_seniority_depart
FROM public."HRData"
WHERE "Attrition" = 'Yes'
GROUP BY "Department", "OverTime"
ORDER BY "Department", avg_seniority_overtime DESC; 
