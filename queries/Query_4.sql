WITH base AS (
	SELECT 
		CASE
			WHEN "YearsAtCompany" BETWEEN 0 AND 1 THEN '0-1'
			WHEN "YearsAtCompany" BETWEEN 2 AND 3 THEN '2-3'
			WHEN "YearsAtCompany" BETWEEN 4 AND 5 THEN '4-5'
			WHEN "YearsAtCompany" BETWEEN 6 AND 10 THEN '6-10'
			WHEN "YearsAtCompany" BETWEEN 11 AND 20 THEN '11-20'
			ELSE '21+'
		END AS years_category,
		"Attrition"
	FROM public."HRData"
)
SELECT 
	years_category, 
	-- Total employees
	COUNT(*) AS employees, 
	-- Turnover rate
	SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_yes, 
	-- Turnover rate per years category
	ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attrition_rate_pct
FROM base 
GROUP BY years_category
ORDER BY CASE years_category
	WHEN '0-1' THEN 1
	WHEN '2-3' THEN 2
	WHEN '4-5' THEN 3
	WHEN '6-10' THEN 4
	WHEN '11-20' THEN 5
	ELSE 6
	END;