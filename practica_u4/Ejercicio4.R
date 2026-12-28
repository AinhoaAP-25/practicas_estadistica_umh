# Ejercicio 4
data(mtcars)

# a) Diagrama de cajas comparativo
boxplot(
  mpg ~ am, data = mtcars,
  names = c("Automático (0)", "Manual (1)"),
  col = c("lightblue", "lightcoral"),
  main = "Consumo según tipo de transmisión (mtcars)",
  xlab = "Tipo de transmisión",
  ylab = "Millas por galón (mpg)"
)

# b) Contraste de igualdad de varianzas
var.test(mpg ~ am, data = mtcars)

# c) Intervalo de confianza al 95% y contraste de diferencia de medias
t.test(mpg ~ am, data = mtcars, var.equal = TRUE, conf.level = 0.95)