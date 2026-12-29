### Chapter 2 - Factorial Experimental Design Analysis

#---------------------
# Read csv file into R
#---------------------
popcorn <- read.csv("Q:/Math & Stat/LHuang/STAT271/Data Sets/Popcorn.csv")
head(popcorn)
str(popcorn)

attach(popcorn)



#-----------------------------------
#---------- Two-Way ANOVA ----------
#-----------------------------------


#---------------------------------------------------------
# Create individual value plots of all factor-level groups
#---------------------------------------------------------
#install.packages("lattice")
library(lattice)

Time1 <- as.factor(Time)
xyplot(PopRate ~ factor(Brand):Time1:factor(Microwave))



#----------------------------------
# Scatter plot with multiple groups
#----------------------------------
#install.packages("ggplot2")
library(ggplot2)

ggplot(popcorn, aes(x=factor(Time), y=PopRate, shape=factor(Time), color=factor(Time))) +
geom_point() +
facet_wrap(~Brand) +
labs( title = "Individual Value Plot of PopRate",
      x = "Time"
     ) +
theme(plot.title = element_text(hjust = 0.5)) # center plot title



#------------------------------
# Box plot with multiple groups
#------------------------------
#install.packages("ggpubr")
library(ggpubr)

ggboxplot(popcorn, x="Time", y="PopRate", color="Time") +
facet_wrap(~Brand) +
labs( title = "Box Plot of PopRate",
      x = "Time"
     ) +
theme(plot.title = element_text(hjust = 0.5))



#----------------------------------------
# Compute descriptive statistics by group
#----------------------------------------
mean(PopRate[Brand=="Fastco"])
mean(PopRate[Brand=="Pop Secret"])
mean(PopRate[Time==105])
mean(PopRate[Time==135])
mean(PopRate)

mean(PopRate[(Brand=="Fastco") & (Time==105)])
mean(PopRate[(Brand=="Fastco") & (Time==135)])
mean(PopRate[(Brand=="Pop Secret") & (Time==105)])
mean(PopRate[(Brand=="Pop Secret") & (Time==135)])




#--------------------------------------
# Two-way ANOVA with interaction effect
#--------------------------------------
# The following two calls are equivalent
anova2 <- aov(PopRate ~ Brand + factor(Time) + Brand * factor(Time), data = popcorn)

# the same as

anova2 <- aov(PopRate ~ Brand * factor(Time), data = popcorn)
summary(anova2)

#Brand: p-value = 0.720 > 0.05, we fail to reject H0, there is no significant evidence to conclude u_Fasto differs from u_PopSecret.
#Time: p-value = 0.012 < 0.05, we reject H0, there is significant evidence to conclude u_105 differs from u_135.
#Brand*time: p-value = 0.041 < 0.05, we reject H0, the Brand affects how Time affects the PopRate.



#------------------
# Mean effect plots
#------------------
#install.packages("gplots")
library(gplots) # first download and install �gplots� package, then activate it with a library command 

plotmeans(PopRate ~ Brand, xlab="Brand", ylab="PopRate", main="Main Effect Plot for Brand")
plotmeans(PopRate ~ Time, xlab="Time", ylab="PopRate", main="Main Effect Plot for Cooking Time")



#---------------------------------------------------------------------------------
# The Levene's test for equality of variances is in the additional "car" package
#---------------------------------------------------------------------------------
#install.packages("car")
library(car)

leveneTest(anova2)

#p-value = 0.9638 > 0.05, which indicates the variances are equal.



#--------------------------------
# Compute some summary statistics
#--------------------------------
library(dplyr)

group_by(popcorn, Brand, Time) %>%
  summarise(
    count = n(),
    mean = mean(PopRate, na.rm = TRUE),
    sd = sd(PopRate, na.rm = TRUE)
  )



#OR using "tapply" function
tapply(PopRate, factor(Brand):Time1, sd)

#To find the maximum and minimum standard deviations
max(tapply(PopRate, factor(Brand):Time1, sd))
min(tapply(PopRate, factor(Brand):Time1, sd))

sd.max <- max(tapply(PopRate, factor(Brand):Time1, sd))
sd.min <- min(tapply(PopRate, factor(Brand):Time1, sd))
sd.max/sd.min  # informal check: max(s)/min(s) = 1.339 < 2, it is appropriate to assume equal variances.





#-----------------------------------------------------------------------------
# The residuals versus fits plot is used to check the homogeneity of variances
#-----------------------------------------------------------------------------
plot(anova2, 1) # 1 indicates showing the first plot



#-------------------------
# Two-way interaction plot
#-------------------------
interaction.plot(x.factor = Time, trace.factor = Brand, 
                 response = PopRate, fun = mean, 
                 type = "b", legend = TRUE,
                 pch=c(1,19), col = c(2, 4), 
                 xlab = "Time", ylab="PopRate", main="Interaction plot")

