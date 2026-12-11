## Análisis para la Neuropatia optica hereditaria de Leber

# Hipotesis

# Justificación biológica: La Neuropatía ópitca hereditaria de Lebe es una patología mitocondrial cuya transmisión 
# se produce exclusivamente por vía materna. Por ello, se plantea que el perfil 
# clínico y demográfico del paciente no debe condicionar la herencia del gen.

# Hipótesis nula: La edad, el género y los parámetros analíticos sanguíneos 
# (glóbulos rojos y glóbulos blancos) de los pacientes con esta enfermedad no están 
# relacionados con la presencia del gen hereditario materno.

# Hipótesis alternativa: Al menos una de estas variables demográficas o 
# analíticas si está asociada con la presencia del gen hereditario materno.

## Cargar y filtrar por neuropatia

library(dplyr)
library(ggplot2)
library(readr)

datos <- read.csv("train_genetic_disorders.csv/data_seleccion_limpio.csv")

datos_leber <- datos[datos$Disorder.Subclass == "Leber's hereditary optic neuropathy", ]

## 1. Descripcion básica y gráficos para cada variable
## Vamos a conocer cómo se comportan nuestras variables por separado
##Ver si hay valores extremos atípicos o qué categoria predomina

summary(datos_leber) # Resumen general

# Tabla de frecuencias absolutas para:

table(datos_leber$Gender)
table(datos_leber$Genes.in.mother.s.side)
table(datos_leber$Paternal.gene)

# Gráficos de barra

datos_leber %>%
  ggplot(aes(x= Gender))+
  geom_bar()+
  labs(x= "Género", y= "Frecuencia")

datos_leber %>%
  ggplot(aes(x="Pacientes", y= Patient.Age))+
  geom_boxplot()+
  labs(x= "", y= "Edad (años)")

datos_leber %>%
  ggplot(aes(x= Genes.in.mother.s.side))+
  geom_bar()+
  labs(x= "Gen materno", y= "Frecuencia")

datos_leber %>%
  ggplot(aes(x= Paternal.gene))+
  geom_bar()+
  labs(x= "Gen paterno", y= "Frecuencia")

datos_leber %>%
  ggplot(aes(x= "Pacientes", y= Blood.cell.count..mcL.))+
  geom_boxplot()+
  labs(x= "", y= "Glóbulos rojos (mcL)")

datos_leber %>%
  ggplot(aes(x="Pacientes", y= White.Blood.cell.count..thousand.per.microliter.))+
  geom_boxplot()+
  labs(x= "", y= "Glóbulos blancos (miles/ul)")

# Antes de hacer los siguientes test y modelo glm, se preparan
# las variables categóricas como factores y fijamos 'No' como categoría
# de referencia para que el modelo glm evalúe la probabilidad de 'Yes'
# (es decir, de presentar el gen) frente a 'No'.

datos_leber <- datos_leber %>%
  mutate(
    Gender = as.factor(Gender),
    Genes.in.mother.s.side = relevel(as.factor(Genes.in.mother.s.side), ref = "No"),
    Paternal.gene = relevel(as.factor(Paternal.gene), ref = "No"))

# Test de independencia (chisq.test)

# Extraer vectores de las variables categóricas

valores_maternos <- datos_leber %>%
  pull(Genes.in.mother.s.side)

valores_paternos <- datos_leber %>%
  pull(Paternal.gene)

valores_genero <- datos_leber %>%
  pull(Gender)

# Gráfica y test de independencia gen materno vs gen paterno

datos_leber %>%
  ggplot(aes(x = Genes.in.mother.s.side, fill = Paternal.gene)) +
  geom_bar(position = "fill") +
  labs(x = "Gen materno", y = "porcentaje %") +
  theme_minimal()

chisq_genes <- chisq.test(valores_maternos, valores_paternos)
print(chisq_genes)

# Gráfica y test de independencia para gen materno vs género

