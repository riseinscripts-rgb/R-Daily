name <- c("John", "Mary", "Adam", "Paul", "Lisa", "Sarah")  
height <- c("Short","Medium","Tall")
age <- c(23,24,25,22,24,21)
weight <- c(76.2,84.4,92.5,74.2,75.6,93.1)

(friends <- data.frame(name,height,age,weight))

write.csv(friends, "C:/Users/RUGOGAMU NOELA/Documents/GITHUB/R-Daily/data/friends.csv", row.names = FALSE)