#Two lines cross, which indicates a possible interaction between Time and Brand.



#-----------------------------------
Produce a histogram of the residuals
#-----------------------------------
res <- anova2$residuals
hist(res, main="Histogram of residuals", xlab="Residuals")

#The histogram is fairly symmetric and mound shaped, 
#so the normal population assumption for the random error terms is reasonable.


#--------------------------------
# Normality plot of the residuals
#--------------------------------
plot(anova2, 2) # 2 indicates showing the second plot

#The residuals follow a fairly straight line in the normal probability plot,
#so the normal population assumption for the random error terms is reasonable.



#------------------------------------
# Tukey multiple pairwise-comparisons
#------------------------------------
TukeyHSD(anova2)

TukeyHSD(anova2, which = "Brand") # specify the factor Brand
TukeyHSD(anova2, which = "factor(Time)") # specify the factor Time

#The Brand effect is not significant (p-value=0.7203521).
#The Time effect is statistically significant (p-value=0.0119992).
#The effect of Time on the PopRate appears to be significantly influenced by the Brand,
#so Brand does have an effect through its interaction effect with Time (p-value=0.0100668).
 


#---------------------------------------------------------
#-------- Three-way ANOVA with interaction effect --------
#---------------------------------------------------------
anova3 <- aov(PopRate ~ Brand * factor(Time) * Microwave, data = popcorn)
summary(anova3)

#Leave conclusion for students.



#--------------------------------
# Compute some summary statistics
#--------------------------------
#library(dplyr)
out <- group_by(popcorn, Brand, Time, Microwave) %>%
  summarise(
    count = n(),
    mean = mean(PopRate, na.rm = TRUE),
    sd = sd(PopRate, na.rm = TRUE)
  )
max(out$sd)/min(out$sd)

#max(S_ij) / min(S_ij) = 1.682 < 2, it is appropriate to assume equal variances.



#--------------------------------------------
# The Levene's test for equality of variances
#--------------------------------------------
#library(car)
leveneTest(anova3)



#------------------
# Mean effect plots
#------------------
#library(gplots) 
plotmeans(PopRate ~ Brand, xlab="Brand", ylab="PopRate", main="Main effect Plot")
plotmeans(PopRate ~ Time, xlab="Time", ylab="PopRate", main="Main effect Plot")
plotmeans(PopRate ~ Microwave, xlab="Microwave", ylab="PopRate", main="Main effect Plot")



#------------------
# Interaction plots
#------------------
interaction.plot(x.factor = Time, trace.factor = Brand, 
                 response = PopRate, fun = mean, 
                 type = "b", legend = TRUE,
                 pch=c(1,19), col = c(2, 4), 
                 xlab = "Time", ylab="PopRate", main="Interaction plot for Time and Brand")

interaction.plot(x.factor = Microwave, trace.factor = Brand, 
                 response = PopRate, fun = mean, 
                 type = "b", legend = TRUE,
                 pch=c(1,19), col = c(2, 4), 
                 xlab = "Microwave", ylab="PopRate", main="Interaction plot for Microwave and Brand")

interaction.plot(x.factor = Microwave, trace.factor = Time, 
                 response = PopRate, fun = mean, 
                 type = "b", legend = TRUE,
                 pch=c(1,19), col = c(2, 4), 
                 xlab = "Microwave", ylab="PopRate", main="Interaction plot for Microwave and Time")



#-----------------------------------
# Produce a histogram of the residuals
#-----------------------------------
res3 <- anova3$residuals
hist(res3, main="Histogram of residuals", xlab="Residuals")


#--------------------------------
# Normality plot of the residuals
#--------------------------------
plot(anova3, 2)



#------------------------------------
# Tukey multiple pairwise-comparisons
#------------------------------------
TukeyHSD(anova3)




#-------------------------------------------------------------
#----- Students Practice: Analyzing the PaperTowels Data -----
#-------------------------------------------------------------
# Variable Dictionary:
# Brand: The brand of the paper towel
# Water: The number of drops of water added to the center of the paper towel
# Strength: The weight in grams added to the paper towel before it tore

#Conduct an analysis on the square-root transformed Strength to test for differences between Brands, Water levels, and interactions. 

#Use the ANOVA F test to conduct three hypothese tests (including null & alternative hypothese statements, the test statistic value, p-value, decision and conclusion) 
#as well as appropriate graphs (including mean effect plot, interaction plot) to state your conclusions. 
#Check the model assumptions. 
#If the interaction effect is significant, then perform the multiple pairwise-comparisons to see which factor-level shows the significant difference in the square-root transformed strength.









