plot_box<- function(x,y){
  boxplot(x,col=y, notch= TRUE, main= paste("colors", y) )
}

par(mfrow= c(1,3))
mapply(plot_box, x= list(mtcars$mpg, mtcars$hp, mtcars$wt),
       y= c("red", "blue", "orange"))

?boxplot

par(mfrow= c(1,1), bg= "blue")



students <- data.frame(
  Name  = c("Ali", "Sara", "John", "Mina", "Reza", "Emma"),
  Age   = c(21, 19, 22, 19, 20, 21),
  Score = c(78, 92, 85, 88, 92, 70)
)
students
sort_order<- sort(students$Score, decreasing =TRUE )
sort_order

orderss<- order(students$Score, decreasing= TRUE)
orderss
head(students$Name[orderss], 3)

age_scores<- sort(students$Age,-students$Score)
students[order(students$Score, decreasing= TRUE),]

age

# we are assignng it to the 

age_scoress<- students[order(students$Age, -students$Score), ]
age_scoress

#split() and unsplit()
data<- c(30,50, 45,68,  75,89  )
groupp<- c("Worker1", "Worker2",  "Worker1", "Worker2",  "Worker1", "Worker2")
split(data, groupp)

df <- data.frame(
  ID = 1:6,
  Score = c(85, 90, 78, 92, 88, 76),
  Gender = c("Female", "Male", "Female",
             "Male", "Female", "Male")
)
df
splitts<- split(df, df$Gender)
splitts
unsplit(splitts, df$Gender)

#exercise 6.1
rain <- data.frame(
  City     = c("Vancouver", "Calgary", "Toronto", "Vancouver",
               "Calgary", "Toronto", "Vancouver", "Calgary"),
  Rainfall = c(160, 20, 70, 140, 25, 65, 150, 15)
)
rain

splitted_values<- split(rain$Rainfall,rain$City)
splitted_values

for (y in names(splitted_values)){
  sum.mean<- mean(splitted_values[[y]])
  cat("The mean rainfall of each city is ", sum.mean,"\n")
}

splittrd2<- split(rain, rain$City)
splittrd2

unsplitted.val<- unsplit(splittrd2, rain$City)
unsplitted.val

#use identical
identical(rain, unsplitted.val)
rain
unsplitted.val
str(rain)
str(unsplitted.val)
all.equal(rain, unsplitted.val)
rownames(rain)
rownames(unsplitted.val)
rain== unsplitted.val
all.equal(rain, unsplitted.val)

#apply functiom
matrice3<- matrix(c(1:10), nrow= 2, ncol= 5, byrow= TRUE)
matrice3
meanss<- apply(matrice3, 1, function(x)sum(x)/length(x))
meanss

means.col<- apply(matrice3, 2, function(x)sum(x)/length(x))
means.col

unsplitted.val
splittss<- lapply(split(unsplitted.val$Rainfall, unsplitted.val$City),mean)
splittss

#sapply
?sapply
sapply(split(unsplitted.val$Rainfall, unsplitted.val$City),mean)

#tapply
values<- c(20,34, 68, 79, 49, 78)
groupss<- factor(c("Student A", "Student A", "Student B", "Student B",  "Student C", "Student C"), levels= c("Student A", "Student B", "Student C") 
                 )
tapply(values,groupss, mean)

#exrecise 7.1
quiz<- matrix(c(8,5,10,
                9,5,10,
                9,7,5,
                6,8,4),nrow= 4, byrow= TRUE,
              dimnames= list(c("James", "Segun", "John", "Mark"),
                             c("Q1", "Q2", "Q3")))
quiz
apply.com<- apply(quiz,1,sum)
apply.com              
apply.highest<- apply(quiz,2,max)
apply.highest

apply.comb<- apply(quiz,c(1,2), function(y) c(sum(y), max(y)))
apply.com

quiz
                   
section<- factor(c("A", "B", "A", "B"))
total<- apply(quiz,1, sum)
total

section<- factor(c("A", "B", "A", "B"))
section

tapply(total, section, mean)

