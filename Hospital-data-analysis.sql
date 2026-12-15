DROP TABLE IF EXISTS Hospital_data;

CREATE TABLE Hospital_data(
Hospital_Name VARCHAR(100),
Location VARCHAR(100),
Department VARCHAR (50),
Doctors_Count numeric,
Patients_Count numeric,
Admission_Date TEXT,
Discharge_Date TEXT,
Medical_Expenses NUMERIC

);

SELECT * FROM HOSPITAL_DATA;

--ALL QUERIES:
--Q1: Total Number of Patients 
SELECT SUM(patients_count) AS Total_Patients 
FROM Hospital_Data; 

--Q2: Average Number of Doctors per Hospital 
SELECT Hospital_Name,
    ROUND(AVG(Doctors_Count), 2) AS Avg_Doctors
FROM Hospital_Data
GROUP BY Hospital_Name
ORDER BY Avg_Doctors DESC;

--Q3: Top 3 Departments with the Highest Number of Patients 
SELECT Department,
    SUM(Patients_Count) AS Total_Patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Total_Patients DESC LIMIT 3;

--Q4: Hospital with the Maximum Medical Expenses
SELECT Hospital_Name,
    ROUND(SUM(Medical_Expenses), 2) AS Total_Medical_Expenses
FROM Hospital_Data
GROUP BY Hospital_Name
ORDER BY Total_Medical_Expenses DESC LIMIT 1;

--Q5: Daily Average Medical Expenses
SELECT Hospital_Name,
       SUM(Medical_Expenses) / SUM(TO_DATE(Discharge_Date, 'DD-MM-YYYY') - TO_DATE(Admission_Date, 'DD-MM-YYYY')) AS Daily_Avg
FROM Hospital_Data
GROUP BY Hospital_Name;

--Q6: Longest Hospital Stay
SELECT h.*,
       (TO_DATE(Discharge_Date, 'DD-MM-YYYY') - TO_DATE(Admission_Date, 'DD-MM-YYYY')) AS Days
FROM Hospital_Data h
ORDER BY Days DESC;

--Q7: Total Patients Treated Per City
SELECT Location AS City,
    SUM(Patients_Count) AS Total_Patients
FROM Hospital_Data
GROUP BY Location
ORDER BY Total_Patients DESC;

--Q8: Average Length of Stay Per Department 
SELECT Department,
       AVG(TO_DATE(Discharge_Date, 'DD-MM-YYYY') - TO_DATE(Admission_Date, 'DD-MM-YYYY')) AS Avg_Days
FROM Hospital_Data
GROUP BY Department;

--Q9: Identify the Department with the Lowest Number of Patients 
 SELECT Department,
    SUM(Patients_Count) AS Total_Patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Total_Patients ASC LIMIT 1;

--Q10: Monthly Medical Expenses Report
SELECT EXTRACT(MONTH FROM TO_DATE(Admission_Date, 'DD-MM-YYYY')) AS Month_Num,
       SUM(Medical_Expenses) AS Total
FROM Hospital_Data
GROUP BY Month_Num
ORDER BY Month_Num;



--DONE

