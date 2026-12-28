# Ejercicio 2

# a) Diseño muestral y variable adecuada
## D = X - Y = Antes - Después

# b) Introducir datos y calcular estadísticos descriptivos de D
antes   <- c(142, 138, 150, 145, 136, 148, 140, 152, 144, 139)
despues <- c(135, 134, 141, 140, 132, 139, 136, 143, 138, 136)

d <- antes - despues
d

mean(d)  
var(d)   
sd(d)

# c) Intervalo de confianza al 95% para la reducción media
t.test(d, conf.level = 0.95)

# d) Contraste de hipótesis (alpha = 0.05)
t.test(antes, despues, paired = TRUE, alternative = "greater", conf.level = 0.95)