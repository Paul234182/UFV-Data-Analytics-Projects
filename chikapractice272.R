# new practice
plot(0:10, 0:10,xlab= "Width", ylab= "Height",main= "Public Park Layout")
grid()
rect(xleft= 2, ybottom= 2, xright= 4, ytop=4, col= "yellow", border= "black")
text(3,3,cex=1, col= "black", labels= "Playground")

rect(xleft= 6, ybottom= 5, xright= 8, ytop=6.5, col= "orange", border= "black")
text(7,6,col= "black", cex= 1, labels= "Picnic Area")

rect(xleft= 5, ybottom= 2, xright= 8, ytop=4, col= "green", border= "black")
text(6,3,col= "black", cex= 1, labels= "Walking Trails")

rect(xleft= 1, ybottom= 6, xright= 3, ytop=8, col= "lightblue", border= "black")
text(2,7,col= "black", cex= 1, labels= "Water Bodies")

legend("topright", legend= c("Playground", "Picnic Area", "Walking Trails", "Water Bodies"), fill= c("yellow", "orange", "green", "lightblue"), border= "black",  bty= "n")

plot(0:10, 0:10, xlab= "x value", ylab= "y value", main= "Example of locator()", type= "n")
locator(n=5, type= "p", col= "red", pch= 15)

plot(1:10, 1:10, type= "n", main= "Demonstration of points")
points(3,8, pch= 18, col= "lightblue", cex= 3)
points(2,7, pch= 16, col= "green", cex= 1.8)

plot(1:10, 1:10, xlab= "x values", ylab= "y value")
title(main= "The main title")

plot(1:10, 1:10, main= "Segment plot", type= "n")
segments(x0= 4, y0= 8, x1= 9, y1= 3, col= "red", lty= 2, lwd= 3)
segments(x0= 2, y0= 3, x1= 7, y1= 8, col= "darkblue", lty= 1, lwd= 2)

#polygon
x<- c(3,6,5,10,9)
y<- c(4,8,9,3,5)

plot(1:15, 1:15, main= "Polygon examples", xlab= "x values", ylab= "y values", type= "n")
polygon(x,y,density= 20, angle= 45, border= "black", col= "red", lty= 2, lwd= 3)
