# ==============================================================================
# PRÁCTICA 2: CÁLCULO DE PROBABILIDADES Y VARIABLES ALEATORIAS EN R
# Asignatura: Estadística
# Titulación: Grado en Ingeniería Informática
# Universidad Miguel Hernández de Elche (UMH) - Curso 2026/2027
# Autor: Esteban Cabello
# ==============================================================================


# ==============================================================================
# BLOQUE 1: LA ARQUITECTURA FUNDAMENTAL 'd-p-q-r' EN R
# ==============================================================================
# En R, toda distribución de probabilidad <dist> cuenta con 4 funciones estándar:
#   - d<dist>(x, ...) : Función de masa P(X = x) en discretas / Densidad f(x) en continuas.
#   - p<dist>(q, ...) : Función de distribución acumulada F(q) = P(X <= q).
#   - q<dist>(p, ...) : Función cuantil (inversa de F): halla x tal que P(X <= x) = p.
#   - r<dist>(n, ...) : Generador de n valores pseudoaleatorios bajo el modelo.
# ==============================================================================


# Contexto real: Puntuaciones en una prueba oficial de acceso, modelada como
# una variable Normal N(mu = 100 puntos, sigma = 15 puntos).
mu_examen <- 100
sigma_examen <- 15



# 1.1. Densidad: dnorm()
# En continuas, dnorm() calcula la altura de la curva de densidad f(x), NO una probabilidad.
# Recordatorio: En cualquier variable continua, P(X = c) = 0 para cualquier constante c.
dnorm(100, mean = mu_examen, sd = sigma_examen)
dnorm(80, mean = mu_examen, sd = sigma_examen)
dnorm(140, mean = mu_examen, sd = sigma_examen)
dnorm(100)

# 1.2. Probabilidades acumuladas e intervalos: pnorm()
# P(X <= 115): Probabilidad de obtener como máximo 115 puntos (cola izquierda)
p_115 <- pnorm(115, mean = mu_examen, sd = sigma_examen)
p_115

# P(X > 125): Probabilidad de obtener una puntuación sobresaliente (> 125 puntos)
# Uso de lower.tail = FALSE para mayor precisión numérica en la cola derecha:
pnorm(115, mean = mu_examen, sd = sigma_examen, lower.tail = FALSE)


# P(85 < X <= 115): Probabilidad de situarse en la franja media [85, 115]
pnorm(115, mean = mu_examen, sd = sigma_examen) - pnorm(85, mean = mu_examen, sd = sigma_examen)

# 1.3. Cuantiles y Percentiles: qnorm()
# ¿Qué nota mínima necesita un aspirante para estar en el 10% superior (Percentil 90)?
qnorm(0.90, mean = mu_examen, sd = sigma_examen)
qnorm(0.10, mean = mu_examen, sd = sigma_examen, lower.tail = FALSE)

# Comprobación de la propiedad inversa: q(p(x)) = x
qnorm(p_115, mean = mu_examen, sd = sigma_examen)

# 1.4. Generación aleatoria reproducible: rnorm() y set.seed()
set.seed(123)
muestra_alumnos <- rnorm(80, mean = mu_examen, sd = sigma_examen)
muestra_alumnos


hist(muestra_alumnos)

# --- DISTRIBUCIONES NOTABLES DISCRETAS ---

# (A) Distribución de Bernoulli: X ~ Bernoulli(p)
# Experimento con dos posibles resultados: Éxito (1) o Fracaso (0).
# En R no existe prefijo propio *bern; se utiliza Binomial con size = 1.
# Parámetros en R: size = 1, prob = p
p_bern <- 0.65 # Ejemplo: 65% de probabilidad de éxito

dbinom(1, size = 1, prob = p_bern) # P(X = 1) = p
dbinom(0, size = 1, prob = p_bern) # P(X = 0) = 1 - p
pbinom(0, size = 1, prob = p_bern) # P(X <= 0)
rbinom(10000, size = 1, prob = p_bern) # Simular 10 ensayos de Bernoulli