datos_leber %>%
  ggplot(aes(x = Genes.in.mother.s.side, fill = Gender)) +
  geom_bar(position = "fill") +
  labs(x = "Gen materno", y = "porcentaje %") +
  theme_minimal()

chisq_madre_genero <- chisq.test(valores_maternos, valores_genero)
print(chisq_madre_genero)

# Gráfica y test de independencia para gen paterno vs genero

datos_leber %>%
  ggplot(aes(x = Paternal.gene, fill = Gender)) +
  geom_bar(position = "fill") +
  labs(x = "Gen paterno", y = "porcentaje %") +
  theme_minimal()

chisq_padre_genero <- chisq.test(valores_paternos, valores_genero)
print(chisq_padre_genero)

#No existe asociación, p valor >0.05, rechazamos la hipotesis alternativa
#y aceptamos la hipotesis nula

# Comparación de grupos (t.test)
# Gráfico edad vs gen materno

datos_leber %>%
  ggplot(aes(x = Genes.in.mother.s.side, y = Patient.Age, color = Genes.in.mother.s.side)) +
  geom_boxplot(show.legend = FALSE, outlier.shape = NA) +
  geom_jitter(width = 0.3, alpha = 0.4) +
  labs(x = "Gen materno", y = "Edad (años)") +
  theme_minimal() +
  theme(legend.position = "none")

# Gráfico edad vs gen paterno

datos_leber %>%
  ggplot(aes(x = Paternal.gene, y = Patient.Age, color = Paternal.gene)) +
  geom_boxplot(show.legend = FALSE, outlier.shape = NA) +
  geom_jitter(width = 0.3, alpha = 0.4) +
  labs(x = "Gen paterno", y = "Edad (años)") +
  theme_minimal() +
  theme(legend.position = "none")

# Gráfico células sanguíneas vs gen materno

datos_leber %>%
  ggplot(aes(x = Genes.in.mother.s.side, y = Blood.cell.count..mcL., color = Genes.in.mother.s.side)) +
  geom_boxplot(show.legend = FALSE, outlier.shape = NA) +
  geom_jitter(width = 0.3, alpha = 0.4) +
  labs(x = "Gen materno", y = "Células sanguíneas (mcL)") +
  theme_minimal() +
  theme(legend.position = "none")

# Gráfico células sanguineas vs gen paterno

datos_leber %>%
  ggplot(aes(x = Paternal.gene, y = Blood.cell.count..mcL., color = Paternal.gene)) +
  geom_boxplot(show.legend = FALSE, outlier.shape = NA) +
  geom_jitter(width = 0.3, alpha = 0.4) +
  labs(x = "Gen paterno", y = "Células sanguíneas (mcL)") +
  theme_minimal() +
  theme(legend.position = "none")

# Gráfico glóbulos blancos vs gen materno

datos_leber %>%
  ggplot(aes(x = Genes.in.mother.s.side, y = White.Blood.cell.count..thousand.per.microliter., color = Genes.in.mother.s.side)) +
  geom_boxplot(show.legend = FALSE, outlier.shape = NA) +
  geom_jitter(width = 0.3, alpha = 0.4) +
  labs(x = "Gen materno", y = "Glóbulos blancos miles/ul") +
  theme_minimal() +
  theme(legend.position = "none")

# Gráfico glóbulos blancos vs gen paterno

datos_leber %>%
  ggplot(aes(x = Paternal.gene, y = White.Blood.cell.count..thousand.per.microliter., color = Paternal.gene)) +
  geom_boxplot(show.legend = FALSE, outlier.shape = NA) +
  geom_jitter(width = 0.3, alpha = 0.4) +
  labs(x = "Gen paterno", y = "Glóbulos blancos miles/ul") +
  theme_minimal() +
  theme(legend.position = "none")

# Extraemos vectores numéricos

edad <- datos_leber %>%
  pull(Patient.Age)

c_sanguineas <- datos_leber %>%
  pull(Blood.cell.count..mcL.)

g_blancos <- datos_leber %>%
  pull(White.Blood.cell.count..thousand.per.microliter.)

# t.test para gen materno

