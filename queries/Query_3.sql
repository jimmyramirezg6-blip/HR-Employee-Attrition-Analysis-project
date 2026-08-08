
WITH salary_cutoffs AS (
	SELECT 
		percentile_cont(0.25) WITHIN GROUP (ORDER BY "MonthlyIncome") AS q1, 
		percentile_cont(0.50) WITHIN GROUP (ORDER BY "MonthlyIncome") AS q2, 
		percentile_cont(0.75) WITHIN GROUP (ORDER BY "MonthlyIncome") AS q3
	FROM public."HRData"
), base AS (
	SELECT
	a.*, 
	CASE 
		WHEN a."MonthlyIncome" <= q.q1 THEN 'Bajo'
		WHEN a."MonthlyIncome" <= q.q2 THEN 'Medio-Bajo'
		WHEN a."MonthlyIncome" <= q.q3 THEN 'Medio-Alto'
		ELSE 'Alto' 
	END AS salary_level
FROM public."HRData" a
CROSS JOIN salary_cutoffs q
)



-- Gobal relationship turnover - salary level 

SELECT 
	salary_level, 
	COUNT(*) AS employees, 
	SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_yes, 
	ROUND(
		100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)
		/ COUNT(*), 2
	) AS attrition_rate_pct, 
	ROUND(
		AVG("MonthlyIncome"),2
	) AS avg_income, 
	MIN("MonthlyIncome") AS min_income, 
	MAX("MonthlyIncome") AS max_income
FROM base
GROUP BY salary_level 
ORDER BY CASE salary_level 
		WHEN 'Bajo' THEN 1
		WHEN 'Medio-Bajo' THEN 2
		WHEN 'Medio-Alto' THEN 3
		WHEN 'Alto' THEN 4
	END; 


