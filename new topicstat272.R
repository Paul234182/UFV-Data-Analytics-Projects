blood<- c("A", "O", "B", "O", "AB", "A", "O", "B", "O", "A")
blood
categoriess<-factor(blood, levels = c("A", "O", "AB", "B"),ordered= TRUE)
length(categoriess)
table(categoriess)

#ex 4.2

ratings<- c("Good", "Poor", "Excellent", "Good", "fair", "Good", "Poor", "Excellent")
cater<- factor(ratings, levels= c("Good", "Poor", "Excellent", "fair"), ordered = TRUE)
cater
sum(ratings >= "Good")
which(ratings>= "Good")


#exer 4.3
smoke<- c(0, 1, 0,0,1,0,1,0)
cats<- factor(smoke, levels= c(0,1), labels = c("No", "Yes"))
cats

table(cats)
table(cats)/length(cats)


# exr 4.4
stud<- c("Ali", "Sarah", "Chika", "Connor")
grades<- c("B", "B", "A", "A")
coverted<- factor(grades, levels = c("A", "B"), ordered = TRUE)
coverted

for (j in grades){
  which(names(grades)== j)
}



sales<- data.frame(product= c("Apple", "Milk", "Bread", "Banana", "Cheese", "Cake", "Orange"),
                   category= c("fruits", "diary", "bakery", "fruits", "dairy", "bakery", "fruits"),
                   sales= c(120, 85, 60, 95, 140, 75, 110))
sales

sales$category<- factor(sales$category)
sales

categoree <- factor(sales$category,
                                levels = c(sales$sales,sales$category, sales$product))



# read a csv file

my_file<- read.csv("C:/Users/HP/Downloads/myworkss/chii12.csv")
my_file

# from the web


# execr
test_scores<- rnorm(50, 75, 10)
test_scores

standardize<- function(x){
  z= (x-mean(x))/sd(x)
  
return(z)
}

standardize(test_scores)

# export to csv
data<- data.frame(test_scores, standardize)
stepwise()