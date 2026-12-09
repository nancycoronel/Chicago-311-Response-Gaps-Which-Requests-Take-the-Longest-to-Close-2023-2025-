# Chicago 311 Response Gaps: Which Requests Take the Longest to Close 2023 2025
Analyzed 5.3M City of Chicago 311 service requests (2023-2025) to identify which departments, request types, and time periods have the longest closure times, and recommend ways to streamline processes and reduce delays.


# Project Background
I analyzed 311 Service Request data from 2023–2025 to evaluate closure-time performance and identify the departments, request types, and time periods associated with longer delays. The analysis focused on closure time, request volume, department owner, and request type to identify areas for further investigation for improvement. 
The City of Chicago has encountered a total of 5,286,526 non duplicate intake requests that have been closed and completed with the average closure time being 13 days. The available 311 Service Request data spans through various dimensions and metrics, including closure time, department owner, closure time by request type.


Reporting to the Operations Manager, an in depth analysis was conducted to evaluate 311 Service Requests closure time performance over several years (2023-2025). This comprehensive review provides insights that  departments and operations teams will utilize to streamline processes and enhance 311 Service Requests targeted performance. 


The key insights and recommendations focus on the following areas. 
- Closure trends – Focusing on analyzing the average and median closure time across all request types to propose strategies to streamline processes in affected departments. 
- Volume of Intake Requests – Evaluating total number of requests per request type and to understand how closure times are affected.


