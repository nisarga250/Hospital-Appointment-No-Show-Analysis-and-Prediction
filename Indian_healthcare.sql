CREATE DATABASE HealthRare;
USE HealthRare;
-- ----------------------------------
CREATE TABLE checkup (
    PatientId         BIGINT,
    AppointmentID     BIGINT,
    Gender            VARCHAR(1),
    ScheduledDay      DATETIME,
    AppointmentDay    DATETIME,
    Age               INT,
    Neighbourhood     VARCHAR(100),
    Scholarship       INT,
    Hypertension      INT,
    Diabetes          INT,
    Alcoholism        INT,
    Handicap          INT,
    SmsReceived       INT,
    NoShow            INT,
    ScheduledDate     DATE,
    AppointmentDate   DATE,
    InvalidDateFlag   VARCHAR(5),
    LeadTimeDays      INT,
    ScheduledWeekday  VARCHAR(10),
    AppointmentWeekday VARCHAR(10),
    AgeClass          VARCHAR(20),
    RiskCategory       VARCHAR(20)
);
-- -----------------------------------------
SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 9.6/Uploads/healthcare_noshow_cleaned2.csv'
INTO TABLE checkup
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
-- ------------------------------------------------ 
SELECT COUNT(*) AS total_rows 
FROM checkup;
-- ------------------------------------------------
select * from checkup;
-- ------------------------------------------
SELECT PatientId, Gender, Age, LeadTimeDays, 
       SmsReceived, NoShow, InvalidDateFlag
FROM checkup
LIMIT 5;
-- ---------------------------------------------
SELECT ScheduledDate, AppointmentDate, 
       LeadTimeDays, AgeClass
FROM checkup
LIMIT 5;
-- ------------------------------------------------
SELECT 
    SUM(CASE WHEN PatientId IS NULL THEN 1 ELSE 0 END) AS null_patientid,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN LeadTimeDays IS NULL THEN 1 ELSE 0 END) AS null_leadtime,
    SUM(CASE WHEN AgeClass IS NULL THEN 1 ELSE 0 END) AS null_ageclass,
    SUM(CASE WHEN RiskCategory IS NULL THEN 1 ELSE 0 END) AS null_riskcategory,
    SUM(CASE WHEN NoShow IS NULL THEN 1 ELSE 0 END) AS null_noshow
FROM checkup;
-- ----------------------------------------------------------
SELECT NoShow, COUNT(*) AS count
FROM checkup
GROUP BY NoShow;
-- Total appointments and no shows
SELECT 
    COUNT(*) AS total_appointments,
    SUM(NoShow) AS total_noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_rate_pct
FROM checkup;
-- -----------------------------------------------------------------
-- Total appointments and no shows by gender
SELECT 
    Gender,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY Gender
ORDER BY noshow_pct DESC;
-- ---------------------------------------------------------------------
-- Total appointments and no shows by age 
SELECT 
    AgeClass,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY AgeClass
ORDER BY noshow_pct DESC;
-- ------------------------------------------------------------
SELECT 
    AppointmentWeekday,
    COUNT(*) AS total,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY AppointmentWeekday
ORDER BY noshow_pct DESC;
-- ---------------------------------------------------------------
SELECT 
    SmsReceived,
    COUNT(*) AS total,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY SmsReceived
ORDER BY noshow_pct DESC;
-- -------------------------------------------------------------
SELECT 
    Neighbourhood,
    COUNT(*) AS total,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct,
    RANK() OVER (ORDER BY SUM(NoShow) * 1.0 / COUNT(*) DESC) AS risk_rank
FROM checkup
GROUP BY Neighbourhood
HAVING COUNT(*) > 100
ORDER BY risk_rank
LIMIT 10;
-- -----------------------------------------------------------------
SELECT 
    Diabetes,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow)/COUNT(*),2) AS noshow_pct
FROM checkup
GROUP BY  Diabetes
ORDER BY noshow_pct DESC;
-- ------------------------------------------------------------------
SELECT 
    Hypertension,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow)/COUNT(*),2) AS noshow_pct
FROM checkup
GROUP BY  Hypertension
ORDER BY noshow_pct DESC;
---------------------------------------------------------------------
SELECT 
    Scholarship,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY Scholarship
ORDER BY Scholarship DESC;
-- ------------------------------------------------------------------------------
SELECT
    RiskCategory,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY RiskCategory
ORDER BY noshow_pct DESC;
-- --------------------------------------------------------------------------------
SELECT
    Handicap,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY Handicap
ORDER BY noshow_pct DESC;
-- ----------------------------------------------------------------------------------
SELECT
    Alcoholism,
    COUNT(*) AS total,
    SUM(NoShow) AS noshows,
    ROUND(100.0 * SUM(NoShow) / COUNT(*), 2) AS noshow_pct
FROM checkup
GROUP BY Alcoholism
ORDER BY Alcoholism DESC;
-- -------------------------------------------------------------------------------------
-- FINAL: Export clean data for Python model
SELECT
    Age,
    Gender,
    LeadTimeDays,
    SmsReceived,
    Scholarship,
    Hypertension,
    Diabetes,
    Alcoholism,
    Handicap,
    NoShow AS NoShowFlag
FROM checkup
WHERE LeadTimeDays >= 0
  AND Age >= 0
  AND Age < 100;
  