classes<- list(classA= c(70,89,60),
               classB= c(48, 30, 69, 78),
l.method<- lapply(classes,mean)
s.method<- sapply(classes, mean)
l.method== s.method

#lecture 7

data <- data.frame(
  Gender = c("Male", "Female", "Male",
             "Female", "Male", "Female", "Male",
             "Female", "Male", "Female"),
  Passed = c("Yes", "No", "Yes", "Yes", "No",
             "Yes", "No", "No", "Yes", "Yes")
)
tabs<- table(data$Gender, data$Passed)

marginss<- addmargins(tabs)
marginss

as.data.frame(tabs)

#binning
data<- data.frame(scores= c(59, 68, 70, 79, 88))

data$category<- cut(data$scores, breaks= c(59,68,70,79, 90),
                    labels = c("poor", "very good", "credit", "excellent"))

data

?cut

matrciss<- matrix(c(23, 47, 68, 74, 86, 89, 94, 100), nrow= 4, byrow= TRUE,
                  dimnames=list( c("score 1", "score 2", "score 3", "score 4"),
                  c("Chika", "Emma")
                  ))
matrciss

new_record<- data.frame(matrciss,
                        ages= c(16, 20, 36, 45))
new_record$Emma

category_records<- cut(new_record$Emma, 
                       breaks= 3, 
                       labels= c("low","medium", "high")
                       )

new_record$new_categories<- category_records
new_record

# using ifelse
categories_decision<- ifelse(new_record$Chika < 20,"low",
                             ifelse(new_record$Chika >=20& new_record$Chika <= 60, "medium", "high"  ))
new_record$categories_decision<- categories_decision
new_record
table(new_record$categories_decision)

#plotting data
#generateing a scatter plot
x<- 1:20

length(x)
x
y<- x**2
length(y)
y
plot(x,y,col= "blue", pch= 16,
     lwd= 3,xlim= c(0,30),
     ylim= c(0, 60),
    
     lty= 3,
     xlab = "X values", 
     ylab = "Y values",
     main = "Scatter plot",
     bg= "yellow",
     cex= 2)


#line

plot(x, y, type= "l",lwd= 2,xlim= c(0,40), ylim= c(0,150),
     main= "Line plot",
     xlab= "x value",
     ylab= "y value",
     cex= 2,
     col= "red",
     lty= 3)

#barplot
y<- c(30, 46, 69, 78, 89, 93)
names(y)<- c("F", "P", "C", "B", "B", "A")

?barchart
?barplot
barplot(y, main= "The bar plot of different categories",
        xlab = "categories", ylab= "series of values",
        col= "red",
        border= "black",
        
        ylim= c(0,150)
        )

new_record<- data.frame(age= c(18, 29, 37, 48, 50),
                        score= c(34, 58, 69,50, 27),
                        Names= c("Chika", "Chidi", "Peter", "Paul", "David"))
new_record
names(new_record)
barplot(t(as.matrix(new_record[,1:2])), 
        names.arg= new_record$Names,
        xlab= "Student Name",
        ylab= "scores/ages",
        beside= TRUE,
        col= c("blue", "orange"),
        border= "yellow",
        main= "Students vs ages and examination score"
        )


barplot(t(as.matrix(new_record[, 1:2])),
        xlab= "Student Name",
        ylab= "Scores/Ages",
        main= "Students vs Ages and Examination Score",
        col= c("blue", "purple"),
        beside = FALSE,
        ylim = c(0,60),
        border= c("red", "green")
      )

#pie chart
?pie
incomes<- c(2500, 4700, 5900, 6000, 6900, 7500)
sum_incomes<- sum(incomes)
prop.income<- incomes/sum_incomes
degrees<- prop.income* 360


labelss<- c("Chika", "Sarah", "Juilet", "Jude", "Peter", "Cam")
pie(degrees,labelss, main = "Income Level of various Individuals")

var_colors<- c("lightblue", "green", "orange", "purple","black", "red")
pie(degrees,labelss, main = "Income Level of various Individuals", 
    col= var_colors)

#instead of manualling inputing various colors, one can use the inbuilt colors of r

pie(degrees, labelss, main= "The rainbow pie chart color",col= rainbow(length(degrees))
#heatcolors
pie(degrees, labelss, main= "The heat color of pie chart color",col= heat.colors(length(degrees)))


#histogram
set.seed(123)
data <- rnorm(100, mean = 50, sd = 10)    
data
min(data)
max(data)
result<- hist(data,breaks = 30)
result

hist(data,probability = FALSE, xlab = "values", ylabs= "class frequency", main= "histogram",border= "red",
     ylim= c(0,20),
     breaks = 30,col= "blue")

hist(data, probability= TRUE, xlab= "values", ylab= "density frequency",
     border= "black",
     breaks= 100,
     col= "skyblue",
     ylim= c(0,0.15))

hist(data, breaks = 20, plot= FALSE)

rnorm(100, 50,10)
round(rnorm(100,50,10),2)
max(round(rnorm(100,50,10),2))- min(round(rnorm(100,50,10),2))
min(round(rnorm(100,50,10),2))

#boxplot
head(mtcars)
mtcars$

