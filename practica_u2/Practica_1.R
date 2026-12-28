# ==============================================================================
# INTRODUCCIÓN AL LENGUAJE R Y RSTUDIO - MANUAL PRÁCTICO
# Grado en Ingeniería Informática - Universidad Miguel Hernández (UMH) - 2026
# Autor: Esteban Cabello
# ==============================================================================

# ==============================================================================
# 1. PRIMEROS PASOS CON RSTUDIO
# ==============================================================================

# --- Operaciones Básicas en la Consola ---

# 1. Operaciones Aritméticas
# Suma y Resta
10 + 5 - 2

# Multiplicación y División
(7 * 3) / 2

# Exponenciación
2^5

# Módulo (resto de la división entera)
10 %% 3

# División entera (cociente)
10 %/% 3

# 2. Operaciones Lógicas
# Igualdad y Desigualdad
5 == 5
5 != 3

# Comparaciones de orden
10 > 4
3 <= 2

# Operadores lógicos Y (&) y O (|)
(5 > 3) & (2 < 1)
(5 > 3) | (2 < 1)

# 3. Funciones Matemáticas Fundamentales
# Raíz cuadrada y Logaritmo natural
sqrt(16)
log(10)

# Exponencial
exp(1)

# Redondeo
round(pi, digits = 4)

# 4. Asignación de Objetos
# Asignación de valores escalares
x <- 12.5
y <- 4.0

# Operaciones con objetos
resultado <- (x * y) / 2
resultado

# Listar objetos en memoria
ls()

# Eliminar objetos del entorno de trabajo
rm(x, y)


# ==============================================================================
# 2. TIPOS Y ESTRUCTURAS DE DATOS EN R
# ==============================================================================

# --- 1. Vectores ---

# Vector numérico
v_num <- c(10, 20, 30, 40, 50)

# Vector de caracteres (cualitativo)
v_char <- c("Linux", "Windows", "macOS")

# Vector lógico
v_log <- c(TRUE, FALSE, TRUE, TRUE)

# Inspección de tipo
class(v_num)
class(v_char)

# Acceso e Indexación
# Primer elemento
v_char[1]

# Rango de elementos
v_num[2:4]

# Exclusión de elementos
v_num[-1]

# Secuencias Regulares y Repeticiones
# Secuencia con paso especificado
seq(from = 0, to = 100, by = 20)

# Secuencia de longitud fijada
seq(from = 1, to = 10, length.out = 5)

# Repetición de valores
rep(x = 1:3, times = 3)
rep(x = c("A", "B"), each = 3)


# --- 2. Matrices ---

# Creación de una matriz 3x3
M <- matrix(1:9, nrow = 3, ncol = 3, byrow = TRUE)
M

# Dimensiones de la matriz
dim(M)

# Acceso a elementos [fila, columna]
M[2, 3]  # Fila 2, Columna 3
M[1, ]   # Toda la Fila 1
M[, 2]   # Toda la Columna 2


# --- 3. Data Frames ---

# Creación de un Data Frame
df_servidores <- data.frame(
  ID = 1:4,
  Sistema_Operativo = c("Linux", "Windows", "Linux", "macOS"),
  Carga_CPU = c(45.2, 78.1, 32.0, 60.5),
  Error_Critico = c(FALSE, TRUE, FALSE, FALSE)
)

df_servidores

# Estructura del Data Frame
str(df_servidores)

# Acceso a columnas mediante $
df_servidores$Carga_CPU
df_servidores$Error_Critico

# --- 4. Listas ---

mi_lista <- list(
  Descripcion = "Estudio de Rendimiento",
  Valores = c(12, 15, 18),
  Matriz = M,
  Tabla = df_servidores
)

# Acceso por posición o nombre
mi_lista[[1]]
mi_lista$Tabla


# ==============================================================================
# 3. IMPORTACIÓN Y EXPORTACIÓN DE DATOS
# ==============================================================================

