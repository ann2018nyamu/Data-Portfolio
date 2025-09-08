# LOAD REQUIRED PACKAGES
library(readxl)
library(tidyverse)
library(car)      # for multicollinearity
library(lmtest)  # for heteroskedasticity

install.packages("readxl")

# Set working directory (update path to your folder)
setwd("D:\SCHOOL OF STATISTICIANS\R ASSIGNMENTS")

# Load the 'Automobile' sheet
automobile_data <- read_excel("Data_CW2.xlsx", sheet = "Automobile")

# View the first few rows
head(automobile_data)

