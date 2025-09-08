
*create a working directory 
cd"D:\School of Statistician\Start with Stata"
*Importing the data
import excel "Data_CW2.xlsx", sheet("Automobile") firstrow clear

*inspecting the data 
br //browsing 
isid SaleID // checking for duplicates

*checking for missing observations 
count if missing( saledate )
count if missing( Modelage )
count if missing( proximitytourbancentres )

//describing and summarizing the data to know the type of variables
des
sum
tab  vechiclesaleprice 
 
* testing for correlation among the variables 
corr saledate Modelage proximitytourbancentres numberofdealershipsnearby vechiclesaleprice
corr saledate Modelage proximitytourbancentres numberofdealershipsnearby

/*---------------------------------QUESTION 1----------------------*/

//*
*Question 1.1 linear regression model 
//*

reg vechiclesaleprice saledate Modelage proximitytourbancentres numberofdealershipsnearby


/*---------------------------------------------Question 1.2 checking for heteroskedascity and multicollinearity */

/*Question 1.2a

Heteroskedasticity occurs when the variance of the residuals (errors) in a regression model is not constant across all levels of the independent variables.
It does not bias your coefficient estimates, but it makes standard errors unreliable, which affects t-tests and confidence intervals — leading to incorrect significance tests.

Multicollinearity means that two or more independent variables are highly correlated — they convey redundant information.
Coefficients become unstable and standard errors inflate.It becomes difficult to tell the individual effect of each variable.*/

//* Question 1.2b checking for heteroskedascity and multicollinearity //

*heteroskedascity

vif // given that the mean vif is less than 10 we assume no collinearity among the independent variables

*multicollinearity
estat hettest //Given the p_value is >0.05 reject we do not fail to reject the HO:Constant variance (suggesring no heteroskedascity)

//*    Question 1.2 C 
//*Heteroskedasticity can be address by using robust standard errors in the regression 

//*Multicollinearity could be addressed by checking for the correlation among the independent variables to determine which ones are highly correlated (a rule of tomb is if rho is >70% ) then dropping one of the variables in the regression.



*-----------------------------------------------------------Questio 1.3


gen lprice = ln( vechiclesaleprice) // generating the log transformation of the dependent variable 

reg lprice  saledate Modelage proximitytourbancentres numberofdealershipsnearby

 // checking to see if the model is better than the linear model 
 * checking the Rsquare which is higher (0.6455) than the linear model 
vif
estat hettest 
*given the p_value  of 0.005 which is <0.05 we reject the null of constant variance implying there is heteroskedascity
*therefore the non-linear model is not the best choice even though it has a high Rsquare because its variance is not constant which makes our results difficult to interpret as our standdard errors are not reliable and affects the confidence intervals.  



*****************************************
*Question 2
*************************************************
*Import the data from Excel

import excel "Data_CW2.xlsx", sheet("Iris") firstrow clear

//*Split the data into different columns 
split A, parse(",") gen(col)

// * rename the columns 
rename col1 sepal_length
rename col2 sepal_width
rename col3 petal_length
rename col4 petal_width
rename col5 variety

destring sepal_length sepal_width petal_length petal_width, replace
replace variety = trim(variety)

//* 2.1
gen test_sepal_length = 6.6
gen test_sepal_width = 3.2
gen test_petal_length = 5.1
gen test_petal_width = 1.5


gen distance1 = sqrt((sepal_length - test_sepal_length)^2 + ///
                    (sepal_width - test_sepal_width)^2 + ///
                    (petal_length - test_petal_length)^2 + ///
                    (petal_width - test_petal_width)^2)

sort distance1
//2.1b
list sepal_length sepal_width petal_length petal_width variety distance1 in 1/10

/*To classify the observation (6.6, 3.2, 5.1, 1.5), we apply the K-Nearest Neighbour (K-NN) algorithm with Euclidean distance. 
The K-NN algorithm assigns a class to a new observation based on the majority class among the K nearest data points. 
Euclidean distance measures the straight-line distance between two points in multi-dimensional space, calculated as:
d = sqrt((x1 - y1)^2 + (x2 - y2)^2 + ...). calculate the distance between the test point and each observation in the dataset, sort by distance, and use the top K=3 neighbors.
Given the a k= 5 where the first two classes are versicolor and the last three are virginica, the majority class among these neighbors is 'virginica', then we classify the new point as virginica.*/


//*2.2

//* a. Where we choose an even k-NN say 2 , from the table 2.1b there will be limited choice to choose as only one of the varities will be choosen given the ranking which in this case is iris-versicolor which appears as the first two varities. If we choose 4 , there will be a problem of ties as iris-versicolor appears as the first two and iris-virginica appears as the last two.

//* b. A solution is to use an odd number for K (e.g., K=3, K=5, K=7). Odd K values reduce the risk of ties and ensure a clear majority vote in binary classification tasks.

 
//*2.3 

* K-NN classifier in Stata for 5-NN, 7-NN, and 9-NN
	drop d

	
	
gen id = _n

// Create empty prediction columns
gen pred5 = ""
gen pred7 = ""
gen pred9 = ""

// ---------- K = 5 ----------
forvalues i = 1/`=_N' {
    preserve
    keep if id != `i'
    gen d = sqrt((sepal_length - sepal_length[`i'])^2 + ///
                 (sepal_width - sepal_width[`i'])^2 + ///
                 (petal_length - petal_length[`i'])^2 + ///
                 (petal_width - petal_width[`i'])^2)
    sort d
    keep in 1/5
    egen mode = mode(variety )
    local top_species = mode[1]
    restore
    replace pred5 = "`top_species'" in `i'
}

// ---------- K = 7 ----------
forvalues i = 1/`=_N' {
    preserve
    keep if id != `i'
    gen d = sqrt((sepal_length - sepal_length[`i'])^2 + ///
                 (sepal_width - sepal_width[`i'])^2 + ///
                 (petal_length - petal_length[`i'])^2 + ///
                 (petal_width - petal_width[`i'])^2)
    sort d
    keep in 1/7
    egen mode = mode(variety )
    local top_species = mode[1]
    restore
    replace pred7 = "`top_species'" in `i'
}

// ---------- K = 9 ----------
forvalues i = 1/`=_N' {
    preserve
    keep if id != `i'
    gen d = sqrt((sepal_length - sepal_length[`i'])^2 + ///
                 (sepal_width - sepal_width[`i'])^2 + ///
                 (petal_length - petal_length[`i'])^2 + ///
                 (petal_width - petal_width[`i'])^2)
    sort d
    keep in 1/9
    egen mode = mode(variety )
    local top_species = mode[1]
    restore
    replace pred9 = "`top_species'" in `i'
}

// a. ---------- Confusion Matrices ----------
di "Confusion Matrix for K = 5"
tab variety  pred5

di "Confusion Matrix for K = 7"
tab variety  pred7

di "Confusion Matrix for K = 9"
tab variety  pred9

// b. ---------- Accuracy ----------
gen correct5 = (variety  == pred5)
gen correct7 = (variety  == pred7)
gen correct9 = (variety  == pred9)

di "Accuracy for K = 5"
summarize correct5

di "Accuracy for K = 7"
summarize correct7

di "Accuracy for K = 9"
summarize correct9



tabulate variety  pred5    // Confusion matrix for 5-NN
tabulate variety  pred7    // Confusion matrix for 7-NN
tabulate variety  pred9    // Confusion matrix for 9-NN


//c.   Best Model & Justification
//Best model is k== 9 , choosen base on having the highest accuracy k 9-NN (54.29 %)





