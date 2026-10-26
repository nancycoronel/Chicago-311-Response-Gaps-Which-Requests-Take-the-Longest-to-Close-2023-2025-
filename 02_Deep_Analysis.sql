1. looking at summary stats MIN, MAX, AVG, median closure_time and total requests. 
WITH stats AS (
SELECT	PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY closure_days) OVER() AS median,
        closure_days,
		    SR_NUMBER
FROM  dbo.Chicago311_full
)
SELECT  median,
        MIN(closure_days) AS min_closure,
        MAX(closure_days) AS max_closure,
        AVG(closure_days) AS avg_closure,
        COUNT(sr_number)/1000000.0 AS request_count_mill
FROM  stats
GROUP BY  median
--MIN 0, MAX 1361, 13 DAYS and 5.2Mil requests

2. which year sees the highest closure times?
WITH info AS (
SELECT  YEAR(created_date) AS year, 
        sr_number,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY closure_days) OVER (PARTITION BY YEAR(created_date), DATEPART(QUARTER, created_date)) AS median_closure_days,
        closure_days
FROM  dbo.Chicago311_full
)
SELECT  year,
        median_closure_days,
        AVG(closure_days) AS avg_closure_days,
        COUNT(DISTINCT sr_number)/1000 AS request_total_thousands
FROM  info
GROUP BY  year, median_closure_days
--Top performing year is 2025 with avg closure time of 10 days with the most request at 1822K
--Worst performing year is 2023 avg closure time at 17 days with the least requests of 1681K 
--Overall there is decrease (improvement) in closure times over years with increased requests completed

3. look at overall median, avg closure time and total of request quarterly across years.
WITH quarterly_yearly AS (
SELECT  DATEPART(QUARTER, created_date) AS quarter,
        YEAR(created_date) AS year, 
        sr_number,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY closure_days) OVER (PARTITION BY YEAR(created_date), DATEPART(QUARTER, created_date)) AS median_closure_days,
        closure_days
FROM  dbo.Chicago311_full
)
SELECT  year,
        quarter,
        median_closure_days,
        AVG(closure_days) AS avg_closure_days,
        COUNT(DISTINCT sr_number)/1000 AS request_total_thousands
FROM  quarterly_yearly
GROUP BY  year, quarter, median_closure_days
ORDER BY  year DESC, quarter ASC
--Q2 and Q3 show higher closure times across all years while also showing higher intake request completed
--Q4 shows lower closure times across all years
--Q2 2023 shows longest closure time at 20 days

4. median and average closure time across time.
WITH MonthlyMedians AS (
SELECT  YEAR(created_date) AS years,
        MONTH(created_date) AS months,
        closure_days,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY closure_days) OVER (PARTITION BY YEAR(created_date), MONTH(created_date)) AS median_closure_days,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY closure_days) OVER (PARTITION BY YEAR(created_date)) AS median_yearly
FROM  dbo.Chicago311_full
)
SELECT  years,
        median_yearly,
        AVG(closure_days) AS average_closure,
        AVG(CASE WHEN months = 1  THEN closure_days END) AS Jan,
        AVG(CASE WHEN months = 2  THEN closure_days END) AS Feb,
        AVG(CASE WHEN months = 3  THEN closure_days END) AS Mar,
        AVG(CASE WHEN months = 4  THEN closure_days END) AS Apr,
        AVG(CASE WHEN months = 5  THEN closure_days END) AS May,
        AVG(CASE WHEN months = 6  THEN closure_days END) AS Jun,
        AVG(CASE WHEN months = 7  THEN closure_days END) AS Jul,
        AVG(CASE WHEN months = 8  THEN closure_days END) AS Aug,
        AVG(CASE WHEN months = 9  THEN closure_days END) AS Sep,
        AVG(CASE WHEN months = 10 THEN closure_days END) AS Oct,
        AVG(CASE WHEN months = 11 THEN closure_days END) AS Nov,
        AVG(CASE WHEN months = 12 THEN closure_days END) AS Dec
FROM  MonthlyMedians
GROUP BY  years, median_yearly
ORDER BY  years DESC
--Q2 and Q3 continuously show peaks in high closure times across all years
--December shows the lowest closure times across all years. 2025 being the lowest at 5 days

5. Top Departments by request totals.
SELECT  OWNER_DEPARTMENT,
        COUNT(*) AS total_requests,
        ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct_of_total,
        ROUND(AVG(CAST(closure_days AS FLOAT)), 1) AS avg_closure_days
FROM  dbo.Chicago311_full
GROUP BY  OWNER_DEPARTMENT
ORDER BY  total_requests DESC
--CDOT is one of the top 4 departments for requests at 426311 (8%) while having one of the highest closure times at 66 days
--311 city services has the most requests 2033884(39%) while performing the best closures at 0 days meaning they start and close a request same day indicating that total request alone does not impact or effect closure times
--DOB, one of the top 6 in total requests at 111413 (2%) has the highest closure time at 73 days

