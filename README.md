# Examen Final - Sistematización y Métodos Estadísticos

**Estudiante:** Jeremy Jordanky Córdova Chipa  
**Asignatura:** Sistematización y Métodos Estadísticos (UPSJB)

## Descripción del proyecto
Análisis estadístico reproducible en una muestra de $n = 90$ participantes adultos (sin datos faltantes) sobre el nivel de actividad física (`Baja`, `Moderada`, `Alta`), la calidad del sueño (`Regular`, `Buena`), la circunferencia abdominal (`cm`) y la glucosa en ayunas (`mg/dL`).

Se responden tres preguntas de investigación:
- **Asociación actividad física y calidad del sueño:** Existe asociación estadísticamente significativa ($\chi^2 = 7.18$, $gl = 2$, $p = 0.0275$), subiendo la proporción de buena calidad del sueño de 46.7% en actividad baja a 80.0% en actividad alta.
- **Glucosa en ayunas según actividad física:** No hay diferencias estadísticamente significativas entre los tres grupos ($F = 2.67$, $p = 0.0746$), con medias de $97.58\text{ mg/dL}$ (Baja), $94.85\text{ mg/dL}$ (Moderada) y $92.12\text{ mg/dL}$ (Alta).
- **Circunferencia abdominal y glucosa en ayunas:** Relación lineal positiva y significativa ($\hat{\beta}_1 = 0.48\text{ mg/dL por cm}$, $p < 0.0001$, $R^2 = 0.186$).

## Archivos incluidos en el repositorio
- `DATOS/datos_salud_actividad_fisica.csv`: Base de datos original (90 registros y 7 variables).
- `INFORME FINAL.qmd`: Documento reproducible en Quarto con los 9 pasos del examen final.
- `informe final.pdf`: Informe final generado en formato PDF.
- `analisis.R`: Script independiente de análisis en R.
- `README.md`: Documentación del proyecto e instrucciones de reproducción.

## Instrucciones para reproducir el análisis
1. Clonar o descargar este repositorio público desde GitHub y abrir el proyecto `JEREMY.Rproj` en RStudio.
2. Verificar que estén instalados los paquetes necesarios en R (`tidyverse`, `broom`, `rstatix`).
3. Abrir `INFORME FINAL.qmd` en RStudio y hacer clic en **Render** para reproducir todo el documento y sus resultados (o ejecutar `analisis.R` en la consola).
