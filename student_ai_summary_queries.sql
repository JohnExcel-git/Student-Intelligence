/* ============================================================
   Student AI Usage — Summary Table Queries (SQL Server 2022)
   ------------------------------------------------------------
   Assumes a base table with one row per AI-assisted study
   session:

   CREATE TABLE dbo.StudentAIUsage (
       SessionID           INT IDENTITY PRIMARY KEY,
       StudentLevel        VARCHAR(20),   -- 'High School','Undergraduate','Graduate'
       Discipline           VARCHAR(50),   -- 'Computer Science','Business', etc.
       FinalOutcome         VARCHAR(30),   -- 'Assignment Completed','Idea Drafted','Confused','Gave Up'
       UsedAgain            BIT,           -- 0 = False, 1 = True
       SessionLengthMinutes DECIMAL(6,2),
       SatisfactionScore    DECIMAL(4,2)
   );

   Adjust table/column names to match your actual schema.
   ============================================================ */
USE [Student Intelligence]

SELECT * FROM dbo.Student_AI_Study;

-- 1. Average Satisfaction by Student Level
SELECT
    Student_Level,
    ROUND(AVG(SATISFACTION_RATING), 2) AS AverageSatisfaction
FROM Student_AI_Study
GROUP BY STUDENT_LEVEL
ORDER BY
    CASE STUDENT_LEVEL
        WHEN 'High School'    THEN 1
        WHEN 'Undergraduate'  THEN 2
        WHEN 'Graduate'       THEN 3
        ELSE 4
    END;


-- 2. Distribution of Final Outcomes
SELECT
    FINAL_OUTCOME,
    COUNT(*) AS Final_Count
FROM Student_AI_Study
GROUP BY FINAL_OUTCOME
ORDER BY Final_Count DESC;

--SELECT * FROM [Student AI INtelligent Study1];

-- 3. Average Session Length by Discipline
SELECT
    DISCIPLINE,
    ROUND(AVG(SESSION_LENGTH_PER_MINUTE), 2) AS [Average_Length_Per_Minute]
FROM Student_AI_Study
GROUP BY Discipline
ORDER BY [Average_Length_Per_Minute] ASC;

--SELECT * FROM [Student AI INtelligent Study1];

-- 4. Average Satisfaction by Used Again
SELECT
    USED_AGAIN,
    ROUND(AVG(SATISFACTION_RATING), 2) AS AverageSatisfaction
FROM Student_AI_Study
GROUP BY USED_AGAIN
ORDER BY USED_AGAIN;


/* ------------------------------------------------------------
   Optional: single combined result set using UNION ALL,
   tagged by metric, if you want everything in one query/export.
   ------------------------------------------------------------ */
SELECT 'Avg Satisfaction by Student Level' AS Metric, STUDENT_LEVEL AS Category, CAST(ROUND(AVG(SATISFACTION_RATING),2) AS VARCHAR(10)) AS Value
FROM Student_AI_Study GROUP BY STUDENT_LEVEL
UNION ALL
SELECT 'Final Outcome Distribution', FINAL_OUTCOME, CAST(COUNT(*) AS VARCHAR(10))
FROM Student_AI_Study GROUP BY FINAL_OUTCOME
UNION ALL
SELECT 'Avg Session Length by Discipline', Discipline, CAST(ROUND(AVG(SESSION_LENGTH_PER_MINUTE),2) AS VARCHAR(10))
FROM Student_AI_Study GROUP BY Discipline
UNION ALL
SELECT 'Avg Satisfaction by Used Again', CAST(USED_AGAIN AS VARCHAR(10)), CAST(ROUND(AVG(SATISFACTION_RATING),2) AS VARCHAR(10))
FROM Student_AI_Study GROUP BY USED_AGAIN;


--1. Overall Summary Statistics
--Finds total sessions, average session length, and total prompts across the entire dataset

SELECT
COUNT(SESSION_ID) AS Total_Sessions,
ROUND(AVG(SESSION_LENGTH_PER_MINUTE),2) AS Avg_Session_Per_Min,  --ROUND TO 2 DECIMAL PLACE
SUM(TOTAL_PROMPT) AS Total_Prompts_Submitted,
AVG(TOTAL_PROMPT) AS Avg_Prompts_Per_Session
FROM Student_AI_Study;



--2.Top Disciplines by Activity
--Identifies which academic fields use the AI assistant the most.

SELECT
DISCIPLINE,
COUNT(SESSION_ID) AS Session_Count,
ROUND(AVG(SESSION_LENGTH_PER_MINUTE), 2) AS Avg_Minutes
FROM Student_AI_Study
GROUP BY DISCIPLINE
ORDER BY Session_Count DESC;

SELECT * FROM sys.tables;

--AI Interaction & Assistance Patterns
--3. Prompts by Student Level
--Analyzes whether advanced or beginner students submit more prompts.

SELECT
STUDENT_LEVEL,
AVG(TOTAL_PROMPT) AS Avg_Prompts_Per_Student
FROM Student_AI_Study
GROUP BY STUDENT_LEVEL
ORDER BY Avg_Prompts_Per_Student DESC;

SELECT * FROM Student_AI_Study;
