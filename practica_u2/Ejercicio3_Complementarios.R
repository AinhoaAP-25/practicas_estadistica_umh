# Ejercicio 3
matriz_reclamaciones <- matrix (
  c(25 , 15 , 10 , 5 , # Retraso en Envio
    10 , 20 , 15 , 10 , # Producto Defectuoso
    5 , 10 , 15 , 5 , # Error en Pedido
    2 , 3 , 2 , 3) , # Facturacion Erronea
  nrow = 4 , byrow = TRUE ,
  dimnames = list (
    Motivo = c("Retraso_Envio", "Producto_Defectuoso", "Error_Pedido", "Facturacion_Erronea"),
    Impacto = c("Leve", "Moderado", "Grave", "Critico")
  )
)

# a) Totales marginales con addmargins()
addmargins(matriz_reclamaciones)
## Los motivos que mas quejas tienen son: retraso de envio y producto defectuoso.
## Hay 23 quejas críticas.

# b) Frecuencias relativas conjuntas en porcentaje
round(prop.table(matriz_reclamaciones) * 100, 2)

# c) Perfiles fila (margin = 1: impacto dado el motivo)
perfil_fila <- round(prop.table(matriz_reclamaciones, margin = 1) * 100, 2)
perfil_fila

# d) Perfiles columna (margin = 2: motivo dado el impacto)
perfil_col <- round(prop.table(matriz_reclamaciones, margin = 2) * 100, 2)
perfil_col

# e) Panel con dos diagramas de barras comparativos
par(mfrow = c(1, 2))
colores <- c("steelblue", "coral", "gold", "firebrick")

barplot(
  matriz_reclamaciones, beside = TRUE, col = colores,
  ylim = c(0, 33),
  main = "Quejas por Impacto y Motivo",
  xlab = "Nivel de Impacto", ylab = "Frecuencia absoluta",
  legend.text = rownames(matriz_reclamaciones),
  args.legend = list(x = "top", ncol = 2, bty = "n", cex = 0.8)
)

barplot(
  t(prop.table(matriz_reclamaciones, margin = 1)) * 100,
  col = colores,
  ylim = c(0, 130),
  main = "Severidad relativa por Motivo (%)",
  xlab = "Motivo", ylab = "Porcentaje (%)",
  legend.text = colnames(matriz_reclamaciones),
  args.legend = list(x = "top", ncol = 2, bty = "n", cex = 0.8)
)

par(mfrow = c(1, 1))