t.test(edad ~ valores_maternos)
t.test(c_sanguineas ~ valores_maternos)
t.test(g_blancos ~ valores_maternos)

# t.test para gen paterno

t.test(edad ~ valores_paternos)
t.test(c_sanguineas ~ valores_paternos)
t.test(g_blancos ~ valores_paternos)

#Nada, no existe relación con heredar el gen materno (ni paterno) para la neuropatia optica, se acepta la hipotesis nula

# Las pruebas de correlacion y lm se han omitido debido a que mi variable respuesta 'genes.in.mother.s.side' es
# una variable categorica (Yes/No), por lo que para responder a la hipotesis principal
# vamos a finalizar con glm (modelo de regresión logístico) ya que es lo más coherente:
# El objetivo es explicar/comprobar si hay asociación haciendo un
# ajuste del modelo usando glm y summary.

# glm para el gen materno

modelo_glm_madre <- glm(Genes.in.mother.s.side ~ Patient.Age + Gender + 
                          Blood.cell.count..mcL. + 
                          White.Blood.cell.count..thousand.per.microliter., 
                        data = datos_leber, family = binomial)
summary(modelo_glm_madre)

# Conclusiones por cada análisis:

# 1.Conclusiones del análisis descriptivo:

# Predominio de la herencia materna: En la muestra analizada (n = 488 pacientes 
# con la enfermedad), se observa una clara predominancia de la presencia del gen por vía 
# materna ('Yes'), reflejando visualmente el patrón de transmisión mitocondrial.

# Perfil homogéneo: Las variables numéricas (edad, glóbulos rojos y glóbulos 
# blancos) muestran distribuciones estables sin valores extremos anómalos 
# relevantes, y el género se distribuye de forma equilibrada.

# 2.Conclusiones del test de independencia (chisq.test):

# Todos los cruces entre el gen materno, el gen paterno y el género arrojaron 
# valores de p > 0.05.

# Interpretación: No se rechaza la hipótesis nula. La presencia del gen 
# hereditario materno es independiente del sexo biológico y del gen paterno.

# 3.Conclusiones de la comparación de grupos (t.test):

# Al comparar las medias de edad, glóbulos rojos y glóbulos blancos según la 
# presencia ('Yes') o ausencia ('No') del gen materno (y paterno), todos los 
# contrastes obtuvieron valores de p > 0.05.

# Interpretación: No se rechaza la hipótesis nula. Los parámetros hematológicos 
# y la edad no varían significativamente en función de haber heredado el gen.

# 4.Conclusiones del m.odelo de regresión logístico (glm):

# Justificación: Dado que la variable respuesta (Genes.in.mother.s.side) es 
# binaria ('Yes'/'No') y la enfermedad es mitocondrial de transmisión materna, 
# se ajustó un modelo glm binomial, omitiendo el lm, la correlación y el modelo 
# para el gen paterno.

# Resultados: Ninguna variable resultó estadísticamente significativa: edad 
# (p = 0.755), género femenino (p = 0.090), género masculino (p = 0.710), 
# glóbulos rojos (p = 0.949) y glóbulos blancos (p = 0.199). La mínima reducción 
# entre la desviación nula (530.55) y la residual (525.72) confirma la ausencia 
# de capacidad predictiva.

# Conclusión general del proyecto

# De manera global, los resultados obtenidos nos permiten no rechazar la hipótesis nula:
# la edad, el género y los parámetros analíticos sanguíneos no están 
# asociados con la herencia del gen materno en pacientes con Neuropatía óptica hereditaria de Leber,
# (p > 0.05 en todas las pruebas bivariantes y en el modelo multivariante glm). 
# Este hallazgo es plenamente coherente con la biología de la enfermedad: al ser 
# un trastorno mitocondrial de transmisión exclusivamente materna, la herencia 
# del gen ocurre de manera independiente a las características clínicas, 
# hematológicas o al sexo biológico del individuo (aunque clínicamente los 
# varones presenten una mayor penetrancia o expresión de los síntomas visuales).  


