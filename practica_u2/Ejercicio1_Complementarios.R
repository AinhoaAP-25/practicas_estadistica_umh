# Ejercicio 1
tiempos_entrega <- c(
  42.5 , 45.1 , 48.0 , 49.3 , 51.2 , 52.8 , 53.0 , 54.6 , 55.1 , 56.4 ,
  57.2 , 58.0 , 59.5 , 61.1 , 62.3 , 63.0 , 64.8 , 65.5 , 67.2 , 68.9 ,
  70.1 , 71.4 , 73.0 , 75.8 , 77.2 , 79.5 , 82.0 , 85.4 , 88.1 , 91.0 ,
  95.2 , 98.7 , 145.0 , 158.2 , 185.0
)

# a)  Identifica el tamaño muestral n, el valor mínimo xmin, el máximo xmax y el rango muestral R.
n <- length(tiempos_entrega) 
x_min <- min(tiempos_entrega)
x_max <- max(tiempos_entrega)
R <- x_max - x_min

n; x_min; x_max; R

# b) Regla de Sturges, amplitud de clase y tabla de frecuencias
k <- ceiling(1 + 3.322 * log10(n))
a <- R / k

k; a

intervalos <- cut(tiempos_entrega, breaks = k, right = FALSE)
n_i <- table(intervalos)
f_i <- prop.table(n_i)

tabla_entrega <- data.frame(
  Intervalo = names(n_i),
  n_i = as.vector(n_i),
  f_i = round(as.vector(f_i), 3),
  n_i = cumsum(as.vector(n_i)),
  F_i = round(cumsum(as.vector(f_i)), 3)
)
tabla_entrega

# c) Media, mediana, cuartiles y rango intercuartílico (RI)
media <- mean(tiempos_entrega)
mediana <- median(tiempos_entrega)
cuartiles <- quantile(tiempos_entrega, probs = c(0.25, 0.50, 0.75))
RI <- IQR(tiempos_entrega)

media; mediana; cuartiles; RI

# d) Varianza descriptiva, desviación típica y Coeficiente de Variación (CV)
var_desc <- mean((tiempos_entrega - media)^2)
sd_desc <- sqrt(var_desc)
CV <- sd_desc / media

var_desc; sd_desc; CV
## Como CV supera habitualmente el 0.30, indica que los tiempos de entrega presentan alta dispersión relativa (no son homogeneos), principalmente por la presencia de entregas muy tardías

# e) Coeficientes de Asimetría (g1) y Curtosis (g2) de Fisher
m3 <- mean((tiempos_entrega - media)^3)
g1 <- m3 / (sd_desc^3)

m4 <- mean((tiempos_entrega - media)^4)
g2 <- (m4 / (sd_desc^4)) - 3

g1; g2

# f) Criterio de Tukey para detectar outliers
Q1 <- quantile(tiempos_entrega, 0.25)
Q3 <- quantile(tiempos_entrega, 0.75)

lim_inf <- Q1 - 1.5 * RI
lim_sup <- Q3 + 1.5 * RI
c(lim_inf, lim_sup)

atipicos <- tiempos_entrega[tiempos_entrega < lim_inf | tiempos_entrega > lim_sup]
atipicos

# g) Recalcular media y mediana sin outliers
sin_atipicos <- tiempos_entrega[tiempos_entrega >= lim_inf & tiempos_entrega <= lim_sup]

media_sin <- mean(sin_atipicos)
mediana_sin <- median(sin_atipicos)

var_pct_media <- abs(media_sin - media) / media * 100
var_pct_mediana <- abs(mediana_sin - mediana) / mediana * 100

media_sin; mediana_sin; var_pct_media; var_pct_mediana
## La media sufre una variacion porcentual mucho mayor que la mediana. Esto demuestra que la mediana es una medida robusta frente a valores atipicos, mientras que la media es muy sensible.

# h) Histograma con densidad y Boxplot
par (mfrow = c(1, 2))

hist(
  tiempos_entrega, breaks = "Sturges", probability = TRUE,
  col = "lightgray", main = "Histograma y Densidad",
  xlab = "Tiempo de entrega (min)"
)
lines(density(tiempos_entrega), col = "red", lwd = 2)

boxplot(
  tiempos_entrega, col = "lightblue",
  main = "Diagrama de Caja", ylab = "Tiempo de entrega (min)"
)

par(mfrow = c(1, 1))