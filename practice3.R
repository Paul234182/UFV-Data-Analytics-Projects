# chapter four
A<- matrix(1:5, ncol = 4)
A<- matrix(1:6, ncol= 3)
A
B<- matrix(1:6, nrow= 3 )
C<- matrix(6:1, nrow=3)
C
B-C

2*B
# matrix Mulplication
set_mulplied<- B %*% t(C)
set_mulplied

# determinant
set_no<- c(2,5,6,7,4,9, 8, 19, 16)

det(matrix(set_no, nrow= 3))

# inverse
set_nums<- c(23, 56, 68, 76)
H<- matrix(set_nums, nrow= 2)
solve(H)

# logical operator
Num1<- 7
Num2<- 9

result1<- (Num1 > 4) & (Num2 > 8)
cat("(Num1 > 4) & (Numa2 > 8)", result1, "\n")

result2<- xor(Num1==7, Num2==9)
cat("xor(Num1==7, Num2==9)", result2, "\n")

# creating a dataframe
Names<- c("Chika", "Peter", "Chidi", "Samuel")
Age<- c(23,34,56,24)
grade<- c("A", "B", "C", "D")
student_list<- data.frame(Names, Age, grade)
student_list
# to access any value using the $
student_list$Names
student_list[, 1]

student_list$Names[1]

# execrise 4.1
Favorite_col<- c("Green", "Blue", "Red", "Orange")
student_list<- cbind(student_list, Favorite_col)
student_list

# subsetting 
subset_olderstudent<- student_list[student_list$Age > 26,]
subset_olderstudent

subset_cols<- student_list[, c("grade", "Favorite_col")]
subset_cols

# lists
set_list<- list(Num= c(23,38, 39, 40, 59),
                Names= c("Peter", "Paul", "Manjoot"),
                cust_info= data.frame(Cust_id= c(10023,10038, 20013,293647),
                                      Cust_product= c("Laptop", "Phones", "Shoes", "Slippers"),
                                      Cust_age= c(26, 38, 45, 58))
                )
set_list
new_colors<- c("White", "Black", "Green", "Blue")
new_colors

set_list$Colors<- new_colors
set_list
cust_loc<- data.frame(location= c("Canada", "Japan", "China", "Korea"))
cust_loc

set_list$cust_info[4,]<- rbind(set_list$cust_info[4,], cust_loc)
