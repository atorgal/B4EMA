
# 1. ESTADÍSTICOS DESCRIPTIVOS BÁSICOS (CÁNCER)
#----------------------------------

# Filtramos la base de datos limpia para quedarnos solo con los pacientes de Cáncer
# y calculamos media, mediana y desviación estándar (sd) de las variables numéricas.
# na.rm = TRUE ignora posibles celdas vacías (NA) para que R no devuelva error/NA.
cancer_analisis <- datos_limpios %>%
  filter(Disorder.Subclass == "Cancer") %>% 
  summarise(
    edad_media = mean(Patient.Age, na.rm = TRUE),
    edad_mediana = median(Patient.Age, na.rm = TRUE),
    edad_sd = sd(Patient.Age, na.rm = TRUE),
    wbc_media = mean(White.Blood.cell.count..thousand.per.microliter., na.rm = TRUE),
    wbc_mediana = median(White.Blood.cell.count..thousand.per.microliter., na.rm = TRUE),
    wbc_sd = sd(White.Blood.cell.count..thousand.per.microliter., na.rm = TRUE),
    rbc_media = mean(Blood.cell.count..mcL., na.rm = TRUE),
    rbc_mediana = median(Blood.cell.count..mcL., na.rm = TRUE),
    rbc_sd = sd(Blood.cell.count..mcL., na.rm = TRUE)
  )

# knitr::kable() formatea el resumen anterior como una tabla limpia en el informe HTML/PDF
knitr::kable(
  head(cancer_analisis),
  align = "c",
  caption = "Tabla 2. Cálculo de distintas variables en el Cancer."
)


# 2. RELACIÓN ENTRE HERENCIA MATERNA Y PATERNA (GRÁFICO + CONTRASTES)
#-------------------------------------------

# Creamos un subconjunto con todas las columnas pero solo de pacientes con Cáncer
cancer_herencia <- datos_limpios %>% 
  filter(Disorder.Subclass == "Cancer")

# Gráfico de barras apiladas al 100% (position = "fill") para comparar proporciones
# de herencia paterna dentro de cada categoría de variante materna
cancer_herencia %>% 
  ggplot(aes(x = Genes.in.mother.s.side, fill = Paternal.gene)) +
  geom_bar(position = "fill", alpha = 0.9) +                 # Barras en proporción (0 a 1)
  scale_y_continuous(labels = scales::percent) +             # Eje Y expresado en % (0% a 100%)
  scale_fill_viridis_d(option = "viridis") +                 # Paleta de colores accesible
  labs(
    title = "Herencia paterna según variante materna\nen pacientes con Cáncer",
    x = "Variante en genes maternos",
    y = "Porcentaje de pacientes (%)",
    fill = "Gen paterno"
  ) +
  theme_minimal()                                            # Fondo limpio sin cuadrícula pesada

# table() crea la tabla de contingencia cruzando las frecuencias absolutas de ambas variables
tabla_herencia <- table(
  Materno = cancer_herencia$Genes.in.mother.s.side,
  Paterno = cancer_herencia$Paternal.gene
)
print(tabla_herencia)

# Prueba exacta de Fisher (recomendada por tener muestra pequeña y casillas con < 5 casos)
fisher.test(tabla_herencia) 

# Prueba de Chi-cuadrado como contraste complementario
chisq.test(tabla_herencia) 


# 3. DISTRIBUCIÓN DE GLÓBULOS BLANCOS SEGÚN VARIANTES GENÉTICAS
# -------------------------------------

# Curva de densidad superpuesta (geom_density) para ver cómo se distribuyen los
# glóbulos blancos según haya o no variante materna (alpha = 0.5 da transparencia)
cancer_herencia %>% 
  ggplot(aes(x = White.Blood.cell.count..thousand.per.microliter.,
             fill = Genes.in.mother.s.side)) + 
  scale_fill_viridis_d(option = "viridis") +
  geom_density(alpha = 0.5) +  
  labs(x = "Glóbulos blancos (miles / µl)", 
       y = "Densidad") +
  theme_minimal()

# Misma curva de densidad pero separando por la presencia o ausencia de gen paterno
cancer_herencia %>% 
  ggplot(aes(x = White.Blood.cell.count..thousand.per.microliter.,
             fill = Paternal.gene)) + 
  scale_fill_viridis_d(option = "viridis") +
  geom_density(alpha = 0.5) +  
  labs(x = "Glóbulos blancos (miles / µl)", 
       y = "Densidad") +
  theme_minimal()

# Prueba t de Student (t.test) para comparar si la media de glóbulos blancos
# cambia significativamente entre pacientes con y sin variante materna
t_materno <- t.test(
  White.Blood.cell.count..thousand.per.microliter. ~ Genes.in.mother.s.side,
  data = cancer_herencia
)
t_materno

# Prueba t de Student para comparar la media de glóbulos blancos según variante paterna
t_paterno <- t.test(
  White.Blood.cell.count..thousand.per.microliter. ~ Paternal.gene,
  data = cancer_herencia
)
t_paterno



# 4. MODELO LINEAL GENERALIZADO (GLM) Y SELECCIÓN POR AIC
# -----------------------------------

# Preparamos el dataset completo (datos_limpios) creando una variable respuesta binaria:
# 1 = paciente con Cáncer, 0 = paciente con otro trastorno. Convertimos genes a factor.
datos_glm_cancer <- datos_limpios %>%
  mutate(
    es_cancer = ifelse(Disorder.Subclass == "Cancer", 1, 0),
    Genes.in.mother.s.side = as.factor(Genes.in.mother.s.side),
    Paternal.gene = as.factor(Paternal.gene)
  )

# Ajustamos el GLM binomial (regresión logística) para evaluar el efecto conjunto
# de todas las variables de la hipótesis sobre la probabilidad de tener Cáncer
modelo_glm_cancer <- glm(
  es_cancer ~ Patient.Age +
    Genes.in.mother.s.side +
    Paternal.gene +
    White.Blood.cell.count..thousand.per.microliter. +
    Blood.cell.count..mcL.,
  data = datos_glm_cancer,
  family = binomial()
)

# summary() muestra los coeficientes (Estimate), error estándar, valor z y p-valores
summary(modelo_glm_cancer)

# Calculamos el AIC (Criterio de Información de Akaike) del modelo completo
AIC(modelo_glm_cancer)

# Creamos un modelo reducido dejando solo las variables que salieron significativas
modelo_glm_cancer_reducido <- glm(
  es_cancer ~ Genes.in.mother.s.side + Paternal.gene,
  data = datos_glm_cancer,
  family = binomial(link = "logit")
)

# Comparamos el AIC de ambos modelos (el menor AIC indica mejor equilibrio ajuste/sencillez)
AIC(modelo_glm_cancer, modelo_glm_cancer_reducido)

# step() hace una selección automática paso a paso (hacia delante y atrás) buscando
# el modelo óptimo con el menor AIC posible
modelo_pasoapaso_cancer <- step(modelo_glm_cancer, direction = "both", trace = FALSE)
summary(modelo_pasoapaso_cancer)