6. what is the average closure days across time broken by department.
SELECT  OWNER_DEPARTMENT,
        COUNT(sr_number) AS total_request,
        AVG(CASE WHEN MONTH(created_date) = 1  THEN closure_days END) AS Jan,
        AVG(CASE WHEN MONTH(created_date) = 2  THEN closure_days END) AS Feb,
        AVG(CASE WHEN MONTH(created_date) = 3  THEN closure_days END) AS Mar,
        AVG(CASE WHEN MONTH(created_date) = 4  THEN closure_days END) AS Apr,
        AVG(CASE WHEN MONTH(created_date) = 5  THEN closure_days END) AS May,
        AVG(CASE WHEN MONTH(created_date) = 6  THEN closure_days END) AS Jun,
        AVG(CASE WHEN MONTH(created_date) = 7  THEN closure_days END) AS Jul,
        AVG(CASE WHEN MONTH(created_date) = 8  THEN closure_days END) AS Aug,
        AVG(CASE WHEN MONTH(created_date) = 9  THEN closure_days END) AS Sep,
        AVG(CASE WHEN MONTH(created_date) = 10 THEN closure_days END) AS Oct,
        AVG(CASE WHEN MONTH(created_date) = 11 THEN closure_days END) AS Nov,
        AVG(CASE WHEN MONTH(created_date) = 12 THEN closure_days END) AS Dec
FROM  dbo.Chicago311_full
GROUP BY  OWNER_DEPARTMENT
--Across all years DOB, BACP and DOT show significant high closure days on avg -- lets look into those 3

7. what is the AVG closure days across time broken by top 3 department_owner 
WITH RankedServiceTypes AS (
SELECT  OWNER_DEPARTMENT,
        SR_TYPE,
        AVG(closure_days) AS avg_closure_days_overall,
        ROW_NUMBER() OVER (PARTITION BY OWNER_DEPARTMENT ORDER BY AVG(closure_days) DESC) AS rn
FROM  dbo.Chicago311_full
WHERE  OWNER_DEPARTMENT IN ('DOB - Buildings', 'BACP - Business Affairs and Consumer Protection', 'CDOT - Department of Transportation')
GROUP BY  OWNER_DEPARTMENT, SR_TYPE
),
MonthlyData AS (
SELECT  YEAR(f.created_date) AS years,
        MONTH(f.created_date) AS months,
        f.OWNER_DEPARTMENT,
        f.SR_TYPE,
        f.closure_days
FROM  dbo.Chicago311_full f
INNER JOIN  RankedServiceTypes r 
ON  f.OWNER_DEPARTMENT = r.OWNER_DEPARTMENT 
    AND  f.SR_TYPE = r.SR_TYPE
WHERE  r.rn <= 3 
)
SELECT  OWNER_DEPARTMENT,
        SR_TYPE,
        years,
        COUNT(*) AS total_requests,
        AVG(CASE WHEN months = 1  THEN closure_days END) AS Jan,
        AVG(CASE WHEN months = 2  THEN closure_days END) AS Feb,
        AVG(CASE WHEN months = 3  THEN closure_days END) AS Mar,
        AVG(CASE WHEN months = 4  THEN closure_days END) AS Apr,
        AVG(CASE WHEN months = 5  THEN closure_days END) AS May,
        AVG(CASE WHEN months = 6  THEN closure_days END) AS Jun,
        AVG(CASE WHEN months = 7  THEN closure_days END) AS Jul,
        AVG(CASE WHEN months = 8  THEN closure_days END) AS Aug,
        AVG(CASE WHEN months = 9  THEN closure_days END) AS Sep,
        AVG(CASE WHEN months = 10 THEN closure_days END) AS Oct,
        AVG(CASE WHEN months = 11 THEN closure_days END) AS Nov,
        AVG(CASE WHEN months = 12 THEN closure_days END) AS Dec
FROM  MonthlyData
GROUP BY  years, OWNER_DEPARTMENT, SR_TYPE
HAVING COUNT(*)  >= 100
ORDER BY  OWNER_DEPARTMENT ASC, SR_TYPE ASC, years ASC
--DOB - Building Violation has the most requests across all years averaging around 18.5K 
--CDOT - Sidewalk Inspection Request has fewer around 4.5K across years but has the highest closure times the highest in Jan 2025 at 1015 days show a decline across each year and each year shows less closure times.

8. % of request taking longer than expected by overall avg.
SELECT  COUNT(*) AS slow_requests,
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM dbo.Chicago311_full) AS pct_of_all_requests
FROM  dbo.Chicago311_full
WHERE  closure_days > (SELECT AVG(closure_days) FROM dbo.Chicago311_full)
--Should focus on 635740 (12%) requests that have surpassed the typical closure time targeting exactly the top departments and request types could help improve overall closure times instead of targeting across all request evenly
