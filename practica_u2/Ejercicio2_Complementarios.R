# Ejercicio 2
library(readxl)
flota <- read_excel("flota.xlsx")

names(flota)
head(flota)

# a) Medias y desviaciones típicas descriptivas
X <- flota$Distancia
Y <- flota$Consumo

mean(X); mean(Y)

sd_X <- sqrt(mean((X - mean(X))^2))
sd_Y <- sqrt(mean((Y - mean(Y))^2))
sd_X; sd_Y

# b) Covarianza descriptiva y correlación de Pearson
cov_xy <- mean((X - mean(X)) * (Y - mean(Y)))
r_xy <- cor(X, Y)
cov_xy; r_xy

# c) Diagrama de dispersión
plot(
  X, Y, pch = 19, col = "blue",
  main = paste("Dispersión Distancia vs Consumo (r", round(r_xy, 3), ")"),
  xlab = "Distancia recorrida (km)",
  ylab = "Consumo de combustible (L)"
)
grid()

# d) ¿Demuestra un valor de correlación muy elevado (rXY > 0,90) que la distancia recorrida es la única causa del consumo de combustible?
## No, ya que correlación no implica causalidad. Aunque la distancia influya mucho, existen otros factores que también afectan al consumo.

# e) Genera en un mismo gráfico los diagramas de caja comparativos del consumo de combustible para cada tipo de motorización.
boxplot(
  Consumo ~ Motor, data = flota,
  col = c("lightblue", "lightgreen", "coral"),
  main = "Consumo según tipo de motorización",
  xlab =  "Motorización", ylab = "Consumo (L)"
)