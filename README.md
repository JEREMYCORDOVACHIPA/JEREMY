# JEREMY
# Práctica Calificada 15 - Git, RStudio y Análisis en R

## Descripción
Este proyecto realiza el análisis estadístico de la relación entre las horas semanales de práctica en R (`horas`) y el puntaje obtenido (`puntaje`) a partir de `DATOS/practica.csv`, excluyendo los registros incompletos (`E11`, sin puntaje).

## Resultados principales
- **Registros recibidos:** 11 (`E01` a `E11`)
- **Registros analizados (n):** 10 (`E11` excluido por valor faltante `NA` en puntaje)
- **Horas semanales:** media = `5.5`, desviación estándar muestral = `3.0277`
- **Puntaje:** media = `15.3`, desviación estándar muestral = `2.7508`
- **Correlación de Pearson:** `r = 0.9406`, `t = 7.8333`, `gl = 8`, `p = 5.08e-05`, IC 95% `[0.7625, 0.9862]`