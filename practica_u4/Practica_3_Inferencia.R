# ==============================================================================
# PRÁCTICA 3: INFERENCIA ESTADÍSTICA
# Asignatura: Estadística
# Titulación: Grado en Ingeniería Informática
# Universidad Miguel Hernández de Elche (UMH) - Curso 2026/2027
# ==============================================================================

library(TeachingDemos)

# ==============================================================================
# BLOQUE 1: SIMULACIONES
# ==============================================================================
# Objetivo: Demostrar empíricamente mediante simulación Monte Carlo por qué la 
# varianza muestral s_n^2 es un estimador sesgado y por qué la cuasivarianza 
# muestral s_{n-1}^2 corrige exactamente dicho sesgo.
# ==============================================================================

set.seed(8812)


# ------------------------------------------------------------------------------
# 1.1 Simulación de Intervalos de Confianza
# Enunciado: Partiendo de una población Normal con media mu = 50 y desviación
# típica sigma = 10, generamos 100 muestras aleatorias de tamaño n = 16 y
# comprobamos visualmente cuántos IC al 95% contienen al verdadero valor mu.
# ------------------------------------------------------------------------------
ci.examp(mean.sim = 50, sd = 10, n = 16, reps = 100, conf.level = 0.95, method = "z")
ci.examp(mean.sim = 50, sd = 10, n = 16, reps = 100, conf.level = 0.95, method = "t")


# ------------------------------------------------------------------------------
# 1.2 Simulación Monte Carlo: Sesgo y ECM de la varianza muestral
# Enunciado: Simulamos B = 5000 muestras de tamaño n = 10 de una N(100, 15).
# Comparamos s_n^2 (dividiendo por n) frente a la cuasivarianza s_{n-1}^2
# (dividiendo por n-1) para analizar su sesgo, ECM y distribución teórica.
# ------------------------------------------------------------------------------
# Parámetros poblacionales conocidos
mu_pob    <- 100
sigma_pob <- 15
var_pob   <- sigma_pob^2  # 225
tamaño_n  <- 10           # Tamaño muestral de cada m.a.s
B_rep     <- 5000         # Número de m.a.s

# Función para calcular la varianza muestral s_n^2 (dividida por n)
var_muestral_sn <- function(x) {
  n <- length(x)
  return(sum((x - mean(x))^2) / n)
}

# Inicialización de vectores para almacenar estimaciones en cada réplica
estim_sn    <- numeric(B_rep)
estim_sn1 <- numeric(B_rep)

for (b in 1:B_rep) {
  muestra <- rnorm(tamaño_n, mean = mu_pob, sd = sigma_pob)
  estim_sn[b]    <- var_muestral_sn(muestra)
  estim_sn1[b] <- var(muestra)
}

# Promedios empíricos
E_sn    <- mean(estim_sn)
sesgo_sn <- E_sn - var_pob
E_sn; sesgo_sn 

E_sn1 <- mean(estim_sn1)
sesgo_sn1 <- E_sn1 - var_pob
E_sn1; sesgo_sn1

# Error Cuadrático Medio
mse_sn    <- mean((estim_sn - var_pob)^2)
mse_sn1 <- mean((estim_sn1 - var_pob)^2)

mse_sn
mse_sn1

# Distribución teórica
x_grid        <- seq(50, 450, length.out = 500)
gl_var        <- tamaño_n - 1
dens_teor_sn1 <- (gl_var / var_pob) * dchisq(x_grid * (gl_var / var_pob), df = gl_var)
dens_teor_sn  <- (tamaño_n / var_pob) * dchisq(x_grid * (tamaño_n / var_pob), df = gl_var)

# Gráfico comparativo de densidades empíricas y teóricas
plot(density(estim_sn), col = "darkred", lwd = 2.5, lty = 1,
     main = expression("Distribución en el muestreo de " * s[n-1]^2 * " y " * s[n]^2),
     xlab = "Valores",
     ylab = "Densidad",
     xlim = c(50, 450),
     ylim = c(0, 0.0052))
