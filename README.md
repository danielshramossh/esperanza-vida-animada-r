# Esperanza de Vida por Continente (1952-2007) — Visualización Animada en R

Animación de la evolución de la esperanza de vida promedio por continente a lo largo de 55 años, desarrollada en R con `gganimate` sobre el dataset `gapminder`.

## 🎯 Objetivo

Practicar la creación de visualizaciones animadas en R, transformando un gráfico de líneas estático en una animación que revela progresivamente la evolución temporal de los datos, facilitando la comunicación de tendencias a lo largo del tiempo.

## 🎬 Resultado

La animación muestra cómo ha evolucionado la esperanza de vida promedio en África, América, Asia, Europa y Oceanía entre 1952 y 2007, con una línea y un punto por continente que avanzan año a año.

## 📊 Contenido del script

`Esperanza de Vida.R` desarrolla el análisis en tres etapas progresivas:

1. **Carga y exploración** del dataset `gapminder` (país, continente, año, esperanza de vida, población, PIB per cápita)
2. **Gráfico estático** — promedio de esperanza de vida por año y continente, graficado con `geom_line()`
3. **Animación básica** — el mismo gráfico animado con `transition_reveal(year)`
4. **Animación mejorada** — líneas más gruesas, puntos que resaltan el "frente" de la animación, y título dinámico (`{frame_along}`) que muestra el año actual mientras se reproduce

## 🛠️ Herramientas utilizadas

- **R** con **tidyverse** (manipulación y agregación de datos con `dplyr`)
- **ggplot2** — construcción del gráfico base
- **gganimate** — extensión de ggplot2 para animaciones (`transition_reveal`)
- **gifski** — motor de renderizado para exportar la animación como GIF
- **gapminder** — dataset de esperanza de vida, población y PIB per cápita por país/año

## 📂 Contenido del repositorio

| Archivo | Descripción |
|---|---|
| `Esperanza de Vida.R` | Script completo: desde la exploración de datos hasta la animación final |
| `Esperanza de Vida (R).gif` | Resultado renderizado de la animación |

## ▶️ Cómo ejecutarlo

1. Descarga el script
2. Ábrelo con **RStudio**
3. Instala las dependencias si es necesario:
   ```r
   install.packages(c("tidyverse", "gganimate", "gifski", "gapminder"))
   ```
4. Ejecuta el script — el dataset `gapminder` se carga directamente desde su librería, sin archivos externos
5. Para guardar la animación como GIF, usa `anim_save("nombre.gif")` después de generar el gráfico animado

---
*Proyecto desarrollado como práctica de visualización animada de datos en R.*
