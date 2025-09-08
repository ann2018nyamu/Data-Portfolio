* Step 1: Load CSV file.
GET DATA
  /TYPE=TXT
  /FILE='week4_pspp_data.csv'
  /DELCASE=LINE
  /DELIMITERS=","
  /QUALIFIER='"'
  /ARRANGEMENT=DELIMITED
  /FIRSTCASE=2
  /VARIABLES=
    ID F8.0
    Gender A10
    Age F8.0
    Education_Level A15
    Satisfaction_Score F8.0
    Monthly_Income F8.0.
EXECUTE.

* Step 2: Convert Gender from string to numeric (overwrite same variable name).
AUTORECODE VARIABLES=Gender /INTO Gender /PRINT.
VARIABLE LABELS Gender 'Gender (1=Male, 2=Female)'.
VALUE LABELS Gender
  1 'Male'
  2 'Female'.

* Step 3: Convert Education_Level from string to numeric (overwrite same variable name).
AUTORECODE VARIABLES=Education_Level /INTO Education_Level /PRINT.
VARIABLE LABELS Education_Level 'Education Level (1=Primary, 2=Secondary, 3=Tertiary)'.
VALUE LABELS Education_Level
  1 'Primary'
  2 'Secondary'
  3 'Tertiary'.

* Step 4: Add value labels for Satisfaction_Score.
VARIABLE LABELS Satisfaction_Score 'Satisfaction Score (1=Very Dissatisfied, 5=Very Satisfied)'.
VALUE LABELS Satisfaction_Score
  1 'Very Dissatisfied'
  2 'Dissatisfied'
  3 'Neutral'
  4 'Satisfied'
  5 'Very Satisfied'.

EXECUTE.