lines(density(estim_sn1), col = "darkgreen", lwd = 2.5, lty = 1)
lines(x_grid, dens_teor_sn, col = "red", lwd = 2, lty = 3)
lines(x_grid, dens_teor_sn1, col = "green", lwd = 2, lty = 3)
abline(v = var_pob, col = "black", lwd = 2, lty = 3)
abline(v = E_sn, col = "darkred", lwd = 1.5, lty = 1)
abline(v = E_sn1, col = "darkgreen", lwd = 1.5, lty = 1)
legend("topright",
       legend = as.expression(list(
         bquote(s[n-1]^2 ~ "empírica (Media = " * .(round(E_sn1, 1)) * ")"),
         bquote(s[n-1]^2 ~ "teórica (" * chi[n-1]^2 * " escalada)"),
         bquote(s[n]^2 ~ "empírica (Media = " * .(round(E_sn, 1)) * ")"),
         bquote(s[n]^2 ~ "teórica (" * chi[n-1]^2 * " escalada)"),
         bquote(sigma^2 == .(var_pob))
       )),
       col = c("darkgreen", "green", "darkred", "red", "black"),
       lwd = c(2.5, 2, 2.5, 2, 2), lty = c(1, 3, 1, 3, 3), bty = "n", cex = 0.8)


# ------------------------------------------------------------------------------
# 1.3 Simulación Monte Carlo: Sesgo y ECM de la media muestral
# Enunciado: Con las mismas B = 5000 muestras de tamaño n = 10 de una N(100, 15),
# comparamos la media muestral X_barra frente a un estimador alternativo basado
# solo en dos observaciones, mu_ext = (X_1 + X_n)/2, para ilustrar los conceptos
# de insesgadez, varianza, ECM y eficiencia relativa.
# ------------------------------------------------------------------------------
estim_xbar <- numeric(B_rep)
estim_ext  <- numeric(B_rep)

for (b in 1:B_rep) {
  muestra <- rnorm(tamaño_n, mean = mu_pob, sd = sigma_pob)
  estim_xbar[b] <- mean(muestra)
  estim_ext[b]  <- (muestra[1] + muestra[tamaño_n]) / 2
}

# Promedios empíricos y sesgo
E_xbar     <- mean(estim_xbar)
sesgo_xbar <- E_xbar - mu_pob
E_ext      <- mean(estim_ext)
sesgo_ext  <- E_ext - mu_pob

E_xbar; sesgo_xbar
E_ext;  sesgo_ext

# Varianza y Error Cuadrático Medio (empírico vs teórico: sigma^2 / n = 22.5)
mse_xbar <- mean((estim_xbar - mu_pob)^2)
mse_ext  <- mean((estim_ext  - mu_pob)^2)
mse_teor_xbar <- sigma_pob^2 / tamaño_n

mse_xbar; mse_teor_xbar
mse_ext

# Distribución teórica de la media muestral: N(mu, sigma / sqrt(n))
x_grid_mu <- seq(60, 140, length.out = 500)
dens_teor_mu <- dnorm(x_grid_mu, mean = mu_pob, sd = sigma_pob / sqrt(tamaño_n))

# Gráfico comparativo
plot(density(estim_xbar), col = "darkgreen", lwd = 2.5,
     main = expression("Distribución en el muestreo de " * bar(X) * " y " * (X[1] + X[n])/2),
     xlab = "Valores", ylab = "Densidad",
     xlim = c(60, 140), ylim = c(0, 0.095))
lines(density(estim_ext), col = "darkred", lwd = 2.5)
lines(x_grid_mu, dens_teor_mu, col = "green", lwd = 2, lty = 3)
abline(v = mu_pob, col = "black", lwd = 2, lty = 3)
legend("topright",
       legend = as.expression(list(
         bquote(bar(X) ~ "empírica (ECM = " * .(round(mse_xbar, 1)) * ")"),
         bquote(bar(X) ~ "teórica N(100, " * .(round(sigma_pob/sqrt(tamaño_n), 2)) * ")"),
         bquote((X[1] + X[n])/2 ~ "(ECM = " * .(round(mse_ext, 1)) * ")"),
         bquote(mu == .(mu_pob))
       )),
       col = c("darkgreen", "green", "darkred", "black"),
       lwd = c(2.5, 2, 2.5, 2), lty = c(1, 3, 1, 3), bty = "n", cex = 0.8)


