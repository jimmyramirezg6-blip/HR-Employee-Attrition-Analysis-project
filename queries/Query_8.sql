
WITH base AS (
	SELECT 
		*,
		CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END AS attrition
	FROM public."HRData"
)

SELECT 
	ROUND(corr(attrition, CASE WHEN "OverTime" = 'Yes' THEN 1 ELSE 0 END)::numeric,4) AS  corr_overtime,
	ROUND(corr(attrition, CASE WHEN "MaritalStatus" = 'Single' THEN 1 ELSE 0 END)::numeric,4) AS  corr_single,
	ROUND(corr(attrition,"TotalWorkingYears")::numeric,4) AS  corr_total_working_years,
	ROUND(corr(attrition,"JobLevel")::numeric,4) AS  corr_job_level,
	ROUND(corr(attrition,"YearsInCurrentRole")::numeric,4) AS  corr_years_incurrent_role
FROM base 