# R permite interactuar de forma nativa o mediante paquetes con archivos externos.
# En la carpeta de la práctica disponemos de los ficheros de ejemplo:
#   - 'servidores.csv' (y 'datos.csv')
#   - 'servidores.xlsx' (y 'datos.xlsx')
# que contienen métricas de rendimiento y monitorización de servidores.

# --- 1. Archivos CSV (.csv) ---

# 1.1 Lectura de un archivo CSV con read.csv()
# Argumentos clave:
#   - header = TRUE: la primera fila contiene los nombres de las columnas
#   - sep = ",": carácter separador de columnas (estándar internacional)
#   - dec = ".": carácter para el punto decimal
datos_csv <- read.csv("servidores.csv", header = TRUE, sep = ",", dec = ".")

# Inspección básica del conjunto de datos cargado
head(datos_csv, n = 5)       # Visualizar las 5 primeras filas
str(datos_csv)               # Estructura: número de observaciones, variables y tipos
summary(datos_csv)           # Estadísticos descriptivos básicos de cada variable

# NOTA DIDÁCTICA SOBRE FORMATOS REGIONALES:
# En sistemas en español, Excel suele exportar CSV separando con ';' y usando ',' como decimal.
# En ese caso se utiliza la función read.csv2() o se ajustan los argumentos:
# datos_es <- read.csv2("archivo_espanol.csv", header = TRUE)
# datos_es <- read.csv("archivo_espanol.csv", header = TRUE, sep = ";", dec = ",")

# 1.2 Exportación de un Data Frame a CSV con write.csv()
# row.names = FALSE evita crear una columna adicional innecesaria con el índice de fila
write.csv(datos_csv, "servidores_exportado.csv", row.names = FALSE)


# --- 2. Archivos de Excel (.xlsx) ---

# Para manipular libros de Excel se recomienda utilizar los paquetes:
#   - readxl: lectura rápida de archivos .xls y .xlsx (sin dependencias de Java)
#   - writexl: exportación eficiente a formato .xlsx
library(readxl)
library(writexl)

# 2.1 Identificar las hojas presentes en el libro Excel
hojas <- excel_sheets("servidores.xlsx")
hojas

# 2.2 Lectura de la primera hoja por índice (Producción)
servidores_prod <- read_excel("servidores.xlsx", sheet = 1)
head(servidores_prod)

# 2.3 Lectura de una hoja específica por su nombre (Desarrollo)
servidores_dev <- read_excel("servidores.xlsx", sheet = "Desarrollo")
head(servidores_dev)

# 2.4 Exportación a Excel con write_xlsx()
# Exportación de una hoja única:
write_xlsx(servidores_prod, "servidores_produccion_exportado.xlsx")

# Exportación de múltiples hojas en un único libro (pasando una lista con nombres):
write_xlsx(
  list("Produccion" = servidores_prod, "Desarrollo" = servidores_dev),
  "backup_servidores.xlsx"
)


# ==============================================================================
# 4. FUNCIONES EN R
# ==============================================================================

# --- Funciones Predefinidas con Argumentos ---
vector_datos <- c(10, 20, 30, NA, 50)

# Uso de argumento para ignorar valores ausentes (NA)
mean(vector_datos, na.rm = TRUE)


# --- Creación de Funciones Personalizadas ---
# Sintaxis general:
# nombre_funcion <- function(arg1, arg2) {
#   # Código de la función
#   return(resultado)
# }

# Ejemplo: Cálculo del Coeficiente de Variación
calcular_cv <- function(x) {
  media <- mean(x, na.rm = TRUE)
  desviacion <- sd(x, na.rm = TRUE)
  cv <- desviacion / media
  return(cv)
}

datos_ejemplo <- c(12, 15, 14, 10, 18, 22, 16)
calcular_cv(datos_ejemplo)


# ==============================================================================
# 5. ANÁLISIS DE ESTADÍSTICA DESCRIPTIVA EN R
# ==============================================================================

# --- 1. Tipos de Variables y Declaración en R ---