# ==============================================================================
# BLOQUE 2: INFERENCIA PARA UNA POBLACIÓN (IC Y CONTRASTES DE HIPÓTESIS)
# ==============================================================================

# ------------------------------------------------------------------------------
# 2.1 Media poblacional mu con varianza sigma conocida
# Enunciado: Una máquina envasadora de café opera con desviación típica
# conocida sigma = 12 g. En una muestra de n = 36 paquetes se observa una media
# muestral de 496.2 g. Calcula el intervalo de confianza al 95% para la media.
# ------------------------------------------------------------------------------
x_bar_cafe <- 496.2
sigma_cafe <- 12
n_cafe     <- 36
conf_cafe  <- 0.95
alpha <- 0.05


lim_inf <- x_bar_cafe - qnorm(1-alpha/2) * sigma_cafe/sqrt(n_cafe)
lim_sup <- x_bar_cafe + qnorm(1-alpha/2) * sigma_cafe/sqrt(n_cafe)

c(lim_inf, lim_sup)
amplitud_IC <- lim_sup - lim_inf
amplitud_IC


# ------------------------------------------------------------------------------
# 2.2 Media poblacional mu con varianza desconocida (Test t de Student)
# Enunciado: Se mide la latencia (en ms) de n = 8 peticiones concurrentes a un
# microservicio en la nube. Calcula el IC al 95% para la latencia media y
# contrasta si el microservicio supera el límite SLA de 45 ms (alpha = 0.05).
# ------------------------------------------------------------------------------
latencias <- c(45, 52, 48, 42, 55, 46, 50, 46)

# Cálculo manual del IC al 95%:
alpha <- 0.05
n_lat     <- length(latencias)
x_bar_lat <- mean(latencias)
s_lat     <- sd(latencias)      
t_crit    <- qt(1-alpha/2, df = n_lat - 1)
ic_manual_lat <- c(x_bar_lat - t_crit * s_lat / sqrt(n_lat), x_bar_lat + t_crit * s_lat / sqrt(n_lat))
ic_manual_lat

# Cálculo con función de R (IC bilateral al 95%)
t.test(latencias, conf.level = 0.95)

# Contraste bilateral para la media (H0: mu = 45 vs H1: mu /= 45)
test_latencia <- t.test(latencias, mu = 45, alternative = "two.sided")
test_latencia

# Contraste unilateral para la media (H0: mu <= 45 vs H1: mu > 45)
test_latencia <- t.test(latencias, mu = 45, alternative = "greater")
test_latencia

# Contraste unilateral para la media (H0: mu => 45 vs H1: mu < 45)
test_latencia <- t.test(latencias, mu = 45, alternative = "less")
test_latencia


# ------------------------------------------------------------------------------
# 2.3 Varianza poblacional sigma^2 y desviación típica sigma (Chi-cuadrado)
# Enunciado: Con las mismas 8 latencias del microservicio, obtén el IC al 95%
# para la varianza y desviación típica, y contrasta si la variabilidad supera
# el umbral tolerado de sigma^2 = 10 ms^2 (H1: sigma^2 > 10, alpha = 0.05).
# ------------------------------------------------------------------------------
var_test_lat <- sigma.test(latencias) # IC para la varianza
var_test_lat 
sqrt(var_test_lat$conf.int)           # IC para la desv. típica

# Contraste unilateral para la varianza (H0: sigma^2 <= 10 vs H1: sigma^2 > 10)
sigma.test(latencias, sigmasq = 10, alternative = "greater")


# ------------------------------------------------------------------------------
# 2.4 Proporción poblacional p (Aproximación Normal)
# Enunciado: En una auditoría logística se revisan n = 200 envíos y se detectan
# x = 34 paquetes con demora. Obtén el IC al 90% para la proporción de demoras.
# ------------------------------------------------------------------------------
n_envios <- 200
x_demoras <- 34
p_hat <- x_demoras / n_envios

