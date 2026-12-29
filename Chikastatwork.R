#Assignment
install.packages("survival")
library(survival)

#reading the dataset
graduates<- read.csv("C:/Users/HP/OneDrive - University of the Fraser Valley/Desktop/graduates/Graduation.csv")
head(graduates)
summary(graduates)
Km.model<- survfit(Surv(Years,Censor)~ Gender, data= graduates)
summary(Km.model)

#converting gender into factors with levels Male and Female
factor.gender<- factor(graduates$Gender)
plot(Km.model, lty= 1:length(factor.gender), conf.int= FALSE, col= c("red", "blue"),lwd= c(2,3),
xlab= "years", ylab= "Survival probality", main= "Kaplian Meier estimate by gender")
legend("topright", c(levels(factor(graduates$Gender))), col= c("red", "blue"),lty= 1:length(factor.gender))

#conducting the log rank test
survdiff(Surv(Years, Censor)~ Gender, data= graduates)

lr$chisq

pchisq(lr$chisq, 1, lower.tail= FALSE)
# to get the median graduation time
print(Km.model)

#to get the restricted mean graduation time because some of the observation is censored

print(Km.model,print.rmean= TRUE,rmean= "individual") 

#to extract the confident interval at 95%
summary(Km.model,4)

#using the quantile to get the 40% and 50% of the both gender expected to graduate
quantile(Km.model, prob= c(0.40,0.50))
# Time by which at least 40% of males have graduated
quantile(Km.Maless, probs = 0.40)

# Time by which at least 50% of females have graduated
quantile(Km.femaless, probs = 0.50)

#harzard rate
#to extract the Male only
Km.Male<- graduates[graduates$Gender== "Male", ]

Km.Maless<- survfit(Surv(Years, Censor)~ 1, data= Km.Male)
summary(Km.Maless)

#to extract the female only

Km.female<- graduates[graduates$Gender== "Female",]
Km.female
Km.femaless<- survfit(Surv(Years,Censor)~1, data= Km.female)

#estimate hazard function or rate 
plot.hazz<- function(x, plot= TRUE){
ti<- summary(x)$time
di<- summary(x)$n.event
ni<- summary(x)$n.risk

est.haz<- 1:(length(ti))
for (i in 1:(length(ti)-1))
est.haz[i]<- di[i]/(ni[i]*(ti[i+1]-ti[i]))
est.haz[length(ti)]<- NA

if(plot== TRUE){
plot(ti, est.haz, type= "s", xlab= "time", ylab= "Hazard Rate", main=expression(paste(hat(h), (t)[x])))
}
return (list(est.haz= est.haz, time= ti))
}
par(mfrow= c(2,2))
par(mar = c(4, 4, 2, 1))# it is being used because the female margin was really much
plot.hazz(Km.model)
plot.hazz(Km.Maless)
plot.hazz(Km.femaless)
plot.hazz(Km.model,plot=FALSE)

# the cummulative hazard function or the Nelson-Aalen Estimator

Hi<- Km.Maless$n.event/Km.Maless$n.risk
h.es<- cumsum(Hi)
plot(Km.Maless$time, h.es, type= "S", xlab= "Years", ylab= "Cummulative hazard",main= "Nelson Cummulative Harzard:Male")



