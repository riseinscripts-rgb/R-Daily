# Setting working directory
setwd("C:/Users/RUGOGAMU NOELA/Documents/GITHUB/R-Daily")
getwd()

# Importing data
my_data <- read.csv("data/vgsales.csv")

# Viewing the data
head(my_data)

tail(my_data)

View(my_data)

# Extracting specific components of our data
# Rows are observations
# Columns are variables
my_data[1,3] #first row and third column
my_data[ ,3] #the entire third column
my_data$Platform #this also does the same thing (selects a specific column)


# Install and use packages
# Packages are pre-programmed functions that solve specific problems
# They expand the R vocabulary
install.packages("tidyverse") #This is the function that we use to install packages
library("tidyverse") #we can use either library or require to load the package
require("tidyverse")
# We only ever need to install packages once on our machines
# Tidyverse includes packages like dplyr and ggplot2


# Start our analysis
#Using the pipe operator "%>%"
my_data %>%
  select(Name, Rank, Genre) %>%
  filter(Rank<6) %>%
  arrange(Rank)
  # so while using the pipe operator even though you move to the next line it is still seen as one line