# Variable cualitativa nominal
so <- factor(c("Linux", "Windows", "Linux", "macOS", "Windows", "Linux"))

# Variable cualitativa ordinal
prioridad <- factor(
  c("Baja", "Alta", "Media", "Critica", "Baja", "Media"),
  levels = c("Baja", "Media", "Alta", "Critica"),
  ordered = TRUE
)

prioridad


# --- 2. Distribuciones de Frecuencias ---

# 2.1 Tabla de Frecuencias
errores <- c(2, 0, 1, 3, 2, 1, 0, 2, 4, 1, 2, 3, 1, 0, 2, 1, 3, 2, 1, 0)

# Frecuencias absolutas (n_i)
n_i <- table(errores)

# Frecuencias relativas (f_i)
f_i <- prop.table(n_i)

# Frecuencias acumuladas (N_i y F_i)
N_i <- cumsum(n_i)
F_i <- cumsum(f_i)

# Construcción de la tabla completa de frecuencias
tabla_frecuencias <- data.frame(
  x_i = names(n_i),
  n_i = as.vector(n_i),
  f_i = round(as.vector(f_i), 3),
  N_i = as.vector(N_i),
  F_i = round(as.vector(F_i), 3)
)

tabla_frecuencias


# 2.2 Tabla de Frecuencias para Variable Continua Agrupada en Intervalos
set.seed(42)
tiempos_api <- c(rnorm(45, mean = 85, sd = 25), c(165, 175, 182, 185, 187))
n <- length(tiempos_api)

# Regla de Sturges
k <- ceiling(1 + 3.322 * log10(n))

# Definición de intervalos con cut()
intervalos <- cut(tiempos_api, breaks = k, right = FALSE)

# Cálculo de frecuencias
n_i_cont <- table(intervalos)
f_i_cont <- prop.table(n_i_cont)

tabla_continua <- data.frame(
  Intervalo = names(n_i_cont),
  n_i = as.vector(n_i_cont),
  f_i = round(as.vector(f_i_cont), 3),
  N_i = cumsum(as.vector(n_i_cont)),
  F_i = round(cumsum(as.vector(f_i_cont)), 3)
)

tabla_continua


# 2.3 Tabla de Doble Entrada 
set.seed(123)
so_vec <- sample(c("Linux", "Windows", "macOS"), size = 80, replace = TRUE, 
                 prob = c(0.4, 0.4, 0.2))
incidencia_vec <- sample(c("Seguridad", "Rendimiento", "Red"), size = 80, replace = TRUE)

# Tabla de frecuencias absolutas conjuntas n_ij
tabla_conjunta <- table(SO = so_vec, Incidencia = incidencia_vec)

# Totales marginales n_i. y n_.j
tabla_con_totales <- addmargins(tabla_conjunta)
tabla_con_totales

# Frecuencias relativas condicionadas por fila f_{j|i} = n_ij / n_i.
frec_condicionada_fila <- prop.table(tabla_conjunta, margin = 1)
round(frec_condicionada_fila * 100, 2)


# --- 3. Análisis Gráfico ---

# 3.1 Diagrama de Barras y Sectores
par(mfrow = c(1, 2))

# Diagrama de Barras (Frecuencias absolutas)
barplot(
  n_i, 
  col = "darkgreen", 
  main = "Errores Críticos Diarios",
  xlab = "Número de errores", 
  ylab = "Frecuencia (Días)"
)

# Diagrama de Sectores
pie(
  table(so_vec), 
  col = c("lightblue", "lightgreen", "coral"),
  main = "Dist.Sistemas Operativos"
)

par(mfrow = c(1, 1))


# 3.2 Histograma y Selección del Número de Intervalos (breaks)
# Pocos intervalos (k = 3)
hist(
  tiempos_api, breaks = 3, col = "gray80",
  main = "Pocos Intervalos (k=3)", xlab = "Tiempo (ms)", ylab = "Frecuencia"
)

