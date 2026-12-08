ruta_csv <- if (file.exists("datos/practica.csv")) "datos/practica.csv" else "DATOS/practica.csv"
datos <- read.csv(ruta_csv, stringsAsFactors = FALSE)

stopifnot(all(c("id", "horas", "puntaje") %in% names(datos)))
stopifnot(!any(duplicated(datos$id)))

rango_valido <- !is.na(datos$horas) & datos$horas >= 0 &
  (is.na(datos$puntaje) | (datos$puntaje >= 0 & datos$puntaje <= 20))
datos_validos <- datos[rango_valido, ]

completos <- complete.cases(datos_validos[, c("horas", "puntaje")])
datos_limpios <- datos_validos[completos, ]
excluidos <- datos_validos[!completos, ]

cat("Registros recibidos:", nrow(datos), "\n")
cat("Registros analizados (pares completos):", nrow(datos_limpios), "\n")
cat("Registros excluidos:", paste(excluidos$id, collapse = ", "), "\n\n")

n <- nrow(datos_limpios)
media_horas <- mean(datos_limpios$horas)
sd_horas <- sd(datos_limpios$horas)
media_puntaje <- mean(datos_limpios$puntaje)
sd_puntaje <- sd(datos_limpios$puntaje)

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n = c(n, n),
  media = c(round(media_horas, 4), round(media_puntaje, 4)),
  sd_muestral = c(round(sd_horas, 4), round(sd_puntaje, 4))
)
print(resumen)

dir.create("resultados", showWarnings = FALSE, recursive = TRUE)
write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

png("resultados/dispersion.png", width = 800, height = 600, res = 120)
plot(
  datos_limpios$horas,
  datos_limpios$puntaje,
  main = "Relacion entre horas semanales de practica y puntaje",
  xlab = "Horas semanales de practica con R",
  ylab = "Puntaje en evaluacion (sobre 20)",
  pch = 19,
  col = "#1f77b4"
)
abline(lm(puntaje ~ horas, data = datos_limpios), col = "#d62728", lwd = 2)
dev.off()

prueba_cor <- cor.test(
  datos_limpios$horas,
  datos_limpios$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)
print(prueba_cor)

salida_cor <- c(
  paste("Registros recibidos:", nrow(datos)),
  paste("Registros analizados (n):", n),
  paste("Registro excluido por faltante:", paste(excluidos$id, collapse = ", ")),
  paste("r de Pearson:", round(prueba_cor$estimate, 4)),
  paste("t:", round(prueba_cor$statistic, 4), "gl:", prueba_cor$parameter),
  paste("Valor p:", signif(prueba_cor$p.value, 4)),
  paste(
    "IC 95%: [",
    round(prueba_cor$conf.int[1], 4), ",",
    round(prueba_cor$conf.int[2], 4), "]"
  )
)
writeLines(salida_cor, "resultados/correlacion.txt")

writeLines(capture.output(sessionInfo()), "resultados/sesion.txt")