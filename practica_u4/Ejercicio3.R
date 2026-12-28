# Ejercicio 3

# a) Introducir datos y calcular media y cuasivarianza
fert_A <- c(42, 45, 40, 44, 43, 41, 43)
fert_B <- c(47, 50, 46, 49, 48, 44, 47)

mean(fert_A); var(fert_A)
mean(fert_B); var(fert_B)

# b) ontraste de igualdad de varianzas
var.test(fert_A, fert_B)

# c) IC al 95% para la diferencia de rendimientos medios
t.test(fert_B, fert_A, var.equal = TRUE, conf.level = 0.95)$conf.int
t.test(fert_B, fert_A, var.equal = FALSE, conf.level = 0.95)$conf.int

# d) Contraste unilateral
t.test(fert_B, fert_A, var.equal = TRUE, alternative = "greater", conf.level = 0.95)