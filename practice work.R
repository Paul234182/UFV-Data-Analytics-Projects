rep(c("M", "N"), times = c(2, 3))


rep(c("Yes", "No"), times=3)

# question2 
rep(c("low", "Medium", "high"), times= c(2,2,2))

# question3 

rep(c(1,2,3), length.out= 7)

rep(c(0,1,5), times= c(3,2,1))

# seq
seq(1, 19,by= 2)

seq(0, 1, by= 0.1)

seq(-1,1, length.out= 6)

seq(70,7, by= -7)

length(seq(0, 1, by= 0.1))

# exercise
rep(c("A", "B", "C"), times= c(3,2,5))

#2

seq(2,20,  by= 10)

#3

seq(50,5, by= -5)


sales_pattern<- rep(c(200,220,250,270,300,150,100), times= 4)
sales_pattern

days<- seq(1,28)
days

day_names<- rep(c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"), each= 1)
day_names

sales_df<- data.frame(sales_pattern= sales_pattern,
                      days= days,
                      day_names= day_names)
sales_df

head(sales_df, 10)
sales_df[1:10, ]

df <- data.frame(ID = c(103, 101, 104, 102), 
                 Score = c(85, 92, 78, 90))
df

# Sorting by Score (ascending)
df_sorted <- df[order(df$Score), ]
df_sorted


students <- data.frame(
  Name  = c("Ali", "Sara", "John", "Mina", "Reza", "Emma"),
  Age   = c(21, 19, 22, 19, 20, 21),
  Score = c(78, 92, 85, 88, 92, 70)
)
students

sorted_score<- sort(students$Score,TRUE)
sorted_score
students[sorted_score]

order_score<- students[order(students$Score, decreasing = TRUE), ]
order_score

head(order_score$Name,3)

#3


#split and unsplit
rain <- data.frame(
  City     = c("Vancouver", "Calgary", "Toronto", "Vancouver",
               "Calgary", "Toronto", "Vancouver", "Calgary"),
  Rainfall = c(160, 20, 70, 140, 25, 65, 150, 15)
)
rain

splitted<- split(rain$Rainfall, rain$City)
splitted


for (j in names(splitted) ){
  meanss<- mean(splitted[[j]])
  cat("the mean rainfall for each city:", meanss, "\n")
  
  
}

set_splitt<- split(rain, rain$City)
set_splitt

all(set_splitt)
# ex4.3
interaction.plot()