The SQL queries used to inspect and clean the data for this analysis can be found here [Data_Cleaning_and_Transformation](01_Data_Cleaning_and_Transformation.sql).
Targeted SQL queries regarding various business questions can be found here [Deep_Analysis](02_Deep_Analysis.sql).
An interactive Tableau dashboard used to report and explore closure trends can be found here [Interactive Dashboard](https://public.tableau.com/app/profile/nancy.coronel/viz/Book2_17913105603670/Dashboard). 

[Interactive Dashboard] (https://public.tableau.com/app/profile/nancy.coronel/viz/Chicago311ServiceRequestResponseGapsWheredoRequestTakeLongertoClose-2023-2025/MedianView)

# Data Structure & Initial Checks Dataset Structure and ERD (Entity Relationship Diagram)
The City of Chicago database structure as seen below consists of one table - 311 Service Requests with a total row count of 5,286,526 records.
A description of the table is as follows:

<img width="260" height="574" alt="Untitled (2)" src="https://github.com/user-attachments/assets/ab4ab56f-c3b3-444a-a326-4e9f18b25d02" />

# Executive Summary
### Overview of Findings
After closure times peaked in mid 2023, the City of Chicago experienced a decline, with a consistent drop in 2024 and 2025 progressively seeing faster closure time. Key performance indicators have all shown a year over year decrease in closure time 29% from 14 - 10 days and increase in request volume 2.2% from 1.78M - 1.82M. While this decline can be targeted to faster processing time despite increase of volume, the following sections will explore additional contributing factors to closure times and highlight key opportunity areas for improvement. Below is the overview page from the 311 City of Chicago Requests dashboard and more examples are included throughout the report. The entire interactive dashboard can be seen here [[link](https://public.tableau.com/app/profile/nancy.coronel/viz/Book2_17913105603670/Dashboard)]

<img width="884" height="384" alt="closure time over time" src="https://github.com/user-attachments/assets/26b7c7bd-ed21-48e0-960d-0d1e0393fee1" />

<img width="881" height="378" alt="metrics table" src="https://github.com/user-attachments/assets/24ebf59a-1515-4be2-9b1c-96ebea80cba3" />

# Insights Deep Dive
## Closure Time:
1. Closure times rise sharply in Q2 and Q3. 
   - May (20 days), June (21 days) and July (20 days) 2023 had the longest closure times for requests across all years, with June the highest.
   - Q2 and Q3 consistently show longer closure times each year, at a smaller scale in later years. 
2. Quarter 4 always shows a sharp decline in closure times.
   - Because only closed requests are included, recent months like Q4 2025 may look faster than they will once all requests are resolved. Q4 was also the best quarter in 2023 and 2024, so a strong similar result fits the seasonal pattern, but the size of the improvement should be treated with caution.
3. Closure times improved throughout 2025.
   - In 2025, Q2 and Q3 showed seasonal spikes (Q2 rose 32% from Q1), but each quarter’s closure time was faster than the same quarter in prior years.
   - Q1 starts strong (7.5 days in February 2025) lower than 2024 (11.9 days) and 2023 (14.3 days).
   - Q2-Q3 saw longer closure times, greater than 10 days per month, lower than overall average across (2023-2025).

<img width="888" height="394" alt="avg close time" src="https://github.com/user-attachments/assets/1cb8643c-0391-4dcc-8cae-5850f87588a1" />

4. Sidewalk inspections requests contribute to longer closure times with an overall average at 633 days.
   - Sidewalk inspections generally have the longest closure time across all quarters peaking in Q1 755 average days.
   - Shows continuous sharp improvement in closure times. 2023 at 821 days, 2024 at 628 days and 2025 at 341 days.
6. Protected Bike Lane remains one of the slowest request types in 2025 with closure times reaching (527 days) in March 2025 while December ended at (259 days) showing improvement through the year.
7. For most of the top slowest request types, the average is higher than the median, meaning a handful of extremely long-running requests inflate the average suggesting the focus should be on reviewing those few long-running requests rather than the typical ones.
   - Sidewalk Inspection and Protected Bike Lane are the exceptions. Their medians (671 and 319 days) sit slightly above their averages (633 and 309 days), which suggests a broader slowness rather than a few extreme requests. 
8. Potholes(47 days ,37 days), building violations (88 days, 99 days), tree planting (218 days, 169 days) and plumbing violations (88 days 92 days) take longer to close in Q2 and Q3.

<img width="895" height="390" alt="slowest requests" src="https://github.com/user-attachments/assets/105dea9e-2094-44bf-8ad7-d966d3d65cbf" />

<img width="883" height="379" alt="top 10 slow requests" src="https://github.com/user-attachments/assets/db3d094c-5f4f-4c90-92b4-e8d977a818fe" />

# Volume Requests:
1. Volume of requests closely follows the average closure time patterns, rising and falling with seasonality, which suggests that seasonal volume could be a factor in longer closure times across 2023-2025.
2. Total volume requests increased by 2.2% from 2024 to 2025.
3. Closure time increased from February to August 2025 with requests increasing from 122K in February to 178K in August followed by a sharp drop of intake requests from 178K in August to 156K in September (-12% drop) where closure times also experienced a drop from 11.9 to 10.6 days (-11% drop). 
4. Average closure times show a decline trend from 2023 to 2025, while request volume stays seasonal, peaking each year during the summer, each year higher volume than prior years.

<img width="892" height="387" alt="request volume" src="https://github.com/user-attachments/assets/16649920-82ee-4888-803f-009c06a1ecc1" />

6. Large request volume does not always result in high closure times.
   - 311 Information Calls and Aircraft Noise Complaints have some of the highest request volumes but average 0 days to close requests, showing that the relationship between volume and closure time varies by request type.
   - The cause isn’t confirmed based on lack of data, but seasonal patterns and request complexity of specific request types are possible factors rather than volume alone.
7. The department of CDOT has one of the largest volume request types: Potholes and Street Complaints that typically take 31 days, a 9% drop since 2024.
8. CDOT’s Pothole in Street requests are among the top 5 by volume (37K in 2024, 28K in 2025). Closure times peak in Q2 and Q3, however improving from 30 to 27 days, a 10% drop.

<img width="879" height="395" alt="request by volume" src="https://github.com/user-attachments/assets/fea8dd2b-905d-460f-b2ba-08b8818403b8" />

# Departments:
1. DOB – Buildings is the slowest department across all years (2023-2025), peaking at 108 days in September 2023, versus the 74-day department average. 
2. CDOT – Department of Transportation consistently has among the slowest performance every year, with an average closure time of 66, while handling the 3rd highest volume of requests across all years, making it a priority due to its scale of impact.
   - CDOT had been among the slowest departments showing seasonal peaks across years in Q2 and Q3. 
   - 2023 and 2024 had slowest closure times in Q2 and Q3 peaking at 101 days. 2025 saw similar seasonal patterns at a smaller scale compared to previous years, the longest closing month being April at 55 days.
   - CDOT’s average closure time nearly halved, from 75 days in 2024 to 40 in 2025 (47% drop) 
4. BACP is the third slowest department with high steady closing times at 47 average days.
   - Longest closure times in June 2024 at 70 days.
   - 2025 showed improvement in closing times compared to previous years, 2024 at 53 days to 39 days in 2025 (26% drop). 
6. Health averaged 30 days in 2023 and 22 in 2024, then rose to 33 in 2025, its highest in three years. Request volume also rose 7% in 2025.  
   - The Department of Health's closure times and volume both rose in 2025, though one year isn’t enough to say they’re related.
7. CDOT should be looked into first, having higher volume requests at 136.9K and closure times 40 days in 2025.
   - CDOT - Street and Sanitation have the largest volume requests nearly 238 % more at 462.4K but have faster closure times in comparison at 20 days.

<img width="881" height="388" alt="department performance closure time" src="https://github.com/user-attachments/assets/a77e52f6-9ae4-4634-ba50-ebe0500f3500" />

# Recommendations:
Based on the uncovered insights, I would recommend the Operations Manager to consider the following actionable points that the City of Chicago can take away from the analysis.

1. Closure Times
     - Reduce closure times during seasonal fluctuations in Q2 and Q3 by ensuring proper staffing and physical labor & resource allocation during high volume demands.
Q2 closure time rose 32% from Q1, to about 12 days in 2025.
      - Review how potholes, tree planting, building violations and plumbing violations are handled in Q2 and Q3. The same requests take longer in summer (potholes go from 7 days in Q1 to 47 in Q2 and 37 in Q3). Check whether summer causes a backlog, such as seasonal work or resources that slows these types.
2. Volume of Requests
   - Plan staffing around the seasonal volume peak. Volume rises from February to August and closure times rise with it, so add capacity ahead of Q2 and Q3 instead of reacting after delays build.
   - Don’t treat volume alone as the problem. Large-volume request types like 311 Information Calls and Aircraft Noise Complaints close in about 0 days, so focus intervention on request types where high volume and slow closure show up together.
   - Look at request complexity and processing steps for slow types. Since volume doesn’t fully explain delays, check whether approvals, inspections, or follow-up work are the bottleneck.
3. Request Types
   - Prioritize Sidewalk Inspection and Protected Bike Lane requests.
      - Perform process review as they account for some of the slowest closure times, Sidewalk inspection with 633 average days vs Protected Bike Lane at 309 days. For both, the median is above the average, meaning a few fast closures pull the average down while the typical request is slow. This points to a process wide delay rather than a few stuck cases.
   - Investigate what is driving the extended processing time for these request types, whether delays are related to inspections, approvals, follow up work, or other steps in the request process.
4. Departments
   - Look into CDOT – Department of Transportation to prioritize as it combines high request volume with high average overall closure time 66 days and 426.31K requests in total.
      - Review DOB and BACP as secondary priorities given their consistently high average closure times despite lower request volumes.
5. Keep closer eye on the Department of Health, as their closure times and volume both rose in 2025.
# Caveats

Caveat 1: Closed requests only. Open requests aren’t in the data, so recent months (Q4 2025) look faster than they really are, and the slowest requests may be missing entirely.

Caveat 2: No cause, only patterns. The data shows when and where closures are slow, not why. Staffing, budgets, request complexity, and weather aren’t in the dataset, so the staffing recommendations are hypotheses.
