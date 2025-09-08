Recode Age into Age_Group with 5 categories.
RECODE Age
  (18 thru 24 = 1)
  (25 thru 34 = 2)
  (35 thru 44 = 3)
  (45 thru 54 = 4)
  (55 thru HI = 5)
  INTO Age_Group.

VARIABLE LABELS Age_Group 'Grouped Age Category'.
VALUE LABELS Age_Group
  1 'Youth (18–24)'
  2 'Young Adult (25–34)'
  3 'Adult (35–44)'
  4 'Middle-Aged (45–54)'
  5 'Senior (55+)'.

EXECUTE.