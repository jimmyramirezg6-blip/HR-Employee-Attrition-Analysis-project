SELECT 
	-- Job Satisfaction category 
	CASE "JobSatisfaction" 
		WHEN 1 THEN '1 - Muy baja'
		WHEN 2 THEN '2 - Baja'
		WHEN 3 THEN '3 - Alta'
		WHEN 4 THEN '4 - Muy alta'
	END as job_satisfaction,
	-- Work Life Balance category 
	CASE "WorkLifeBalance"
		WHEN 1 THEN '1 - Muy baja'
		WHEN 2 THEN '2 - Baja'
		WHEN 3 THEN '3 - Alta'
		WHEN 4 THEN '4 - Muy alta'
	END as work_life_balance,
	"OverTime" AS over_time, 
	--Total employees
	COUNT(*) AS employees,
	SUM(CASE WHEN "Attrition"= 'Yes' THEN 1 ELSE 0 END) AS attrition_yes,
	-- Turnover rate per satisfaction - Balance
	ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),1) AS attrition_rate_pct
FROM public."HRData"
GROUP BY job_satisfaction, work_life_balance, over_time
ORDER BY job_satisfaction, work_life_balance, over_time DESC;
	