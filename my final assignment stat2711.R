#extracting the dataset
Turtle<- read.csv("C:/Users/HP/OneDrive - University of the Fraser Valley/Desktop/Turtle/turtles.csv")
head(Turtle)
attach(Turtle)
summary(length)
summary(width)
summary(height)

pairs(Turtle[,2:4])

#correlation matrix
corr1<- cor(cbind(length,width, height))
corr1

#standardized

z1<- scale(length)
z2<- scale(width)
z3<- scale(height)
corr2<- cor(cbind(z1,z2,z3))
corr2

plot(z1,z2,z3)

pc.turtles<- princomp(cbind(z1,z2,z3), cor= TRUE)
pc.turtles
summary(pc.turtles)

#eigen value
eig_value<- eigen(corr2)$values
eig_value

#eigen vector
eig_vector<- eigen(corr2)$vectors
eig_vector

PC<- cbind(z1,z2,z3)%*%eigen(corr2)$vectors
head(PC,3)
summary(pc.turtles)

head(pc.turtles$score,3)
PC1<- PC[,1]
PC2<- PC[,2]
install.packages("scatterplot3d")
library(scatterplot3d)

install.packages("scatterplot3d")
library(scatterplot3d)
scatterplot3d(PC1,PC2, xlab= "PC1", ylab= "PC2", main= "two principal components", angle=105)

plot(PC1, PC2,
     asp=1,
     xlab="PC1",
     ylab="PC2",
     main="Scatterplot of PC1 versus PC2")
coor.both<- cor(PC1,PC2)
coor.both

eig_value[1]/sum(eig_value)
eig_value[1] + eig_value[2]/sum(eig_value)
(eig_value[1] + eig_value[2])/sum(eig_value)

#loading plot
head(eig_vector)
loading1<- eig_vector[, 1]
eig_vector[,1][1]
loading2<- eig_vector[, 2]
plot(loading1,loading2, xlab= "PC1", ylab= "PC2", xlim= c(-2,2), ylim= c(-2,2), main= "The loading plot between PC1 and PC2", pch= 15)
lines(c(0, loading1[1]), c(0, loading2[1]), lty= 1, col= "red", lwd= 2)
lines(c(0, loading1[2]), c(0, loading2[2]), lty=2, col= "green", lwd= 2)
lines(c(0, loading1[3]), c(0, loading2[3]), lty=3, col= "blue", lwd=2)
legend("topright",
       c("Length","Width","Height"),
       lty=1:3,
       col=c("red", "green", "blue"),
       lwd=2)

#scree plot
screeplot(pc.turtles, type= "l", main= "Scree plot of turtle data")
par(mfrow= c(1,2))