prob_freq <-cumsum(rbinom(10000, size = 1, prob = 0.65) # Simular 10 ensayos de Bernoulli
)/10000

prob_freq[10000]

# (B) Distribución Binomial: X ~ B(n, p)
# Número de éxitos en n ensayos independientes de Bernoulli con probabilidad p.
# Parámetros en R: size = n, prob = p
n_bi <- 10
p_bi <- 0.30

# Masa P(X = 3): probabilidad exacta de 3 éxitos
dbinom(3, size = n_bi, prob = p_bi)

# Acumulada P(X <= 4): a lo sumo 4 éxitos
pbinom(4, size = n_bi, prob = p_bi)

# Cola superior P(X > 4): más de 4 éxitos
pbinom(4, size = n_bi, prob = p_bi, lower.tail = FALSE)

# Cuantil: mediana de la distribución (percentil 50)
qbinom(0.50, size = n_bi, prob = p_bi)

# Generación aleatoria: 5 experimentos simulados de B(10, 0.3)
rbinom(5, size = n_bi, prob = p_bi)

hist(rbinom(50000, size = n_bi, prob = 0.5)
)
# (C) Distribución de Poisson: X ~ Poisson(lambda)
# Número de eventos en un intervalo continuo de tiempo o espacio (tasa media lambda).
# Parámetros en R: lambda = lambda
lam_poi <- 4 # Ejemplo: 4 llegadas por hora de promedio

# Masa P(X = 4): exactamente 4 eventos
dpois(4, lambda = lam_poi)

# Acumulada P(X <= 2): como máximo 2 eventos
ppois(2, lambda = lam_poi)

# Cola superior P(X > 6): más de 6 eventos
ppois(6, lambda = lam_poi, lower.tail = FALSE)

# Cuantil: percentil 95 del número de llegadas
qpois(0.95, lambda = lam_poi)

# Generación aleatoria: 5 horas simuladas
rpois(5, lambda = lam_poi)


# --- DISTRIBUCIONES NOTABLES CONTINUAS ---

# (D) Distribución Uniforme Continua: X ~ U(a, b)
# Densidad constante en el intervalo [a, b]. Todos los intervalos de igual longitud son equiprobables.
# Parámetros en R: min = a, max = b (por defecto min = 0, max = 1)
a_u <- 10
b_u <- 20

# Densidad f(x): f(15) = 1 / (20 - 10) = 0.1
dunif(13.5, min = a_u, max = b_u)

# Acumulada P(X <= 14) = (14 - 10) / (20 - 10) = 0.4
punif(14, min = a_u, max = b_u)

# Probabilidad en intervalo P(12 < X <= 18) = F(18) - F(12)
punif(18, min = a_u, max = b_u) - punif(12, min = a_u, max = b_u)

# Cuantil: tercer cuartil Q3 (percentil 75)
qunif(0.75, min = a_u, max = b_u)

# Generación aleatoria: 5 valores uniformes continuos en [10, 20]
runif(5, min = a_u, max = b_u)

hist(runif(50000, min = a_u, max = b_u))
# (E) Distribución Exponencial: X ~ Exp(lambda)
# Tiempo hasta el primer evento en un proceso de Poisson con tasa media lambda.
# Parámetros en R: rate = lambda  (¡OJO!: rate es la tasa lambda, donde E[X] = 1 / lambda)
# Si la vida media esperada es de 5 minutos, la tasa es rate = 1/5 = 0.2
lam_e <- 0.2

# Densidad f(x) en x = 2: f(2) = 0.2 * exp(-0.2 * 2)
dexp(2, rate = lam_e)

# Acumulada P(X <= 3): probabilidad de fallar antes de 3 min
pexp(3, rate = lam_e)

# Supervivencia P(X > 5): probabilidad de durar más de 5 min
pexp(5, rate = lam_e, lower.tail = FALSE)

