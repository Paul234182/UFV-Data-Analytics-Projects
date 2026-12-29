
######################QUESTION  1

# creating a seed to keep the result or output the same repeatedly

set.seed(123)

ran_value<- c(1:100)
ran_value

# the key function sample, is to select the random numbers of 20 within the range of 1-100

random_vec<- sample(ran_value, 20, FALSE, NULL)

random_vec




#####################QUESTION 2

# the use of matrix, convert the random variable that was created into 4*5 matrix

matric_table<- matrix(random_vec, nrow=4, ncol= 5, byrow= FALSE)

matric_table

# The variable matrix with sum stores the sum of each of the row datas

matrix_with_sum<- rowSums(matric_table)

# It create an additional column for the matrix with sum 

col_add<- cbind(matric_table, matrix_with_sum)

col_add




##################### QUESTION 3(I, II, III)

# The function analyze matrix was being created

# A measure was adopted to only allow matrix and not any other classes


analyze_matrix<- function(x){
  if (!is.matrix(x))
  {stop("it must be a matrix")}
  total_sum<- sum(x)
  mean_no<- colMeans(x)
  overall_mean<- mean(x)
  logical_matrix<- x > overall_mean
  
  list_num<- list(total_sum= total_sum,
       mean_no= mean_no,
       overall_mean= overall_mean,
       logical_matrix= logical_matrix)
  return(list_num)
    
}


# The col_add was used instead of the matrix with sum in terms of renaming of variable

results<- analyze_matrix(col_add)

results

#To access the total sum, mean, overall mean and logical matrix from the list

results$total_sum

results$mean_no

results$overall_mean

results$logical_matrix




######################QUESTION 4

# To create a data frame for col_add that is used in place of matrix with sum as the variable name

df1<- as.data.frame(col_add)

# It is to rename each of the column in the data frame with var1, var2, var3, var4, var5

colnames(df1)<- c("var1", "var2", "var3", "var4", "var5","Rowsum")

df1

# To create a new column called highrowsum where it returns logical result after evaluating the row sum column in terms of being greater than 250

df1$HighRowSum<- df1$Rowsum > 250

df1




########################QUESTION 5

# To access rowsum column from the dataframe and calculating the mean 

mean_val<- mean(df1$Rowsum)

mean_val

# using the if-else statement to check if the mean of the Rowsum in df1 is greater than 300

higher_mean<- mean_val >300

# The conditional statement has been stored in higher mean for reusability


if (higher_mean){print("the mean value is greater than 300")
  
  } else {print("the mean value is less than 300 ")}