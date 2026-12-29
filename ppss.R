#lecture one
my_list<- list(first_item= "Phone",
               second_item= "Laptop",
               Third_item= "headphone")
my_list
is.list(my_list)
#order of precedence
(3+5)*2-4**2/2

13:5
(5+5:25)
5:25

#Ex10.1
size_6<- 2:7
size_6
length(size_6)

#Ex10.2
set_no<- c(1:5)*5
set_no

divisible_no<- c(157:214)/7
divisible_no

#ex10.3
divisible_no2<- c(23:30)*7
divisible_no2

#ex10.4
add_no<- c(9:1)*3+10
add_no

#ex 10.1
2:7

(1:5)*5

(23:30)*7

(9:1)*3+10

#lecture 2
calculation<- sqrt(45)* 2/3
calculation
expos<- exp(1)/5
expos
natural_log<- 1-log(20)
natural_log
absolute_value<- abs(-15/8 *142/6)
absolute_value

follow_exp<- (sqrt(50)* 3/4)+(exp(2)/7) -log(30)+ abs(-25/10 * 200/9)
follow_exp

#rounding
options(digits = 5)
5/3

cal<- 12/9
#round to 2 decimal point
round(cal, digits = 2)
# round completely
round(cal)

# floor and trunc
floor(3.7)
floor(-2.3)
trunc(-2.3)
trunc(3.7)

#ex1.1
d<- sqrt((6.7**2)+(2.4**2) )
d
rounded_value<- round(d, digits = 3)
rounded_value

trunc(rounded_value)
ceiling(d)

# defining object
# exercise 2.1
Reference_int<- 10**-12
sound_int<- 10**-3
sound_level<- 10*log(sound_int/Reference_int,10)
sound_level

# letter sensitivity
y<- "Chika"
str(y)
class(y)
t<- 67
str(t)
class(t)
e<- 3.4
str(e)
w<- TRUE
str(w)
class(w)

#using the cat function
name<- "Chika"
stud_id<- 100043
program<- "Statistics"
gpa<- 3.50

infoss<- cat("\nStudent Information", "\n================", 
             "\nName:", name, 
             "\nStudent id: ", stud_id,
             "\nProgram:", program,
             "\nGPA: ", gpa, "\n================", sep= " ")
#vector
num_vec<- numeric(5)
num_vec

#empty vecto 
numeric_vector<- c(2,4,5,6,7)
numeric_vector
char_vector<- c("Chika", "Paul", "Peter")
char_vector
#vector()
vec_1<- vector("logical", 6)
vec_1
vec_2<- vector("numeric", 5)
vec_2

numeric_vector<- c(10,20,30,40,50,60)
numeric_vector
numeric_vector[2]
numeric_vector[c(3,5)]
numeric_vector[c(1:6)]
numeric_vector[c(1:5)]<- c(30,10,40,60,15)
numeric_vector

#logic vector
true_vector<- vector("logical", 4)
true_vector
true_vector[1:4]<- TRUE
true_vector
logi_vec<- vector("logical", 8)
logi_vec
logi_vec[c(1,3,5,7)]<- TRUE
logi_vec

#ex 7.2
logves<- vector("logical", 19)
logves
logves[1+3*(0:6)]<- TRUE
logves

#ex 7.1
logg<- vector("logical", 8)
logg
logg[1+2*(0:3)]<- TRUE
logg

#exclude element
set_num<- c(2,4,6,7,9,10)
set_num

#logical indexing
greater_no<- set_num[set_num> 6]
greater_no

# names
named_vector<- c(Chika= 40, Chidi= 20, Chisom= 30, Elvis= 25)
named_vector[c("Chika", "Chidi")]

use_vec<- vector("logical",5)
use_vec
use_vec[c(1,2,3,5)]<- TRUE
use_vec
use_vec[1+3*(0:1)]<- TRUE
use_vec

x<- c(2,3,4,5,6)
is.vector(x)

length(x)

#vector calculation
#mean
x<- c(2,3,4,5,6,7)
summary(x)
summary(x)["Max"]

#exer
num1<- 1800:2025
num1
total_no<- sum(num1[89:137])
total_no
quantile(num1)
q3<- quantile(num1, 0.75)
q3
q1<- quantile(num1, 0.25)
q1

solution<- mean(num1[18:47])- sqrt(q3)
solution

middle_value<- summary(num1)["Median"] > q1
middle_value

#ex 8.1
delivery<- c(42,35,51,47,35,60,42,38,51)
delivery
summary(delivery)[c("Min.","Max.", "Median")]

the_differ<- summary(delivery)["Max."]- summary(delivery)["Min."]
the_differ

length(delivery)

on_time<-delivery<= 45
on_time
table(on_time)

on_time<- delivery[delivery<= 45]== TRUE
on_time
table(on_time)
