#load packages
library(tidyverse)
library(readxl)
library(dbplyr)

#Import data
data <- read_excel("C:/Users/admin/Desktop/Data Analysis Practice/Data_CW2.xlsx") 

str(data)
summary(data)
head(data)

#QUESTION 1 - build a regression model
data <- data %>% 
  rename(sale_id = `Sale ID`,
         sale_date = `sale date`,
         model_age = `Model age`,
         urban_proximity = `proximity to urban centres`,
         dealership_nearby = `number of dealerships nearby`,
         vehicle_sale_price = `vechicle sale price`)

head(data)

#build a linear model
model <- lm(vehicle_sale_price ~ sale_date + model_age +urban_proximity + dealership_nearby, data = data)
summary(model)

#Median (-1.267) is close to zero which is good.
#Distribution is somewhat symmetrical, but Max (118.876) is much larger than Min (-59.713), suggesting some outliers or positive skew.
#Intercept (-17,860) is the baseline price of vehicles when all predictors are zero.
#Model age (-0.412) Each additional month of age reduces vehicle price by $0.41 (older cars are less valuable).
#Urban proximity (-0.00869) Each additional unit of distance from urban centers reduces price by $0.0087 (further away = lower price).
#dealerships nearby (1.983) Each additional nearby dealership increases vehicle price by $1.98 (greater access = higher value).
#All predictors are statistically significant (p < 0.001), suggesting they meaningfully contribute to predicting vehicle sale price.
#R squared 56%  our model explains ~56% of the variance in vehicle sale price.

##Conclusion for the Client
#The model shows that vehicle age, distance from urban centers, and number of nearby dealerships significantly influence vehicle pricing. Specifically:
#Older vehicles and those farther from cities fetch lower prices.
#Vehicles located near more dealerships tend to sell at higher prices.
#The sale year also shows a slight positive influence on price.
#These insights can help the manufacturer refine their pricing strategy, considering location and vehicle characteristics.


#QUESTION 1.2
install.packages("car")
library(car)

#QUESTION 1.2a)

#Heteroskedasticity is a situation where the variance of error terms(residuals) in a regression model is not constant across all observations. 
#This means the variability of the dependent variable changes depending on the values of the independent variable.
#Multicollinearity occurs when two or more independent variables in a regression model are highly correlated, making it difficult to ascertain the effect of each individual variable on the dependent variable.


#QUESTION 1.2b)
#check for multicollinearity.
vif(model)

#The VIF values are approximately 1 hence we can conclude there is no multicollinearity. 

#check for heteroskedasticity
install.packages("lmtest")
library(lmtest)
bptest(model)

#The p-value is 0.097, we fail to reject the null hypothesis therefore no heteroskedasticity.

#QUESTION 1.2c)
#Heteroskedasticity can be addressed using weighted least squares or robust standard errors. 
#Multicollinearity can be addressed by removing one of the highly correlated variables often the one with the highest VIF value. 

#QUESTION 1.3
#Fit polynomial (nonlinear) model
nonlinear_model <- lm(vehicle_sale_price ~ poly(model_age, 2) + sale_date + urban_proximity + dealership_nearby, data = data)
summary(nonlinear_model)

#Compare with linear model
anova(model, nonlinear_model)

#The p-value (0.1) is greater than 0.05 hence the linear model is better.

#QUESTION 2.1
#import data
install.packages("class")
library(class)
iris_data <- read_excel("C:/Users/admin/Desktop/Data Analysis Practice/Data_CW2.xlsx", sheet = "Iris")

#Do not consider the first row as column name.
iris_data <- read_excel ("C:/Users/admin/Desktop/Data Analysis Practice/Data_CW2.xlsx", sheet = "Iris", col_names = FALSE)

#prepare separated data set
View(iris_data)

iris_data <- iris_data %>% 
  separate(1, into = c("sepal_length", "sepal_width","petal_length","petal_width","species"),sep = ",")

#Separating features (predictor variables) from target variable (class labels)
x <- iris_data[,c("sepal_length", "sepal_width","petal_length","petal_width")]
y <- iris_data$species

#classify (6.6, 3.2,5.1,1.5)
new_obs <- data.frame(sepal_length = 6.6, sepal_width=3.2, petal_length=5.1, petal_width=1.5)
predicted <- knn (train = x, test = new_obs, cl = y, k=3)
print(paste("Predicted class:",predicted))

#The K-Nearest Neighbors (KNN) model is a classification algorithm that predicts the class of a data 
#point based on the most common class among its k-nearest neighbors. In this case, we used the 
#Euclidean distance metric to compute how close the new observation (6.6, 3.2, 5.1, 1.5) is to 
#each point in the training dataset. The model found that the closest neighbors to this point were 
#mostly from the Iris-versicolor class. Therefore, the model predicted that this observation also
#belongs to the Iris-versicolor class. This prediction is justified by the fundamental assumption 
#of KNN: that points close in feature space are likely to belong to the same class.

#QUESTION 2.2a) 
#Even K (e.g., 4) may cause ties (2 versicolor + 2 virginica)
#Solution: Always use odd K (e.g., 3, 5)

#QUESTION 2.2b)
