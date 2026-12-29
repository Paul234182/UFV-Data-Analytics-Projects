### Assignment
############################QUESTION 1


#Creating the student record using data.frame


student_data<- data.frame(studentid= c(1:120),
                          Gender= sample(c("M","F"), 120, TRUE),
                          Program= sample(c("Science","Art", "Business"), 120, TRUE),
                          Exam_score= rnorm(120, 75, 10),
                          GPA= runif(120,2.0, 4.0))
                          
#Displaying the first 6 rows with the use of head function

head(student_data,6)

############################QUESTION 2


# creating  a sequence from 10 to 200 with a step of 5

seq_col<- seq(10,200, by= 5)
seq_col

# to identify the number of values being contained in the variable name seq col

length(seq_col)

# then we use the rep function to repeat it until the no of rows is 120 correponding to the others

seq_col2<- rep(seq_col, length.out= 120)

# display te first six rows as well using the head function

head(seq_col2)

# display the no of values contained in the seq_col2 

length(seq_col2)

# Then creating a new column called the seq_col to warehouse all the series of numbers stored in seq_col2

student_data$seq_col<- seq_col2

#to display the first 6 rows of student_data
head(student_data)

# to display the first six rows of the last three columns

head(student_data[,c(4:6)])

##############################QUESTION 3

# the rep function repeats the sequence of  grade A,B,C for 40 times
rep_col<- rep(c("A", "B", "C"), times= 40)


head(rep_col)

student_data$repeat_col<- rep_col


head(student_data)

# display the first 6 rows of the last four columns

head(student_data[, c(4:7)])



###########################QUESTION 4

#We use the split function to categorize or group something by another thing like we are grouping the whole dataset by program

splitts<- split(student_data, student_data$Program)

print(splitts)