# Número óptimo según Sturges
hist(
  tiempos_api, breaks = "Sturges", col = "darkgreen",
  main = "Óptimo (Sturges)", xlab = "Tiempo (ms)", ylab = "Frecuencia"
)

# Muchos intervalos (k = 25)
hist(
  tiempos_api, breaks = 25, col = "gray50",
  main = "Muchos Intervalos (k=25)", xlab = "Tiempo (ms)", ylab = "Frecuencia"
)


# 3.3 Ojiva y Función de Distribución Empírica Acumulada (ecdf)
plot(
  ecdf(tiempos_api), 
  col = "darkgreen", 
  lwd = 2,
  main = "Función de Distribución Empírica (Ojiva)",
  xlab = "Tiempo de Respuesta (ms)", 
  ylab = "Frecuencia Relativa Acumulada F(x)"
)
grid()


# 3.4 Diagrama de Caja y Bigotes (boxplot) y Comparación con el Histograma
par(mfrow = c(1, 2))

# Histograma con curva de densidad
hist(
  tiempos_api, breaks = 10, probability = TRUE, col = "lightgray",
  main = "Histograma y Densidad", xlab = "Tiempo de Respuesta (ms)"
)
lines(density(tiempos_api), col = "red", lwd = 2)

# Diagrama de Caja (Boxplot)
boxplot(
  tiempos_api, col = "lightblue", horizontal = FALSE,
  main = "Diagrama de Caja (Boxplot)", ylab = "Tiempo de Respuesta (ms)"
)

par(mfrow = c(1, 1))


# 3.5 Diagrama de Caja Comparativo por Grupos (sintaxis de fórmula y ~ x)
# Permite comparar la distribución de una variable cuantitativa según los niveles de un factor
boxplot(
  Carga_CPU ~ Sistema_Operativo, 
  data = df_servidores,
  col = c("lightblue", "lightgreen", "coral"),
  main = "Carga de CPU según Sistema Operativo",
  xlab = "Sistema Operativo", 
  ylab = "Carga de CPU (%)"
)


# 3.6 Distribuciones Unimodales vs. Bimodales
set.seed(99)
# Generación de mezcla bimodal
grupo1 <- rnorm(200, mean = 40, sd = 5)
grupo2 <- rnorm(200, mean = 80, sd = 8)
datos_bimodales <- c(grupo1, grupo2)

par(mfrow = c(1, 2))

hist(rnorm(400, mean = 60, sd = 15), col = "darkgreen", main = "Distribución Unimodal", xlab = "Valor")
hist(datos_bimodales, col = "coral", main = "Distribución Bimodal", xlab = "Valor")

par(mfrow = c(1, 1))


# --- 4. Medidas de Posición / Localización ---

# 4.1 Cálculo en R
x_datos <- c(12, 14, 15, 15, 16, 18, 20, 22, 25, 28)

# Media
mean(x_datos)

# Media para datos agrupados en intervalos usando marcas de clase (c_i)
# Cuando no disponemos de los microdatos brutos sino de la tabla agrupada:
# x_bar = (1/n) * sum(c_i * n_i)
marcas_clase <- c(100, 300, 500, 700, 900)
frecuencias_clase <- c(12, 25, 28, 11, 4)
media_agrupada <- weighted.mean(x = marcas_clase, w = frecuencias_clase)
media_agrupada

# Mediana
median(x_datos)

# Función para calcular la Moda
calcular_moda <- function(v) {
  tbl <- table(v)
  moda <- names(tbl)[tbl == max(tbl)]
  return(as.numeric(moda))
}
calcular_moda(x_datos)

#Otra forma de calcular la moda
library(modeest)

mlv(x_datos, method = "mfv")

# Cuantiles (Cuartiles Q1, Q2, Q3)
quantile(x_datos, probs = c(0.25, 0.50, 0.75))


# 4.2 Sensibilidad de la Media frente a la Mediana ante Valores Atípicos (Outliers)
# Muestra limpia
muestra_normal <- c(10, 12, 11, 13, 10, 12, 11, 14, 12)

