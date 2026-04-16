SELECT *
FROM [Movie data].[dbo].[Movie_data];


 ---- 1. Retrieve movie names,director1,release_date

  SELECT [Movie_Title],
         [Director_1],
         [Director_2],
         [Release_Date]

  FROM [Movie data].[dbo].[Movie_data];

 ----  2. UPDATE ALL THE NULL VALUES IN DIRECTOR2

  UPDATE [Movie data].[dbo].[Movie_data]
  SET Director_2 = 'Uncredited'
  WHERE Director_2 IS NULL;

  SELECT [Director_2]
  FROM [Movie data].[dbo].[Movie_data];


  ---- 3. UPDATE ALL NULL VALUES IN CAST2, CAST3 AND CAST4

  UPDATE [Movie data].[dbo].[Movie_data]
  SET cast_2 = 'N/A'
  WHERE cast_2 IS NULL;

  SELECT [Cast_3]
  FROM [Movie data].[dbo].[Movie_data];

  UPDATE [Movie data].[dbo].[Movie_data]
  SET cast_3 = 'N/A'
  WHERE cast_3 IS NULL;

  SELECT [Cast_3]
  FROM [Movie data].[dbo].[Movie_data];

  UPDATE [Movie data].[dbo].[Movie_data]
  SET cast_4 = 'N/A'
  WHERE cast_4 IS NULL;

  SELECT [Cast_4]
  FROM [Movie data].[dbo].[Movie_data];


  UPDATE [Movie data].[dbo].[Movie_data]
  SET Cast_5 = 'N/A'
  WHERE Cast_5 IS NULL;

  SELECT [Cast_5]
  FROM [Movie data].[dbo].[Movie_data];

 NET PROFIT

 SELECT
    Movie_Title,
    Budget,
    Revenue,
    (Revenue - Budget) AS Net_Profit
 FROM 
    [Movie data].[dbo].[Movie_data]
 ORDER BY
     Net_Profit DESC;

 ALTER TABLE 
    [Movie data].[dbo].[Movie_data]
 DROP COLUMN 
    Net_Profit;

 ALTER TABLE 
    [Movie data].[dbo].[Movie_data]
 ADD 
    Net_Profit AS (ISNULL(Revenue, 0) - ISNULL(Budget, 0));

 SELECT *
    Movie_Title,
    Revenue,
    Budget,
    Net_Profit
 FROM
    [Movie data].[dbo].[Movie_data];


 ROI PERCENTAGE(%)

 SELECT
    Movie_Title,
    ROUND(
    ((Revenue - Budget) / Budget) * 100,
    2
    ) AS ROI_Percent
 FROM
    [Movie data].[dbo].[Movie_data]
 WHERE 
    Budget IS NOT NULL AND Budget > 0
 ORDER BY
    ROI_Percent DESC;



---- BUDGET EFFICIENCY (TOP 10)

 SELECT TOP 10
    Movie_Title,
    Category,
    Budget,
    Revenue
 FROM
    [Movie data].[dbo].[Movie_data]
 WHERE
    Revenue >= 100000000
 ORDER BY
    Budget ASC;


 ---- AVERAGE PERFORMANCE BY GENRE

    SELECT
        Category,
    COUNT(*) AS Movie_Count,
        AVG(CAST(Revenue AS bigint)) AS Avg_Revenue,
        AVG(CAST(Budget AS bigint)) AS Avg_Budget
    FROM
        [Movie data].[dbo].[Movie_data]
    GROUP BY
        Category
    ORDER BY
        Avg_Revenue DESC;


 ---- DIRECTOR STATS

        SELECT
            Director_1,
            COUNT(Movie_Title) AS Movie_Count
        FROM
            [Movie data].[dbo].[Movie_data]        
        WHERE
            Director_1 IS NOT NULL AND Director_1 ! = ''
        GROUP BY
            Director_1
        HAVING
        COUNT(Movie_Title) >=2
        ORDER BY
            Movie_Count DESC;

        SELECT *
        FROM [Movie data].[dbo].[Movie_data];

  ---- MOVIES RELEASED PER YEAR

    SELECT
        YEAR(Release_Date) AS Release_Year,
        COUNT(Movie_Title) AS Total_Releases
    FROM
        [Movie data].[dbo].[Movie_data]
    WHERE
        Release_Date IS NOT NULL
    GROUP BY
        YEAR(Release_Date)
    ORDER BY
        Release_Year ASC;


   ---- THE 'SUMMER EFFECT' MOVIES


    SELECT 
        MONTH(Release_Date) AS Release_Month,
    AVG(CAST(Revenue AS BIGINT)) AS Avg_Summer_Revenue
    FROM 
      [Movie data].[dbo].[Movie_data]
    WHERE
       MONTH(Release_Date) IN (6, 7, 8)
    GROUP BY
        MONTH(Release_Date)
    ORDER BY
        Release_Month ASC;


   ---- OLDEST MOVIES (TOP 10)


    SELECT TOP 10
        Movie_Title,
        Release_Date
    FROM
        [Movie data].[dbo].[Movie_data]
    WHERE
        Release_Date IS NOT NULL
    ORDER BY
       Release_Date ASC;


---- SHOW ACTORS BY CATEGORY
      
    SELECT
        actor_name,
        Category,
        COUNT(*) AS total_appearances
    FROM
        (
    SELECT
        cast_1 AS actor_name, Category 
    FROM
        [Movie data].[dbo].[Movie_data]
    WHERE
        cast_1 IS NOT NULL AND cast_1 != ''
    UNION ALL
    SELECT
        cast_2 AS actor_name, Category 
    FROM
        [Movie data].[dbo].[Movie_data]
 WHERE
        cast_2 IS NOT NULL AND cast_2 != ''
    UNION ALL

 SELECT
        cast_3 AS actor_name, Category FROM 
        [Movie data].[dbo].[Movie_data]
 WHERE
    cast_3 IS NOT NULL AND cast_3 != ''
    UNION ALL
    SELECT
        cast_4 AS actor_name, Category FROM 
        [Movie data].[dbo].[Movie_data]
 WHERE
        cast_4 IS NOT NULL AND cast_4 != ''
    UNION ALL
    SELECT
        cast_5 AS actor_name, Category FROM
        [Movie data].[dbo].[Movie_data]
 WHERE
        cast_5 IS NOT NULL AND cast_5 != ''
    ) AS total_apperances
 GROUP BY
    actor_name,
    Category
 ORDER BY
    total_appearances desc;
    

            
            


                


