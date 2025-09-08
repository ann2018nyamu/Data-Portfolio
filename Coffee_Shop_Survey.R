# Load required packages
library(readxl)
library(dplyr)

#load the data
df <- read_excel("D:/School of Statistician/Coffee_Shop_Survey.xlsx")


## DESCRIPTIVE ANALYSIS

#1. Average Age of Customers Visiting the Coffee Shop
mean(df$Age, na.rm = TRUE)

#2. Gender Distribution among respondents.
table(df$Gender)
prop.table(table(df$Gender))

#3. Most and Least Popular Products.
sort(table(df$Favorite_Product), decreasing = TRUE) #Most to least Popular

## RELATIONSHIP & COMPARISON

#1. Does visit frequency differ by gender or age group?
# By Gender
aggregate(Visit_Frequency ~ Gender, data = df, mean)

# Create Age Groups
df$Age_Group <- cut(df$Age, breaks = c(0, 25, 35, 50, 100), labels = c("18-25", "26-35", "36-50", "51+" ))
aggregate(Visit_Frequency ~ Age_Group, data = df, mean)


df$Age_Group <-cut(df$Age,
                   breaks = c(0, 25, 35, 50, 100))


