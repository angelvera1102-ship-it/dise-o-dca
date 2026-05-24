# ============================================================
# Diseño Completamente al Azar (DCA)
# Tratamientos : 3 aislamientos de Fusarium + Control
# Réplicas     : 3
# Semillas/UE  : 15
# Total UE     : 12
# Total semillas: 180
# ============================================================

library(agricolae)

# Definir tratamientos
tratamientos <- c("Fusarium_1", "Fusarium_2", "Fusarium_3", "Control")

# Generar el diseño
dca <- design.crd(
  trt   = tratamientos,
  r     = 3,
  serie = 1,
  seed  = 8473
)

# Agregar columna de semillas por unidad experimental
libro_campo <- dca$book
libro_campo$semillas <- 15

# Resumen del diseño
cat("=== PARÁMETROS DEL DISEÑO ===\n")
cat("Diseño           :", dca$parameters$design, "\n")
cat("Tratamientos     :", paste(dca$parameters$trt, collapse = ", "), "\n")
cat("Réplicas         :", unique(dca$parameters$r), "\n")
cat("Semillas por UE  : 15\n")
cat("Total UE         :", nrow(libro_campo), "\n")
cat("Total semillas   :", nrow(libro_campo) * 15, "\n")

# Libro de campo
cat("\n=== LIBRO DE CAMPO ===\n")
print(libro_campo)
