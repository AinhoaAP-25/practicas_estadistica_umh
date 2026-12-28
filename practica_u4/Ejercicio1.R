# Ejercicio 1
library(TeachingDemos)

# a) Introducir los datos y calcular estadísticos descriptivos
oxigeno <- c(7.8, 8.4, 7.1, 8.9, 7.5, 8.2, 7.9, 8.6, 7.3, 8.3)

n <- length(oxigeno)
media_ox <- mean(oxigeno)
var_sn <- mean((oxigeno - media_ox)^2)
var_sn1 <- var(oxigeno)
sd_sn1 <- sd(oxigeno)

media_ox; var_sn; var_sn1; sd_sn1

# b) Intervalos de confianza al 95%
ic_media <- t.test(oxigeno, conf.level = 0.95)
ic_media$conf.int

ic_var <- sigma.test(oxigeno, conf.level = 0.95)
ic_var$conf.int

sqrt(ic_var$conf.int)

# c) Contraste de hipótesis para la media (alpha = 0.05)
t.test(oxigeno, mu = 7.5, alternative = "greater")

# d) Contraste de hipótesis para la varianza (alpha = 0.05)
sigma.test(oxigeno, sigmasq = 0.50, alternative = "greater")