# Cuantil: mediana del tiempo de vida (ln(2) / lambda)
qexp(0.50, rate = lam_e)

# Generación aleatoria: 5 tiempos de vida simulados
rexp(5, rate = lam_e)


# (F) Distribución Normal: X ~ N(mu, sigma)
# Distribución simétrica en campana de Gauss.
# Parámetros en R: mean = mu, sd = sigma (¡OJO!: introducir sigma, NO sigma^2)
# Por defecto en R: mean = 0, sd = 1 (Normal estándar Z)
dnorm(0)     # Altura de la campana estándar en su centro
pnorm(1.96)  # P(Z <= 1.96) ~ 0.975 (deja un 2.5% en la cola superior)
qnorm(0.975) # Valor z correspondiente al percentil 97.5% -> 1.96
rnorm(5)     # 5 valores simulados de Z ~ N(0, 1)



# ==============================================================================
# BLOQUE 2: DISTRIBUCIONES NOTABLES DISCRETAS 
# ==============================================================================

# ------------------------------------------------------------------------------
# 2.1. Control de Calidad en una Fábrica
# ------------------------------------------------------------------------------
# Enunciado: En una fábrica de piezas de precisión, cada pieza tiene una
# probabilidad p = 0.02 de resultar defectuosa independientemente del resto.
# Se empaquetan en cajas de n = 50 piezas.
# Sea X = "Número de piezas defectuosas en una caja" -> X ~ Binomial(n = 50, p = 0.02)

n_piezas <- 50
p_defecto <- 0.02

# Esperanza y Varianza teóricas:
esperanza_binom <- n_piezas * p_defecto           
esperanza_binom     # E[X] = 50 * 0.02 = 1 pieza defectuosa
var_binom <- n_piezas * p_defecto * (1 - p_defecto)
var_binom
sd_binom <- sqrt(var_binom)
sd_binom


# Pregunta 1: Probabilidad de que la caja salga perfecta (0 piezas defectuosas)
dbinom(0, size = n_piezas, prob = p_defecto)


# Pregunta 2: El cliente acepta la caja si contiene como máximo 1 pieza defectuosa.
# P(X <= 1) = P(X = 0) + P(X = 1)
pbinom(1, size = n_piezas, prob = p_defecto)


# Pregunta 3: Probabilidad de que la caja sea rechazada (más de 1 pieza defectuosa)
pbinom(1, size = n_piezas, prob = p_defecto, lower.tail = FALSE)


# ------------------------------------------------------------------------------
# 2.2. Llamadas a un Servicio de Atención al Cliente / Emergencias
# ------------------------------------------------------------------------------
# Enunciado: Un centro de atención al cliente recibe 8 llamadas por hora de media. 
# Sea Y = "Número de llamadas recibidas en una hora" -> Y ~ Poisson(lambda = 8)

media_lambda <- 8

# Pregunta 1: Probabilidad de recibir exactamente 8 llamadas en una hora
dpois(8, lambda = media_lambda)


# Pregunta 2: El centro tiene 2 operadores y cada uno puede atender 6 llamadas/h.
# ¿Cuál es la probabilidad de que se colapse la línea en una hora dada ?
ppois(12, lambda = media_lambda, lower.tail = FALSE) # P(Y>12)

# Pregunta 3: ¿cuántas llamadas por hora se registran el 95% del tiempo?
qpois(0.95, lambda = media_lambda)


# ==============================================================================
# BLOQUE 3: DISTRIBUCIONES NOTABLES CONTINUAS 
# ==============================================================================


# ------------------------------------------------------------------------------
# 3.1. Tiempo de Espera en el Autobús
# ------------------------------------------------------------------------------
# Enunciado: Un autobús urbano pasa puntualmente cada 15 minutos por una parada,
# pero un pasajero llega en un instante totalmente al azar.
# X = tiempo de espera de un pasejero hasta llega autobús,  X ~ Uniforme(a = 0, b = 15).
a_bus <- 0
b_bus <- 15