res_prop <- prop.test(x_demoras, n_envios, conf.level = 0.90, correct = FALSE)
res_prop





# ==============================================================================
# BLOQUE 3: INFERENCIA PARA DOS POBLACIONES (IC Y CONTRASTES DE HIPÓTESIS)
# ==============================================================================

# ------------------------------------------------------------------------------
# 3.1 Muestras pareadas (Dependientes): Eficacia de una dieta
# Enunciado: Se registra el peso (en kg) de 10 pacientes antes y después 
# de seguir una dieta durante 3 meses. Calcula el IC al 95% para la pérdida
# media de peso y contrasta si la dieta produce un cambio significativo.
# ------------------------------------------------------------------------------
set.seed(10)
alpha <- 0.05
x <- round(rnorm(10, mean = 80, sd = 5), 2)  # Peso antes de la dieta (kg)
y <- round(rnorm(10, mean = 75, sd = 5), 2)  # Peso tras 3 meses (kg)
d <- x - y                                   # Vector de diferencias

# Estadísticos descriptivos de la diferencia
mean(d); var(d); sd(d)
qt(1-alpha/2, df = 9)

# IC al 95% y Contraste de hipótesis bilateral (H0: mu_d = 0 vs H1: mu_d != 0)
res_pareadas <- t.test(x, y, paired = TRUE)
res_pareadas

# Comprobación de equivalencia: reducir pares a diferencias d_i es idéntico
t.test(d, conf.level = 0.95)


# ------------------------------------------------------------------------------
# 3.2 Muestras independientes: Servidor A vs Servidor B
# Enunciado: Se compara el tiempo de respuesta (en s) de 6 consultas en el
# Servidor A y 6 consultas independientes en el Servidor B. Contrasta primero
# si sus varianzas son iguales y calcula el IC al 95% para la diferencia.
# ------------------------------------------------------------------------------
servidor_A <- c(12, 15, 11, 14, 13, 13)
servidor_B <- c(16, 18, 14, 17, 15, 16)

# Contraste previo de igualdad de varianzas (Test F de Snedecor)
var.test(servidor_A, servidor_B)

# Caso 1: Asumiendo varianzas iguales 
res_indep_homoced <- t.test(servidor_A, servidor_B, var.equal = TRUE, conf.level = 0.95)
res_indep_homoced

# Caso 2: Sin asumir varianzas iguales 
res_indep_welch   <- t.test(servidor_A, servidor_B, var.equal = FALSE, conf.level = 0.95)
res_indep_welch


# ==============================================================================
# BLOQUE 4: EJEMPLO CON DATOS REALES 
# ==============================================================================
# Enunciado: Utilizamos los datos reales de 32 automóviles de la revista Motor
# Trend (dataset integrado 'mtcars') para estudiar si los coches con cambio
# automático (am = 0) y manual (am = 1) tienen el mismo consumo (mpg: millas
# por galón). Representa un boxplot, contrasta igualdad de varianzas y obtén
# el IC al 95% junto con el contraste para la diferencia de medias.
# ==============================================================================
data(mtcars)
head(mtcars)

# 1. Comparación gráfica exploratoria (salida por pantalla con colores por defecto)
boxplot(mpg ~ am, data = mtcars,
        names = c("Automático (0)", "Manual (1)"),
        col = c("lightblue", "lightcoral"),
        main = "Consumo según tipo de transmisión (mtcars)",
        xlab = "Tipo de transmisión",
        ylab = "Millas por galón (mpg)")

# 2. Contraste de igualdad de varianzas (Test F)
var.test(mpg ~ am, data = mtcars)  # p-valor = 0.0669 > 0.05 -> Asumimos varianzas iguales

# 3. IC al 95% y Contraste de diferencia de medias (notación de fórmula: y ~ grupo)
t.test(mpg ~ am, data = mtcars, var.equal = TRUE, conf.level = 0.95)