# Muestra con un valor atípico extremo (p. ej., error de medición 150)
muestra_con_outlier <- c(muestra_normal, 30)

# Comparativa numérica
mean(muestra_normal)
median(muestra_normal)
mean(muestra_con_outlier)
median(muestra_con_outlier)

# Representación gráfica
boxplot(
  muestra_normal, muestra_con_outlier,
  names = c("Sin Outlier", "Con Outlier"),
  col = c("lightgreen", "coral"),
  main = "Sensibilidad de la Media vs Mediana ante Outliers"
)


# 4.3 Detección Valores Atípicos: Criterio de Tukey (Regla del Boxplot)
# Las barreras de Tukey definen el umbral a partir del cual un dato es considerado atípico:

Q1 <- quantile(muestra_con_outlier, probs = 0.25)
Q3 <- quantile(muestra_con_outlier, probs = 0.75)
RI <- IQR(muestra_con_outlier)

limite_inferior <- Q1 - 1.5 * RI
limite_superior <- Q3 + 1.5 * RI

c(limite_inferior, limite_superior)

# Identificación lógica de observaciones fuera de las barreras
atipicos <- muestra_con_outlier[muestra_con_outlier < limite_inferior | muestra_con_outlier > limite_superior]
atipicos

# Extracción directa desde el propio objeto devuelto por boxplot()
bp_res <- boxplot(muestra_con_outlier, plot = FALSE)
bp_res


# --- 5. Medidas de Dispersión y Forma ---

n_obs <- length(tiempos_api)

# Varianza poblacional/descriptiva (dividiendo por n)
var_pop <- mean((tiempos_api - mean(tiempos_api))^2)
var_pop

# Forma equivalente ajustando var() de R:
# var(tiempos_api) * (n_obs - 1) / n_obs

# Desviación típica (dividiendo por n)
sd_pop <- sqrt(var_pop)
sd_pop

# Rango Intercuartílico
IQR(tiempos_api)

# Rango
diff(range(tiempos_api))

# Coeficiente de Variación (usando la desviación típica descriptiva s)
sd_pop / mean(tiempos_api)


# --- Medidas de Forma: Asimetría y Curtosis de Fisher ---

# Momento central de orden 3 (m_3) y Coeficiente de Asimetría de Fisher (g_1)
m3 <- mean((tiempos_api - mean(tiempos_api))^3)
g1 <- m3 / (sd_pop^3)
g1

# Momento central de orden 4 (m_4) y Coeficiente de Curtosis de Fisher (g_2)

m4 <- mean((tiempos_api - mean(tiempos_api))^4)
g2 <- (m4 / (sd_pop^4)) - 3
g2

library(moments)
skewness(tiempos_api)
kurtosis(tiempos_api) - 3

# --- 6. Estadística Bivariante: Covarianza y Correlación ---

# 6.1 Cálculo en R y Diagrama de Dispersión
set.seed(123)
peticiones <- seq(100, 1000, length.out = 30)
carga_cpu <- 5 + 0.08 * peticiones + rnorm(30, mean = 0, sd = 4)
n_biv <- length(peticiones)

# Covarianza poblacional/descriptiva (dividiendo por n)
cov_xy_pop <- mean((peticiones - mean(peticiones)) * (carga_cpu - mean(carga_cpu)))
cov_xy_pop

# Forma equivalente ajustando cov() de R:
# cov(peticiones, carga_cpu) * (n_biv - 1) / n_biv

# Coeficiente de Correlación de Pearson
r_xy <- cor(peticiones, carga_cpu)
r_xy

# Diagrama de Dispersión
plot(
  peticiones, carga_cpu,
  pch = 19, col = "blue",
  main = paste("Diagrama de Dispersión (r =", round(r_xy, 3), ")"),
  xlab = "Peticiones por minuto (X)",
  ylab = "Carga de CPU en % (Y)"
)
grid()

