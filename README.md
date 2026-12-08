# Práctica Calificada - Git, RStudio y Análisis en R

## 1. Propósito y procedencia de los datos
Este proyecto evalúa la asociación entre las horas semanales de práctica en R (`horas`) y el puntaje obtenido en una evaluación de estadística sobre 20 (`puntaje`) a partir de datos simulados de 11 estudiantes (`E01` a `E11`), con el fin de dejar el flujo reproducible desde un clon limpio del repositorio.

## 2. Estructura del proyecto
- `JEREMY.Rproj`: proyecto de RStudio que fija la raíz del trabajo.
- `analisis.R`: script en R que importa los datos, verifica rangos y faltantes, calcula estadísticos descriptivos y correlación de Pearson, genera el gráfico de dispersión y exporta los resultados.
- `DATOS/practica.csv`: conjunto de datos originales con 11 registros (`id`, `horas`, `puntaje`).
- `README.md`: documentación técnica, reproducibilidad y respuestas de la práctica.
- `.gitignore`: excluye archivos temporales/locales de RStudio y la carpeta de salida `resultados/`.
- `resultados/` (generada al ejecutar `analisis.R`): contiene `resumen.csv`, `dispersion.png`, `correlacion.txt` y `sesion.txt`.

## 3. Verificación de Git y RStudio
- **Responsable de verificación:** Jeremy Jordanky Córdova Chipa.
- **Procedimiento:** Se activó el control de versiones en RStudio (`Tools > Global Options > Git/SVN`), se comprobó la disponibilidad de Git (`git --version`, versión `2.56.1`), se configuró nombre y correo de Git (`jeremy.cordova@upsjb.edu.pe`), se clonó el repositorio y se verificó la pestaña **Git** activa en la rama `main`.

## 4. Manejo de faltantes y resultados estadísticos
- **Registros recibidos:** 11 (`E01` a `E11`).
- **Verificación de rangos y faltantes:** Se validaron columnas (`id`, `horas`, `puntaje`), `horas >= 0` y `puntaje` entre `0` y `20`. El registro `E11` (`horas = 6`, `puntaje = NA`) se excluyó por no contar con par completo.
- **Registros analizados (`n`):** 10 (`E01` a `E10`).
- **Estadísticos descriptivos (`n = 10`):**
  - `horas`: media = `5.5`, desviación estándar muestral = `3.0277`.
  - `puntaje`: media = `15.3`, desviación estándar muestral = `2.7508`.
- **Correlación de Pearson ($\alpha = 0.05$):**
  - `n = 10`, `r = 0.9406`, `t = 7.8333`, `gl = 8`, `p = 5.08e-05`, IC 95% `[0.7625, 0.9862]`.
- **Interpretación estadística:** Existe una correlación lineal positiva y muy alta (`r = 0.9406`) entre las horas semanales de práctica en R y el puntaje obtenido. Dado que `p = 5.08e-05 < 0.05` y el IC 95% (`[0.7625, 0.9862]`) no incluye el `0`, se rechaza la hipótesis nula de correlación cero. Sin embargo, al tratarse de una muestra pequeña (`n = 10`) y de datos simulados de alcance exploratorio/observacional, no se debe interpretar como prueba causal definitiva.

## 5. Requisitos y reproducción del análisis
1. Tener instalado R, RStudio y Git, junto con los paquetes utilizados en `analisis.R`.
2. Abrir `JEREMY.Rproj` desde la raíz del proyecto en una sesión limpia.
3. Ejecutar `source("analisis.R")` en la consola.
4. Verificar que se crea la carpeta `resultados/` y se regeneran `resumen.csv`, `dispersion.png`, `correlacion.txt` y `sesion.txt`.
5. **Commit comprobado / de referencia:** `46ab497` (rama `main`). Si se registra un commit posterior tras actualizar este `README.md`, consignar aquí el hash del commit final entregado.

## 6. Colaboración y control de cambios
- **Flujo de ramas y PR:** El desarrollo se organizó en ramas (`main` y ramas de trabajo para análisis/documentación), registrando cambios con mensajes descriptivos y revisando observaciones técnicas antes de integrar a `main`.

## 7. Respuestas individuales — Jeremy Jordanky Córdova Chipa
1. **Repetir con los mismos datos vs. estudiar con datos nuevos:** Para repetir el análisis con los mismos datos se requiere el script `analisis.R`, el archivo de entrada `DATOS/practica.csv`, el proyecto `JEREMY.Rproj`, el registro de versión de R y paquetes (`sessionInfo()`) y las reglas de limpieza/exclusión (`NA`). Para estudiar la misma pregunta con datos nuevos, hay que recolectar o cargar el nuevo dataset manteniendo la estructura y validaciones (`id`, `horas >= 0`, `puntaje` de `0` a `20`), revisar si cambian los criterios de datos faltantes y reejecutar el flujo sin alterar la lógica estadística sin justificación.
2. **Diferencia entre *commit* y *pull request*, y utilidad de la revisión:** Un *commit* guarda una instantánea de cambios en el historial de una rama con un mensaje descriptivo; un *pull request* (PR) es una solicitud para proponer, discutir y revisar cambios de una rama hacia otra (como `main`) antes de integrarlos. La revisión en PR ayuda a detectar problemas concretos de reproducibilidad—como rutas absolutas o en mayúsculas/minúsculas que fallan en otra PC, paquetes faltantes, carpetas de salida mal ignoradas o scripts que no corren desde cero—antes de que lleguen a la rama principal.