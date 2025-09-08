#set the working directory
setwd("C:/Users/mmwaura/Documents/School of Staticians/Coffee/Outputs")

#install packages
#install.packages<-c("ggplot2","readxl","tidyverse","DescTools")
#load libraries
library(ggplot2)
library(readxl)
library(tidyverse)
library(DescTools)

#loading the dataset
coffee<-read_xlsx("C:/Users/mmwaura/Documents/School of Staticians/Coffee/Inputs/coffee_shop_survey.xlsx")
#view structure of the data
head(coffee)
tail(coffee)
str(coffee)


#Data cleaning 
coffee1<-na.omit(coffee)
#remove duplicates
coffee2<-coffee1[!duplicated(coffee1),]


#average age of customers visiting the shop
average_age<-mean(coffee2$Age)
print(average_age)

#Gender distribution 
colnames(coffee2)
coffee2%>%
  filter(Gender!='')%>%
  group_by(Gender)%>%
  count()
#count frequency of each favourite product
product_counts <- coffee2 %>%
  group_by(Favorite_Product) %>%
  summarise(Count = n())%>%
  arrange(desc(Count))
#Most popular product
most_popular <-product_counts %>%
  filter(Count==max(Count))
print(most_popular)

#least popular product
least_popular <- product_counts %>%
  filter(Count == min(Count))
print(least_popular)

#######################################################
#relationship between age and visit frequency
# Spearman correlation
cor.test(coffee2$Visit_Frequency, coffee2$Age, method = "spearman")
ggplot(coffee2, aes(x = Age, y = Visit_Frequency)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", color = "red") +
  ggtitle("Scatter Plot: Age vs Visit Frequency") +
  theme_minimal()

result <- cor.test(coffee2$Visit_Frequency, coffee2$Age, method = "spearman")

print(result)

#relationship between visit frequency and satisfaction score
# Spearman correlation
cor.test(coffee2$Visit_Frequency, coffee2$Satisfaction_Score, method = "spearman")
ggplot(coffee2, aes(x = Visit_Frequency, y = Satisfaction_Score)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", color = "red") +
  ggtitle("Scatter Plot: Visit_Frequency vs Satisfaction_Score ") +
  theme_minimal()

result <- cor.test(coffee2$Satisfaction_Score, coffee2$Visit_Frequency, method = "spearman")

print(result)
#######################
#relationship between member and non member
coffee2$Loyalty_Member <- as.factor(coffee2$Loyalty_Member)

#Boxplot
ggplot(coffee2, aes(x = Loyalty_Member, y = `Time_Spent (min)`, fill = Loyalty_Member)) +
  geom_boxplot() +
  labs(title = "Time Spent: Loyalty Member vs Non-Member",
       x = 'Loyalty Member',
       y = 'Time Spent (min)') +
  theme_minimal()