# Esperanza y varianza:
esperanza_bus <- (a_bus + b_bus) / 2
esperanza_bus
varianza_bus <- (b_bus - a_bus)^2 / 12
varianza_bus

# Probabilidad de tener que esperar entre 5 y 10 minutos:
punif(10, a_bus, b_bus) - punif(5, a_bus, b_bus)

# ------------------------------------------------------------------------------
# 3.2. Vida Útil de una Batería
# ------------------------------------------------------------------------------
# Enunciado: La duración T (en meses) de la batería de un teléfono móvil
# antes de degradarse sigue una distribución Exponencial con vida media de 24 meses:
# T ~ Exp(lambda = 1/24).

vida_media_meses <- 24
lambda_bateria <- 1 / vida_media_meses



# Demostración Computacional de la Falta de Memoria: P(T > s + t | T > s) = P(T > t)
# Supongamos que la batería ya ha funcionado s = 12 meses (1 año) sin problemas.
# ¿Cuál es la probabilidad de que dure al menos t = 6 meses adicionales?
s_meses <- 12
t_meses <- 6

# Cálculo analítico teórico: P(T > 6)
pexp(t_meses, rate = lambda_bateria, lower.tail = FALSE)


# Verificación Monte Carlo generando 100.000 baterías
n_sim_bat <- 100000
set.seed(42)
baterias_sim <- rexp(n_sim_bat, rate = lambda_bateria)

# Filtramos las baterías que ya han sobrevivido a los s = 12 meses
baterias_sobrev_12 <- baterias_sim[baterias_sim > s_meses]
# Tiempo adicional que funcionan después de los 12 meses
tiempo_extra <- baterias_sobrev_12 - s_meses

# Probabilidad empírica condicionada
p_empirica_bateria <- mean(tiempo_extra > t_meses)
p_empirica_bateria


# Gráfico de la falta de memoria con colores predeterminados
plot(density(baterias_sim, from = 0, to = 70), col = "blue", lwd = 2,
     main = "Falta de Memoria (Duración de Baterías)",
     xlab = "Meses de funcionamiento", ylab = "Densidad f(t)")
lines(density(tiempo_extra, from = 0, to = 70), col = "red", lwd = 2, lty = 2)
legend("topright", legend = c("Distribución Original T (batería nueva)", 
                              "Tiempo Restante (T - 12 | T > 12)"),
       col = c("blue", "red"), lwd = c(2, 2), lty = c(1, 2), bty = "n")


# ------------------------------------------------------------------------------
# 3.3. Tiempo de Desplazamiento al Trabajo
# ------------------------------------------------------------------------------
# Enunciado: El tiempo de trayecto matutino en coche hasta el trabajo (en minutos)
# sigue una distribución Normal con media mu = 35 min y desviación sigma = 5 min:
# X ~ Normal(mu = 35, sigma = 5).
mu_viaje <- 35
sigma_viaje <- 5


# Comprobación de la Regla Empírica 68-95-99.7%:
r_1sig <- pnorm(mu_viaje + 1 * sigma_viaje, mu_viaje, sigma_viaje) - 
          pnorm(mu_viaje - 1 * sigma_viaje, mu_viaje, sigma_viaje)
r_2sig <- pnorm(mu_viaje + 2 * sigma_viaje, mu_viaje, sigma_viaje) - 
          pnorm(mu_viaje - 2 * sigma_viaje, mu_viaje, sigma_viaje)
r_3sig <- pnorm(mu_viaje + 3 * sigma_viaje, mu_viaje, sigma_viaje) - 
          pnorm(mu_viaje - 3 * sigma_viaje, mu_viaje, sigma_viaje)

r_1sig
r_2sig
r_3sig

# Si una reunión empieza en 45 minutos, ¿cuál es la probabilidad de llegar tarde?

