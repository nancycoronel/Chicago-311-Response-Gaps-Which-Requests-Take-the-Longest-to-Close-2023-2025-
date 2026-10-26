--Create a new clean table.
SELECT  *
INTO  dbo.chicago311_full
FROM  dbo.Chicago311

--dropping rows where duplicates for same request is true
DELETE  FROM dbo.Chicago311_full
WHERE  DUPLICATE = 'true'

--transform data by adding closure days column to calculate the time it took to close a request
ALTER TABLE  dbo.Chicago311_full
ADD  closure_days  AS (CASE 
                          WHEN CREATED_DATE IS NOT NULL AND CLOSED_DATE IS NOT NULL 
                          THEN DATEDIFF(DAY, CREATED_DATE, CLOSED_DATE)
                          ELSE NULL 
                      END) --added closure_days 

--column created date have any nulls? | 0 rows
SELECT  *
FROM   dbo.Chicago311_full
WHERE   created_date IS NULL 
        OR closed_date IS NULL 

-- looking at logical check if created date > closed date | 0 errors.
SELECT  *
FROM  dbo.Chicago311_full
WHERE  created_date > closed_date

-- are any emptry department rows? | 0 rows.
SELECT  *
FROM  dbo.Chicago311_full
WHERE  OWNER_DEPARTMENT IS NULL

-- are there any empty request type rows? | 0 rows.
SELECT  *
FROM  dbo.Chicago311_full
WHERE  SR_TYPE IS NULL

--diplicate rows? | 0 duplicate rows 
SELECT  SR_NUMBER, 
        COUNT(*) 
FROM  dbo.Chicago311_full 
GROUP BY  SR_NUMBER 
HAVING  COUNT(*) > 1
