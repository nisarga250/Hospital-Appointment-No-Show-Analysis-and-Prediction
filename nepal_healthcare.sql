-- NEPAL HOSPITAL APPOINTMENT NO-SHOW ANALYSIS
CREATE DATABASE NepalHealthCare;
USE NepalHealthCare;

CREATE TABLE appointments (
    PatientID              VARCHAR(20),
    AppointmentID          VARCHAR(20),
    Gender                 VARCHAR(10),
    Age                    INT,
    AgeGroup               VARCHAR(20),
    Neighbourhood          VARCHAR(100),
    Hospital               VARCHAR(100),
    Department             VARCHAR(50),
    AppointmentType        VARCHAR(50),
    ScheduledDay           VARCHAR(20),
    AppointmentDay         VARCHAR(20),
    DayOfWeek              VARCHAR(15),
    LeadTimeDays           INT,
    Scholarship            INT,
    Hypertension           INT,
    Diabetes               INT,
    Alcoholism             INT,
    Disability             INT,
    SMS_Received           INT,
    TransportMode          VARCHAR(30),
    IncomeLevel            VARCHAR(20),
    EducationLevel         VARCHAR(30),
    DistanceToHospital_km  DECIMAL(5,1),
    PreviousNoShows        INT,
    WaitingTime_min        INT,
    No_Show                VARCHAR(5),
    NoShowReason           VARCHAR(50),
    NoShowFlag             INT,
    RiskCategory           VARCHAR(30),
    ChronicCondition       INT,
    DistanceCategory       VARCHAR(30),
    WaitingTimeCategory    VARCHAR(30),
    InvalidDateFlag        VARCHAR(5),
    AppointmentMonth       VARCHAR(20)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 9.6/Uploads/nepal_noshow_clean.csv'
INTO TABLE appointments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Total records
SELECT COUNT(*) AS total_records FROM appointments;

-- Preview data
SELECT * FROM appointments LIMIT 5;

-- Null check on key columns
SELECT
    SUM(CASE WHEN PatientID IS NULL THEN 1 ELSE 0 END) AS null_patientid,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN LeadTimeDays IS NULL THEN 1 ELSE 0 END) AS null_leadtime,
    SUM(CASE WHEN NoShowFlag IS NULL THEN 1 ELSE 0 END) AS null_noshowflag,
    SUM(CASE WHEN DistanceToHospital_km IS NULL THEN 1 ELSE 0 END) AS null_distance,
    SUM(CASE WHEN WaitingTime_min IS NULL THEN 1 ELSE 0 END) AS null_waitingtime
FROM appointments;

-- Total appointments, no-shows, and overall rate
SELECT
    COUNT(*) AS total_appointments,
    SUM(NoShowFlag) AS total_noshows,
    COUNT(*) - SUM(NoShowFlag) AS total_showed_up,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_rate_pct
FROM appointments;

-- By Gender
SELECT
    Gender,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY Gender
ORDER BY noshow_pct DESC;

-- By Age Group
SELECT
    AgeGroup,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY AgeGroup
ORDER BY noshow_pct DESC;

-- By Income Level
SELECT
    IncomeLevel,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY IncomeLevel
ORDER BY noshow_pct DESC;

-- By Education Level
SELECT
    EducationLevel,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY EducationLevel
ORDER BY noshow_pct DESC;

-- By Day of Week
SELECT
    DayOfWeek,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY DayOfWeek
ORDER BY noshow_pct DESC;

-- By Month
SELECT
    AppointmentMonth,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY AppointmentMonth
ORDER BY noshow_pct DESC;

-- By Appointment Type
SELECT
    AppointmentType,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY AppointmentType
ORDER BY noshow_pct DESC;

-- By Department
SELECT
    Department,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY Department
ORDER BY noshow_pct DESC;

-- By Hospital
SELECT
    Hospital,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY Hospital
ORDER BY noshow_pct DESC;

SELECT
    NoShowReason,
    COUNT(*) AS count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_all
FROM appointments
WHERE NoShowFlag = 1
GROUP BY NoShowReason
ORDER BY count DESC;

-- No-show by Transport Mode
SELECT
    TransportMode,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY TransportMode
ORDER BY noshow_pct DESC;

-- No-show by Distance Category
SELECT
    DistanceCategory,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY DistanceCategory
ORDER BY noshow_pct DESC;

-- No-show by Waiting Time Category
SELECT
    WaitingTimeCategory,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY WaitingTimeCategory
ORDER BY noshow_pct DESC;

-- Hypertension,Diabetes combined
SELECT
    Diabetes,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY  Diabetes
ORDER BY noshow_pct DESC;

SELECT
    Hypertension,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY  Hypertension
ORDER BY noshow_pct DESC;

-- Chronic Condition
SELECT
    ChronicCondition,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY ChronicCondition
ORDER BY ChronicCondition;

-- Alcoholism impact
SELECT
    Alcoholism,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY Alcoholism
ORDER BY noshow_pct DESC;
-- Disability impact
SELECT
    Disability,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY Disability
ORDER BY noshow_pct DESC;

-- SMS Received
SELECT
    SMS_Received,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY SMS_Received
ORDER BY noshow_pct DESC;

-- Scholarship
SELECT
    Scholarship,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY Scholarship
ORDER BY Scholarship DESC;
-- --------------------
SELECT
    RiskCategory,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY RiskCategory
ORDER BY noshow_pct DESC;

-- NEIGHBOURHOOD RISK RANKING
SELECT
    Neighbourhood,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct,
    RANK() OVER (ORDER BY SUM(NoShowFlag) * 1.0 / COUNT(*) DESC) AS risk_rank
FROM appointments
GROUP BY Neighbourhood
ORDER BY risk_rank;
-- -----------------------------------------------------------
SELECT
    PreviousNoShows,
    COUNT(*) AS total,
    SUM(NoShowFlag) AS noshows,
    ROUND(100.0 * SUM(NoShowFlag) / COUNT(*), 2) AS noshow_pct
FROM appointments
GROUP BY PreviousNoShows
ORDER BY noshow_pct DESC;
-- -------------------------------------------------------------
SELECT
    Age,
    Gender,
    AgeGroup,
    LeadTimeDays,
    SMS_Received,
    Scholarship,
    Hypertension,
    Diabetes,
    Alcoholism,
    Disability,
    ChronicCondition,
    PreviousNoShows,
    DistanceToHospital_km,
    WaitingTime_min,
    TransportMode,
    IncomeLevel,
    EducationLevel,
    RiskCategory,
    Department,
    AppointmentType,
    NoShowFlag
FROM appointments
WHERE LeadTimeDays >= 0
  AND Age >= 0
  AND Age < 120
  AND InvalidDateFlag = 'No';
