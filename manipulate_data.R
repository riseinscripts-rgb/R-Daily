# R PROGRAMMING
# Use built in datasets
# Use tidyverse package to
# Select variables
# Filter observations
# Create a new variable
# Create a new summary

# Setting my working directory
setwd("C:/Users/RUGOGAMU NOELA/Documents/GITHUB/SQL-Daily")
getwd()

# Loading packages
library("tidyverse")

# Loading Already in built or existent datasets in R
data()

# Looking at the starwars dataset
View(starwars)

# Starting our analysis 
# Using the pipe operator that means "and then" so you take what's on the left and pipe it into what's on the right
#We are using the "==" operator cause we're asking a question
# we are using na.omit to remove  any NA values
starwars %>%
  select(gender, mass, height, species) %>%
  filter(species == "Human") %>%
  na.omit() %>%
  mutate(height = height/100) %>%
  mutate(BMI = mass / height^2) %>%
  group_by(gender) %>%
  summarise(Average_BMI = mean(BMI))

#So above here I did a selection from our dataset of 4 columns knowing in minding
# that i would wanna finally come to a conclusion of the idea ldifference between an average male of female's BMI
#So we made sure intially that we're only calculating for humans and not droid's
# then we eliminated NA values
# then changed height from cm to m since that's the unit used to calculate BMI
# then calculated the BMI
# and finally goruped by male or female
# and summarised the whole study as initially intended