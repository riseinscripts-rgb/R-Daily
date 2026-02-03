# R PROGRAMMING
# Types of data
# Understand the five types of data
# Change the data type for a variable
# Add levels to a factor variable

#Setting working directory
setwd("C:/Users/RUGOGAMU NOELA/Documents/GITHUB/R-Daily")
getwd()

#loading necessary packages
library(tidyverse)

#Loading our dataset
Data <- read.csv("data/friends.csv")

#Loading the structure of our dataset
str(friends)

# Changing the data type of height from character to a factor
# factor (is a categorical ordinal variable)
#A categorical variable which is in order
friends$height <- as.factor(friends$height)

#Changing the datatype of age from numerical to integer (numeric means a continuous variable)
friends$age <- as.integer(friends$age)

# We can ask R what order it thinks our variable should be in
levels(friends$height)
#So now we wanna change the levels of the height variable 
# Because we're not impressed about what R is telling us
friends$height <- factor(friends$height,
                         levels = c("Short", "Medium", "Tall"))
# c stands for concatenation means whatever is in the brackets needs to be thought of as one group

# A vector is a collection of data that is of the same type
# Now we're moving onto logical variables
# So to do that we're gonna ask R some questions
friends$age > 23

# So assuming we're saying anyone above age 23 is old
friends$old <- friends$age > 23

# So we are gonna ask for the type
class(friends$old)
 # Or we can check the structure for this new data frame
str(friends)

