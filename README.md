# Hospital-Appointment-No-Show-Analysis-and-Prediction
End-to-end healthcare analytics project predicting patient appointment no-shows using Excel, MySQL, Python, and Power BI. Applied EDA, feature engineering, SMOTE, and Logistic Regression on India &amp; Nepal healthcare datasets to identify risk factors, improve scheduling efficiency, and support proactive patient care decisions.

# Project Overview
This project focuses on analyzing and predicting patient appointment no-shows using healthcare datasets from India (110,522 records) and Nepal (1,192 records). The goal is to identify patients likely to miss appointments and help hospitals improve scheduling efficiency and resource management.

# Step 1: Data Collection
* Collected two healthcare appointment datasets from "India and Nepal".
* Dataset contained patient details such as age, gender, appointment date, medical conditions, SMS reminders, and attendance status.

# Step 2: Data Cleaning & Feature Engineering (Excel)
* Cleaned missing and inconsistent data using "Microsoft Excel".
* Removed invalid records (negative age, incorrect dates).
* Created new features:
   * LeadTimeDays → Days between booking and appointment
   * AgeClass → Categorized patients by age groups
   * RiskCategory → Patient risk segmentation
   * NoShow → Converted target variable into binary format
     
# Step 3: Database Management & SQL Analysis (MySQL)
* Imported cleaned datasets into **MySQL Workbench**.
* Performed advanced SQL analysis using:
  * GROUP BY: for patient behavior analysis
  * Subqueries: for identifying repeat no-show patients
  * Window Functions (RANK): for high-risk neighborhood analysis
* Calculated overall no-show rate and patient attendance patterns.

# Step 4: Exploratory Data Analysis (Python)
* Used Python (Pandas, NumPy, Matplotlib, Seaborn) for data exploration.
* Analyzed patterns related to:
  * Age groups
  * Gender
  * Appointment weekdays
  * SMS reminders
  * Medical conditions (Diabetes, Hypertension, Handicap)
* Identified important factors affecting appointment attendance.

# Step 5: Machine Learning Model Development
* Applied preprocessing techniques:
  * Feature Scaling using "StandardScaler"
  * Class imbalance handling using "SMOTE"
* Built "Logistic Regression Model" for no-show prediction.
* Evaluated model using:
  * Confusion Matrix
  * ROC Curve
  * Accuracy Score
  * ROC-AUC Score
Results:
* 🇮🇳 India Dataset → "ROC-AUC = 0.75"
* 🇳🇵 Nepal Dataset → "ROC-AUC = 0.78"

# Step 6: Dashboard Development (Power BI)
Developed an "8-page interactive Power BI dashboard" including:
* No-show rate overview
* Age group analysis
* Weekday appointment trends
* SMS reminder effectiveness
* Medical condition impact analysis
* Patient risk categorization
* Machine learning performance metrics
* Prediction insights for decision-making
  
# Step 7: Key Insights
* Longer "lead time" increases no-show probability.
* Patients with "previous no-show history" are more likely to miss future appointments.
* "Young adults (18–35)" showed higher no-show rates.
* SMS reminders alone were not always effective.
* High-risk patients can be identified before appointment dates.

# Step 8: Business Impact
This system helps healthcare providers to:
* Identify high-risk patients in advance
* Reduce missed appointments by targeted reminders
* Improve hospital resource utilization
* Optimize appointment scheduling
* Improve patient care quality and operational efficiency