p_tarde <- pnorm(45, mean = mu_viaje, sd = sigma_viaje, lower.tail = FALSE)
p_tarde

z_tarde <- (45 - mu_viaje) / sigma_viaje # z = (45 - 35) / 5 = 2.0
z_tarde_tipificada <- pnorm(z_tarde, mean = 0, sd = 1, lower.tail = FALSE)
z_tarde_tipificada 

# Gráfico de la curva Normal y región sombreada con colores predeterminados
curve(dnorm(x, mean = mu_viaje, sd = sigma_viaje), from = 18, to = 52,
      col = "blue", lwd = 2,
      main = "Tiempo de Viaje al Trabajo N(35, 5) y Probabilidad de Retraso",
      xlab = "Tiempo de viaje (minutos)", ylab = "Densidad f(x)")
x_tarde <- seq(45, 52, length = 100)
y_tarde <- dnorm(x_tarde, mu_viaje, sigma_viaje)
polygon(c(45, x_tarde, 52), c(0, y_tarde, 0), col = "lightgray", border = NA)
abline(v = mu_viaje, col = "black", lty = 2, lwd = 2)
abline(v = 45, col = "red", lty = 1, lwd = 2)
text(45.5, 0.03, "Llegar tarde (X > 45 min)\nP = 2.28%", col = "red", pos = 4)


# ==============================================================================
# BLOQUE 4: SIMULACIÓN MONTE CARLO Y FIABILIDAD DE SISTEMAS REALES
# ==============================================================================

# ------------------------------------------------------------------------------
# 4.1. Simulación Frecuentista de la Paradoja de Monty Hall
# ------------------------------------------------------------------------------
# En un concurso de televisión hay 3 puertas: tras una de ellas hay un coche nuevo,
# y tras las otras dos hay cabras.
# 1. El concursante elige una puerta.
# 2. El presentador abre deliberadamente una de las otras dos puertas con una cabra.
# 3. ¿Conviene cambiar a la puerta restante?
# Teórico: P(Ganar manteniendo) = 1/3 ~ 33.33% ; P(Ganar cambiando) = 2/3 ~ 66.67%.

n_partidas <- 100
set.seed(42)

puerta_coche <- sample(1:3, n_partidas, replace = TRUE)
eleccion_concursante <- sample(1:3, n_partidas, replace = TRUE)

# Estrategia 1: Mantener la puerta elegida
gana_mantener <- (eleccion_concursante == puerta_coche)
p_gana_mantener <- mean(gana_mantener)

# Estrategia 2: Cambiar a la puerta que queda
# Si el concursante eligió al principio una cabra (prob 2/3), el presentador
# muestra la otra cabra, por lo que la puerta restante contiene el coche obligatoriamente.
gana_cambiar <- !gana_mantener
p_gana_cambiar <- mean(gana_cambiar)


# Gráfico de trayectoria de convergencia
conv_mantener <- cumsum(gana_mantener) / (1:n_partidas)
conv_cambiar  <- cumsum(gana_cambiar)  / (1:n_partidas)

plot(1:n_partidas, conv_cambiar, type = "l", col = "blue", lwd = 2,
     ylim = c(0, 1), log = "x",
     main = "Simulación Monte Carlo: Concurso de Monty Hall",
     xlab = "Número de partidas simuladas (escala logarítmica)",
     ylab = "Frecuencia relativa acumulada de victorias")
lines(1:n_partidas, conv_mantener, col = "red", lwd = 2)
abline(h = 2/3, col = "blue", lty = 2, lwd = 1.5)
abline(h = 1/3, col = "red", lty = 2, lwd = 1.5)
legend("bottomright", legend = c("Estrategia: Cambiar de puerta (-> 2/3)",
                           "Estrategia: Mantener la puerta (-> 1/3)"),
       col = c("blue", "red"), lwd = 2, bty = "n")

