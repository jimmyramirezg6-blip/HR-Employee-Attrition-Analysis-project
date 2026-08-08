
SELECT 
	"BusinessTravel", 
	"OverTime",
	COUNT(*) AS employees,
	-- stuff count
	SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_yes, 
	-- Turnover Rate: Travel vs. Non-Travel
	ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes'THEN 1 ELSE 0 END) / COUNT(*),2) AS attrition_rate_pct
FROM public."HRData"
GROUP BY "BusinessTravel", "OverTime"
ORDER BY "BusinessTravel"