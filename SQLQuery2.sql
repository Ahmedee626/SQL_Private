SELECT TOP (1000) [Name]
      ,[Age]
      ,[Marital_Status]
      ,[Education_Level]
      ,[Number_of_Children]
      ,[Smoking_Status]
      ,[Physical_Activity_Level]
      ,[Employment_Status]
      ,[Income]
      ,[Alcohol_Consumption]
      ,[Dietary_Habits]
      ,[Sleep_Patterns]
      ,[History_of_Mental_Illness]
      ,[History_of_Substance_Abuse]
      ,[Family_History_of_Depression]
      ,[Chronic_Medical_Conditions]
  FROM [VSIAUL BASIC].[dbo].[depression_data]
  SELECT *
   FROM [VSIAUL BASIC].[dbo].[depression_data]



   SELECT Education_Level, 
   Marital_Status, 
   Employment_Status,
   Income
      FROM [VSIAUL BASIC].[dbo].[depression_data];



      SELECT DISTINCT Marital_Status, Employment_Status
      FROM [VSIAUL BASIC].[dbo].[depression_data]


      select *
      FROM [VSIAUL BASIC].[dbo].[depression_data]
      WHERE NAME = 'lisa Nichols'


       select Employment_Status,AVG(Age)
      FROM [VSIAUL BASIC].[dbo].[depression_data]
      group by Employment_Status


      select Alcohol_Consumption,Income, Employment_Status, AVG(Income)
      FROM [VSIAUL BASIC].[dbo].[depression_data]
      group by Alcohol_Consumption, Income, Employment_Status


      select Alcohol_Consumption,Income, Employment_Status, AVG(Income)
      FROM [VSIAUL BASIC].[dbo].[depression_data]
      group by Alcohol_Consumption, Income, Employment_Status


      select Alcohol_Consumption,Income, Employment_Status, AVG(Income) as AVG_income, MAX(Income) as MAX_income, MIN(Income) as MIN_income
      FROM [VSIAUL BASIC].[dbo].[depression_data]
      group by Alcohol_Consumption, Income, Employment_Status

   
      
      select Alcohol_Consumption,Income, Employment_Status
      FROM [VSIAUL BASIC].[dbo].[depression_data]
      where Alcohol_Consumption like 'high'
      group by Alcohol_Consumption, Income, Employment_Status
      having max(Income) >=50000


      SELECT *
      FROM [VSIAUL BASIC].[dbo].[depression_data]

      USE [VSIAUL BASIC]
GO

/****** Object:  Table [dbo].[HR-Employee-Attrition - Copy]    Script Date: 10/24/2025 2:02:55 AM ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[HR-Employee-Attrition - Copy]') AND type in (N'U'))
DROP TABLE [dbo].[HR-Employee-Attrition - Copy]
GO



      
SELECT* FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo' AND TABLE_NAME = 'HR-Employee-Attrition - Copy'
    

    SELECT * FROM [MY DB].dbo.depression_data
    SELECT * FROM [MY DB].dbo.[HR-Employee-Attrition - Copy]

    SELECT * FROM [MY DB].dbo.depression_data
    INNER JOIN [MY DB].dbo.[HR-Employee-Attrition - Copy] ON [MY DB].dbo.depression_data.Age = [MY DB].dbo.[HR-Employee-Attrition - Copy].Age;
     

    SELECT * FROM [MY DB].dbo.depression_data
    LEFT JOIN [MY DB].dbo.[HR-Employee-Attrition - Copy]
    ON [MY DB].dbo.depression_data.Age = [MY DB].DBO.[HR-Employee-Attrition - Copy].Age

    SELECT Education_Level, EducationField, Smoking_Status,Gender
    FROM [MY DB].dbo.depression_data AS T1
    INNER JOIN [MY DB].dbo. [HR-Employee-Attrition - Copy] AS T2
    ON T1.Age = T2.Age
    WHERE Smoking_Status = 'CURRENT';
    
SELECT EducationField, Department,
CONCAT(EducationField,' ' ,Department) AS FIELD
FROM [MY DB].dbo.[HR-Employee-Attrition - Copy];

SELECT *
FROM [MY DB].dbo.depression_data;


SELECT
Name,
Age,
Education_Level,
Employment_Status,
CASE
    WHEN Age <= 40 THEN 'Young'
    WHEN Age > 40 AND Age <= 55 THEN
    'Middle Age' 
    WHEN Age > 55 THEN 'Old'
END AS [Age_Bracket]
FROM [MY DB].dbo.depression_data;

CTEs

WITH MYCTE (Age, Education_Level, Employment_Status) AS
(
SELECT t1.Age,
Education_Level,
Employment_Status
FROM [MY DB].dbo.depression_data as t1
JOIN [MY DB].dbo.[HR-Employee-Attrition - Copy] as t2
ON t1.Age = t2.Age
)
select *
from MYCTE


TEMPORARY TABLES

CREATE TABLE #Temp_Table
(first_name varchar(50),
last_name varchar(50),
food varchar (100)
);

insert #Temp_Table
values ('Ahmed', 'Obada', 'Pounded Yam')

select *
from #Temp_Table