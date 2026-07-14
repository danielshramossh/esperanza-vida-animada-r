# ============================================
# Librerías
# ============================================
library(tidyverse)   
library(gganimate)   # Extensión de ggplot2 para crear animaciones
library(gifski)      # Motor de renderizado para exportar animaciones como GIF
library(gapminder)   

# ============================================
# Datos
# ============================================

# Cargamos el dataset gapminder
data("gapminder")

# Vista rápida de las primeras filas: incluye país, continente, año, 
# esperanza de vida, población y PIB per cápita
head(gapminder)

# ============================================
# Gráfica estática
# ============================================

# Calculamos el promedio de esperanza de vida por año y continente,
# y graficamos su evolución en el tiempo (una línea por continente)
gapminder %>% 
  group_by(year, continent) %>% 
  summarise(mean_life = mean(lifeExp)) %>%     # Promedio de lifeExp por grupo
  ggplot(aes(x = year,
             y = mean_life,
             colour = continent)) +             # Color distinto para cada continente
  geom_line()

# ============================================
# Animación básica
# ============================================

# Mismo gráfico anterior, pero animado: las líneas se van "revelando" 
# progresivamente a medida que avanza el año
gapminder %>% 
  group_by(year, continent) %>% 
  summarise(mean_life = mean(lifeExp)) %>% 
  ggplot(aes(x = year,
             y = mean_life,
             colour = continent)) +
  geom_line() +
  transition_reveal(year)   

# ============================================
# Versión mejorada de la animación
# ============================================

gapminder %>% 
  group_by(year, continent) %>% 
  summarise(mean_life = mean(lifeExp)) %>% 
  ggplot(aes(x = year,
             y = mean_life,
             colour = continent)) +
  geom_line(size = 2) +                 # Líneas más gruesas para mejor visibilidad
  geom_point(size = 4) +                # Puntos en cada valor, resaltan el "frente" de la animación
  labs(title = "Esperanza de vida en {frame_along}",  
       # {frame_along} es una variable especial de gganimate:
       # muestra dinámicamente el valor actual de 'year' en el título mientras se reproduce la animación
       x = "Fecha",
       y = "Años de vida") +
  theme_minimal() +                     
  transition_reveal(year)               # Anima revelando progresivamente los datos a lo largo del año