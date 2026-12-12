**B4. Predict the genetic disorders dataset-of genomes**
================
Elena Montero Solis, Marta Pedraza Ramírez y Alba Tortosa Galvín
2026-12-12

- [1 **Introducción**.](#1-introducción)
  - [1.1 Contexto y origen de los
    datos.](#11-contexto-y-origen-de-los-datos)
  - [1.2 Enfermedades objeto de
    estudio.](#12-enfermedades-objeto-de-estudio)
  - [1.3 Selección de variables y estructura del dataset
    limpio.](#13-selección-de-variables-y-estructura-del-dataset-limpio)
- [2 **Hipótesis**.](#2-hipótesis)
  - [2.1 **Hipótesis para la Neuropatía Óptica Hereditaria de
    Leber:**](#21-hipótesis-para-la-neuropatía-óptica-hereditaria-de-leber)
  - [2.2 **Hipótesis para el Cáncer:**](#22-hipótesis-para-el-cáncer)
- [3 **Materiales y métodos**.](#3-materiales-y-métodos)
  - [3.1 **Materiales**](#31-materiales)
  - [3.2 **Métodos**](#32-métodos)
  - [3.3 Modelo lineal generalizado (GLM) para el
    Cáncer](#33-modelo-lineal-generalizado-glm-para-el-cáncer)
  - [3.4 Conclusión general para el
    Cáncer](#34-conclusión-general-para-el-cáncer)
  - [3.5 Modelo lineal generalizado (GLM) para la Neuropatía óptica
    hereditaria de
    Leber.](#35-modelo-lineal-generalizado-glm-para-la-neuropatía-óptica-hereditaria-de-leber)
  - [3.6 Conclusión general para la Neuropatía óptica hereditaria de
    Leber.](#36-conclusión-general-para-la-neuropatía-óptica-hereditaria-de-leber)

|  |
|:--:|
| <img src="Imagenes/Logo_UCO.png" style="width:20.0%" /> Curso 2026/2027 <img src="Imagenes/Logo_FacCiencias.png" style="width:27.0%" /> |
| <br><br> |
| Asignatura: Computación, |
| interpretación y |
| presentación de datos en |
| Biología |

------------------------------------------------------------------------

# 1 **Introducción**.

Los **trastornos genéticos** constituyen un amplio grupo de patologías
originadas por mutaciones en el ADN o por alteraciones en el número y la
estructura de los cromosomas. Debido a que muchas de estas afecciones
presentan patrones de transmisión hereditaria complejos y
manifestaciones clínicas que pueden solaparse, el estudio conjunto de
los antecedentes familiares y los parámetros analíticos resulta
fundamental para comprender su aparición y mejorar su diagnóstico
temprano.

## 1.1 Contexto y origen de los datos.

Para desarrollar este proyecto, hemos empleado el dataset clínico
***Predict the genetic disorders dataset-of-genomes***, obtenido de la
plataforma abierta *Kaggle*. Este conjunto reúne registros demográficos,
hereditarios, clínicos y de laboratorio de pacientes pediátricos,
divididos originalmente en dos archivos `.csv`:

- **`test_genetic_disorders.csv`**: contiene variables clínicas y de
  identificación, pero carece de las etiquetas diagnósticas finales.
- **`train_genetic_disorders.csv`**: incluye tanto las variables
  explicativas como el diagnóstico real confirmado (*Genetic Disorder* y
  *Disorder Subclass*).

Teniendo en cuenta que nuestro objetivo es explorar asociaciones reales
entre factores genéticos, clínicos y diagnósticos, **trabajamos
exclusivamente con el conjunto de entrenamiento
(`train_genetic_disorders.csv`)**, que cuenta originalmente con 22.083
observaciones y 45 variables.

## 1.2 Enfermedades objeto de estudio.

Tras analizar los registros del dataset original, aplicamos un doble
criterio metodológico para seleccionar las patologías de estudio:

1.  **Criterio de calidad de datos (menor porcentaje de valores
    ausentes)**: seleccionamos las dos subclases diagnósticas
    (`Disorder.Subclass`) que presentaban la menor proporción de celdas
    vacías o valores perdidos (`NA`) en todo el dataset: el **Cáncer**
    (4,59 % de datos ausentes) y la **Neuropatía óptica hereditaria de
    Leber** (4,91 % de datos ausentes).
2.  **Criterio de representatividad muestral y especificidad clínica**:
    tras eliminar las filas incompletas, obtuvimos una muestra final de
    **567 pacientes** (`79` con cáncer y `488` con neuropatía óptica).
    Debido a que la categoría *“Cancer”* agrupa múltiples tipos
    tumorales sin especificar el subtipo concreto y cuenta con un tamaño
    muestral reducido ($n = 79$), la abordaremos mediante un análisis
    descriptivo básico, centrando el estudio estadístico principal en la
    **Neuropatía óptica hereditaria de Leber** ($n = 488$), que ofrece
    mayor robustez y especificidad biológica.

A nivel biomédico, ambas patologías representan modelos distintos de
herencia y predisposición genética:

- **Cáncer (`Cancer`)**: es una enfermedad multifactorial compleja en la
  que intervienen tanto alteraciones genéticas heredadas en genes de
  susceptibilidad como factores ambientales e inestabilidad genómica
  ([Vessey et al. 1999](#ref-Genetic_disorder_cancer); [Pérez-Ramı́rez et
  al. 2020](#ref-Cancer_hospital_mexico)). La identificación de
  antecedentes familiares en línea materna o paterna resulta clave para
  detectar síndromes de predisposición hereditaria y establecer
  estrategias de prevención precoz ([LOS
  2012](#ref-Consenso_cancer_sociedad_española)).
- **Neuropatía óptica hereditaria de Leber
  (`Leber's hereditary optic neuropathy`, LHON)**: es una enfermedad
  neurodegenerativa de **herencia mitocondrial** caracterizada por la
  pérdida aguda de la visión central debido a la degeneración de las
  células ganglionares de la retina ([Man et al.
  2002](#ref-Leber_hereditary_optic_neuropathy)). Clásicamente afecta
  con mayor frecuencia a varones jóvenes y presenta una marcada
  penetrancia incompleta, donde la edad de inicio y la expresión clínica
  están moduladas por factores genéticos y ambientales adicionales
  ([Santiesteban-Freixas et al.
  1999](#ref-Manifestaciones_e_identificacion_Leber); [Hedström et al.
  2026](#ref-Cohorte_Swedish)).

## 1.3 Selección de variables y estructura del dataset limpio.

De las 45 variables originales, realizamos una criba para conservar las
**7 variables** con menor tasa de ausencia de datos y mayor relevancia
clínica con el fin de explicar ambas patologías:

| Variable | Tipo | Descripción biológica y clínica |
|:---|:---|:---|
| `Disorder.Subclass` | Categórica | Diagnóstico específico del paciente (*Cancer* o *Leber’s hereditary optic neuropathy*). |
| `Patient.Age` | Numérica | Edad del paciente registrada en el momento del estudio (en años). |
| `Gender` | Categórica | Sexo biológico del paciente (*Male* / *Female*). |
| `Genes.in.mother.s.side` | Categórica | Presencia de defectos genéticos heredados por vía materna (*Yes* / *No*). |
| `Paternal.gene` | Categórica | Presencia de alteraciones genéticas en la línea familiar paterna (*Yes* / *No*). |
| `Blood.cell.count..mcL.` | Numérica | Recuento total de células sanguíneas por microlitro ($\text{mcL}$). |
| `White.Blood.cell.count..thousand.per.microliter.` | Numérica | Recuento de leucocitos o glóbulos blancos (miles por microlitro). |

### 1.3.1 Cargar *Libraries* y *Dataset* limpio.

A continuación, cargamos los paquetes necesarios para realizar el
informe además del conjunto de datos depurado
(`data_seleccion_limpio.csv`) y mostramos su estructura y primeras
observaciones:

``` r
library(usethis)
library(gitcreds)
library(ggplot2)
library(dplyr)
library(knitr)
```

Importar dataset limpio (usamos row.names = 1 para eliminar la primera
columna que no tiene información de nuestras variables).

``` r
datos_limpios <- read.csv("train_genetic_disorders.csv/data_seleccion_limpio.csv", row.names = 1)
```

### 1.3.2 Estructura general de las variables.

``` r
knitr::kable(
  head(datos_limpios, 10),
  align = "c",
  caption = "Tabla 1. Primeras 10 observaciones del conjunto de datos depurado (n = 567).", row.names = FALSE
)
```

| Disorder.Subclass | Patient.Age | Gender | Genes.in.mother.s.side | Paternal.gene | Blood.cell.count..mcL. | White.Blood.cell.count..thousand.per.microliter. |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| Cancer | 11 | Male | Yes | Yes | 4.720703 | 4.098210 |
| Leber’s hereditary optic neuropathy | 11 | Male | Yes | No | 5.073391 | 8.605348 |
| Leber’s hereditary optic neuropathy | 10 | Female | Yes | Yes | 5.067562 | 3.494528 |
| Cancer | 13 | Female | Yes | No | 4.970531 | 10.711108 |
| Leber’s hereditary optic neuropathy | 13 | Female | Yes | Yes | 4.805143 | 3.756223 |
| Leber’s hereditary optic neuropathy | 0 | Female | No | No | 4.906732 | 4.859230 |
| Leber’s hereditary optic neuropathy | 2 | Male | No | No | 4.946925 | 9.949413 |
| Cancer | 12 | Male | Yes | No | 5.015183 | 3.480522 |
| Cancer | 4 | Ambiguous | No | No | 4.688240 | 11.531087 |
| Leber’s hereditary optic neuropathy | 8 | Male | Yes | No | 4.577999 | 6.573182 |

Tabla 1. Primeras 10 observaciones del conjunto de datos depurado (n =
567).

Como se observa, el conjunto final consta de **567** pacientes y **7**
variables completamente libres de valores perdidos (0 datos ausentes),
lo que garantiza la validez de los análisis gráficos y contrastes
estadísticos posteriores.

# 2 **Hipótesis**.

Neuropatía óptica -\> Edad, variantes de la madre, género y glóbulos
blancos Cáncer -\> edad, variantes maternos y paternos, recuento de
glóbulos blancos y células sanguíneas

## 2.1 **Hipótesis para la Neuropatía Óptica Hereditaria de Leber:**

### 2.1.1 **Justificación biológica:**

La neuropatía óptica hereditaria de Leber es un trastorno mitocondrial
de transmisión exclusivamente materna, por lo que el perfil clínico y
demográfico no debería condicionar la herencia del gen.

### 2.1.2 **Hipótesis nula:**

La edad, el género y los recuentos sanguíneos no están asociados con
presentar el gen hereditario materno.

### 2.1.3 **Hipótesis alternativa:**

Al menos una de estas variables sí se relaciona con la presencia del gen
materno.

## 2.2 **Hipótesis para el Cáncer:**

### 2.2.1 **Hipótesis nula:**

No existe relación estadísticamente significativa entre las variables
edad, variantes en genes maternos y paternos, recuento de glóbulos
blancos y células sanguíneas sobre el Cáncer.

### 2.2.2 **Hipótesis alternativa:**

Existe relación estadísticamente significativa entre las variables edad,
variantes en genes maternos y paternos, recuento de glóbulos blancos y
células sanguíneas sobre el Cáncer.

# 3 **Materiales y métodos**.

## 3.1 **Materiales**

Este trabajo se ha realizado a partir del conjunto de datos original
[train_genetic_disorcers.csv](https://www.kaggle.com/datasets/aibuzz/predict-the-genetic-disorders-datasetof-genomes/data?select=train_genetic_disorders.csv)
obtenido en la plataforma pública
[Kaggle](https://www.kaggle.com/datasets). El archivo contiene un amplio
conjunto de variables demográficas (como la edad o el género), clínica
(como la presencia de distintos síntomas registrados), analítica (como
los recuentos celulares en sangre y leucocitos) y genética o de
antecedentes familiares (como la herencia materna y paterna y la
presencia de genes heredados del progenitor), además de las variables
objetivo de clasificación diagnóstica `Genetic.Disorder` y
`Disorder.Subclass`.

A partir de este conjunto de datos inicial y tras una criba previa de
valores ausentes, se generó un archivo .csv limpio y filtrado con un
total de 567 registros correspondientes y las subclases *Leber’s
hereditary optic neuropathy* con 488 casos y *Cancer* con 79 casos,
conservando únicamente las variables seleccionadas para el análisis.

- **`Disorder.Subclass`** : subclase del trastorno genético estudiado.

- **`Patient.Age`**: edad del paciente (variable numérica entera).

- **`Gender`**: género registrado para el paciente.

- **`Genes.in.mother.s.side`**: indica si se registra implicación
  genética por vía materna.

- **`Paternal.gene`**: indica si se registra implicación de algún gen de
  origen paterno.

- **`Blood.cell.count..mcL`**: recuento de células sanguíneas en
  microlitros (variable numérica entera)

- **`White.Blood.cell.coun..thousand.per.microliter.`**: recuento de
  leucocitos o glóbulos blancos en miles por microlitro (variable
  numérica continua).

El archivo reúne tanto variables categóricas como numéricas sobre una
muestra pediátrica de entre 0 y 14 años (con una media de 6.9 años).
Todo el manejo de datos y la redacción se han desarollado en R y R
Markdown (apoyándonos en paquetes como dplyr, knitr y ggplot2).

## 3.2 **Métodos**

### 3.2.1 Análisis estadísticos básicos para el Cáncer

Para caracterizar el subconjunto de pacientes diagnosticado con cáncer
(n = 79), se calculó en primer lugar la media, mediana y desviación
estándar de las variables numéricas continuas y discretas incluidas en
el estudio: la edad del paciente (`Patient.Age`), el recuento de células
sanguíneas (`Blood.cell.count..mcL`) y el recuento de glóbulos blancos
(`White.Blood.cell.count..thousand.per.microliter`).

Este resumen permite observar tanto la tendencia central como la
dispersión de cada variable dentro del grupo, contrastando media y
mediana para detectar posibles asimetrías o valores extremos antes de
realizar comparaciones entre subgrupos.

``` r
knitr::kable(
  head(cancer_analisis),
  align = "c",
  caption = "Tabla 2. Cálculo de distintas variables en el Cancer."
)
```

| edad_media | edad_mediana | edad_sd | wbc_media | wbc_mediana | wbc_sd | rbc_media | rbc_mediana | rbc_sd |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| 7.518987 | 8 | 4.131991 | 7.775196 | 7.401852 | 2.80978 | 4.869759 | 4.886117 | 0.1763914 |

Tabla 2. Cálculo de distintas variables en el Cancer.

Lo que esta tabla representa es:

- La edad se distribuye de manera equilibrada dentro de la muestra, ya
  que la mediana y la media tienen unos valores similares.

- En los glóbulos blancos la media y la mediana son ligeramente
  desiguales, lo que sugiere que algunos apcientes tienen unos datos más
  altos que otros.

- En las células sanguíneas todos los pacientes recogidos con cáncer
  tienen una cantidad similar, lo que sugiere unan falta de variabilidad
  entre los individuos en cuanto a las células sanguíneas.

#### 3.2.1.1 Relación entre la herencia genética materna y paterna.

Para comprobar si los pacientes con cáncer que presentan variantes
genéticas por vía materna (`Genes.in.mother.s.side`) suelen coincidir
también con variantes por vía paterna (`Paternal.gene`) o si ambas vías
aparecen habitualmente por separado, se elaboró un diagrama de barras
apiladas en porcentajes junto con su tabla de contingencia.

Representar los datos en proporciones (0–100 %) permite comparar de
forma directa el peso relativo de la herencia paterna dentro de cada
categoría materna, evitando que las diferencias en el tamaño de cada
grupo distorsionen la lectura visual.

``` r
cancer_herencia %>% 
  ggplot(aes(x = Genes.in.mother.s.side, fill = Paternal.gene)) +
  geom_bar(position = "fill", alpha = 0.9) +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_viridis_d(option = "viridis") + 
  labs(
    title = "Herencia paterna según variante materna\nen pacientes con Cáncer",
    x = "Variante en genes maternos",
    y = "Porcentaje de pacientes (%)",
    fill = "Gen paterno"
  ) +
  theme_minimal()
```

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/gráfico_1-1.png" alt="Gráfico 1. Gráfico de barras apliadas en proporciones (100%)"  />
<p class="caption">

Gráfico 1. Gráfico de barras apliadas en proporciones (100%)
</p>

</div>

**ANÁLISIS**

``` r
tabla_herencia <- table(
  Materno = cancer_herencia$Genes.in.mother.s.side,
  Paterno = cancer_herencia$Paternal.gene
)
print(tabla_herencia)
```

    ##        Paterno
    ## Materno No Yes
    ##     No  46  11
    ##     Yes 20   2

En la tabla de contingencia y el gráfico resultante se observa que la
mayoría de los pacientes no registra variantes en ninguno de los dos
progenitores (**46 casos, 58,23 %**), mientras que cuando existe
implicación genética esta suele presentarse de forma aislada: **20
pacientes (25,32 %)** presentan únicamente variante materna y **11
pacientes (13,92 %)** únicamente variante paterna. Por el contrario, la
coincidencia simultánea de variantes maternas y paternas es minoritaria
(**2 casos, 2,53 %**), lo que en el gráfico de proporciones se traduce
en un porcentaje cercano al 9–10 % dentro del grupo con variante materna
frente a aproximadamente un 19–20 % de variante paterna entre quienes no
tienen variante materna.

``` r
fisher.test(tabla_herencia) 
```

    ## 
    ##  Fisher's Exact Test for Count Data
    ## 
    ## data:  tabla_herencia
    ## p-value = 0.3338
    ## alternative hypothesis: true odds ratio is not equal to 1
    ## 95 percent confidence interval:
    ##  0.0417783 2.2106729
    ## sample estimates:
    ## odds ratio 
    ##  0.4221833

``` r
chisq.test(tabla_herencia) 
```

    ## Warning in chisq.test(tabla_herencia): Chi-squared approximation may be
    ## incorrect

    ## 
    ##  Pearson's Chi-squared test with Yates' continuity correction
    ## 
    ## data:  tabla_herencia
    ## X-squared = 0.57508, df = 1, p-value = 0.4482

Al evaluar estadísticamente esta relación, el bajo número de
observaciones en la casilla conjunta (con una frecuencia esperada
inferior a 5) aconseja priorizar la **prueba exacta de Fisher**,
apoyándose en la prueba de **chi-cuadrado ($\chi^2$)** como complemento.
Tanto la prueba exacta de Fisher ($p = 0,3338$, *odds ratio* $= 0,42$)
como el contraste de chi-cuadrado ($p > 0,05$, con la correspondiente
advertencia de R por baja frecuencia esperada) indican que no existe
asociación estadísticamente significativa entre la herencia materna y la
paterna en los pacientes con cáncer analizados.

#### 3.2.1.2 Distribución del recuento de glóbulos blancos según los antecedentes genéticos

Una vez aislada la relación entre la herencia materna y paterna, el
siguiente objetivo dentro del grupo de pacientes con cáncer es evaluar
si la presencia de variantes genéticas influye en el recuento de
glóbulos blancos (`White.Blood.cell.count..thousand.per.microliter.`).

Para explorar visualmente si los pacientes con variante materna
(`Genes.in.mother.s.side`) o paterna (`Paternal.gene`) presentan niveles
de leucocitos disitntos respecto a quienes no tienen antecedentes
registrados, se representaron curvas de densidad superpuestas.

Dacdo que los subgrupos con variantes genéticas cuentan con un número
reducido de observaciones frente a los grupo sin variante, las curvas de
densidad permiten comparra de forma clara y continua dónde se concentran
los valroes más frecuentes y comprobar si ambas distribuciones se
solapan o se desplazan entre sí, sirviendo de base antes de aplicar el
contraste estadístico correspondiente.

``` r
cancer_herencia %>% 
  ggplot(aes(x = White.Blood.cell.count..thousand.per.microliter.,
             fill = Genes.in.mother.s.side)) + 
  scale_fill_viridis_d(option = "viridis") +
  geom_density(alpha = 0.5) +  
  labs(x = "Glóbulos blancos (miles / µl", 
       y = "Densidad", 
       ) +
  theme_minimal()
```

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/variante_materna-1.png" alt="Gráico 1: Distribución de glóbulos blancos según variante materna" width="60%" />
<p class="caption">

Gráico 1: Distribución de glóbulos blancos según variante materna
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/variante_paterna-1.png" alt="Gráico 2: Distribución de glóbulos blancos según variante paterna" width="60%" />
<p class="caption">

Gráico 2: Distribución de glóbulos blancos según variante paterna
</p>

</div>

En ambos gráficos se observa que las curvas de los pacientes con y sin
variante genética (tanto materna como paterna) se solapan casi por
completo a lo l argo de todo el rango de valores.

Aunque los grupos con variante genética (`Yes` en amarillo) muestran una
ligera mayor concentración en recuentos algo más bajos frente a quienes
no tienen variante (`No` en morado), las diferencias visuales son
pequeñas y ambas distribuciones comparten prácticamente el mismo rango,
por lo que no parece haber un cambio marcado en los niveles de glóbulos
blancos según los antecedentes.

**ANÁLISIS**

Para comprobar si las pequeñas diferencias visuales observadas en las
curvas de densidad entre los pacientes con y sin antecedentes tienen un
respaldo estadístico, se realiza un contraste de hipótesis comparando el
recuento medio de glóbulos blancos según la presencia o ausencia de
variantes materna y paternas.

Esto va a permitir confirmar de forma objetiva si la media de leucocitos
cambia significativamente entre ambos grupos o si las variantes en los
gráficos se deben simplemente a la variabilidfad natural de la muestra.
Para ello, usamos la prueba *t* de Student (`t.test()`).

``` r
t_materno <- t.test(
  White.Blood.cell.count..thousand.per.microliter. ~ Genes.in.mother.s.side,
  data = cancer_herencia
)
t_materno
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  White.Blood.cell.count..thousand.per.microliter. by Genes.in.mother.s.side
    ## t = 1.677, df = 37.388, p-value = 0.1019
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.2455022  2.6085185
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          8.104224          6.922715

Este código expresado, sería el mismo que usaríamos para realizar el
contraste con la variante paterna, pero utilizante la variable de
`Paternal.gene`.

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  White.Blood.cell.count..thousand.per.microliter. by Paternal.gene
    ## t = 0.095036, df = 15.885, p-value = 0.9255
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -1.894010  2.071689
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          7.789815          7.700976

En los resultados de la prueba para la **variante materna**, la media de
glóbulos blancos es de 8.10 miles/µL sin la variante (`No`) frente a
6.92 miles/µL con variante (`Yes`), pero esta diferencia no es
estadísticamente significativa ($p = 0,1019$), por lo que no puede
segurarse que la variante materna cambie los niveles de leucocitos.

En el caso de la **variante paterna**, las medias son prácticamente
iguales (7.79 miles/µL sin la variante frente a 7.70 miles/µL con
variante) y tampoco hay diferencia significativa ($p = 0,9255$).

Por lo que, los datos indican que tener variante genética materna o
paterna no modifica de forma clara ni significativa el recuento de
glóbulos blancos en estos pacientes con cáncer.

## 3.3 Modelo lineal generalizado (GLM) para el Cáncer

Para evaluar de forma conjunta si la edad, la presencia de varaintes
genéticas maternas y paternas, el recuento de glóbulos blancos y el
recuento de células sanguíneas se asocian con la presencia de Cáncer
dentro del conjunto de datos depurado (`datos_limpios`), se ajustó un
**modelo lineal generalizado (GLM) de familia binomial**.

A diferencia de los contrastes bivariantes anteriores, esto va a
permitir estimar el efecto de cada variable controlando simultáneamente
el resto de predictores incluidos en la hipótesis.

    ## 
    ## Call:
    ## glm(formula = es_cancer ~ Patient.Age + Genes.in.mother.s.side + 
    ##     Paternal.gene + White.Blood.cell.count..thousand.per.microliter. + 
    ##     Blood.cell.count..mcL., family = binomial(), data = datos_glm_cancer)
    ## 
    ## Coefficients:
    ##                                                  Estimate Std. Error z value
    ## (Intercept)                                       3.59660    3.95271   0.910
    ## Patient.Age                                       0.02476    0.03363   0.736
    ## Genes.in.mother.s.sideYes                        -2.13549    0.29068  -7.346
    ## Paternal.geneYes                                 -2.12063    0.33487  -6.333
    ## White.Blood.cell.count..thousand.per.microliter.  0.03530    0.05240   0.674
    ## Blood.cell.count..mcL.                           -0.80672    0.80427  -1.003
    ##                                                  Pr(>|z|)    
    ## (Intercept)                                         0.363    
    ## Patient.Age                                         0.462    
    ## Genes.in.mother.s.sideYes                        2.03e-13 ***
    ## Paternal.geneYes                                 2.41e-10 ***
    ## White.Blood.cell.count..thousand.per.microliter.    0.501    
    ## Blood.cell.count..mcL.                              0.316    
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## (Dispersion parameter for binomial family taken to be 1)
    ## 
    ##     Null deviance: 457.85  on 566  degrees of freedom
    ## Residual deviance: 331.81  on 561  degrees of freedom
    ## AIC: 343.81
    ## 
    ## Number of Fisher Scoring iterations: 6

``` r
AIC(modelo_glm_cancer)
```

    ## [1] 343.8093

``` r
modelo_glm_cancer_reducido <- glm(
  es_cancer ~ Genes.in.mother.s.side + Paternal.gene,
  data = datos_glm_cancer,
  family = binomial(link = "logit")
)

AIC(modelo_glm_cancer, modelo_glm_cancer_reducido)
```

    ##                            df      AIC
    ## modelo_glm_cancer           6 343.8093
    ## modelo_glm_cancer_reducido  3 339.8576

``` r
modelo_pasoapaso_cancer <- step(modelo_glm_cancer, direction = "both", trace = FALSE)
summary(modelo_pasoapaso_cancer)
```

    ## 
    ## Call:
    ## glm(formula = es_cancer ~ Genes.in.mother.s.side + Paternal.gene, 
    ##     family = binomial(), data = datos_glm_cancer)
    ## 
    ## Coefficients:
    ##                           Estimate Std. Error z value Pr(>|z|)    
    ## (Intercept)                 0.1150     0.2017   0.570    0.569    
    ## Genes.in.mother.s.sideYes  -2.1476     0.2897  -7.412 1.24e-13 ***
    ## Paternal.geneYes           -2.1435     0.3339  -6.420 1.36e-10 ***
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## (Dispersion parameter for binomial family taken to be 1)
    ## 
    ##     Null deviance: 457.85  on 566  degrees of freedom
    ## Residual deviance: 333.86  on 564  degrees of freedom
    ## AIC: 339.86
    ## 
    ## Number of Fisher Scoring iterations: 6

Al ajustar el modelo lineal generalizado (GLM) binomial para estudiar el
**Cáncer** junto con todas las variables de la hipótesis ($n = 567$,
`AIC = 343.81`), el modelo mejora frente al modelo nulo.

Además, al simplificar el ajuste dejando únicamente las variables
significativas (`modelo_glm_cancer_reducido`), el criterio de
información desciende hasta `AIC = 339.86`, lo que confirma que
prescindir de las variables no significativas mejora la eficiencia del
modelo sin perder capacidad explicativa.

Tanto las **variantes genéticas maternas** ($\beta = -2,14$,
$p = 2,03 \times 10^{-13}$) como las **variantes genéticas paternas**
($\beta = -2,12$, $p = 2,41 \times 10^{-10}$) son estadísticamente muy
significativas. A nivel biológico, el signo negativo tiene sentido
porque se compara el cáncer frente a otros trastornos genéticos donde la
herencia familiar directa es muy habitual; en cambio, muchos cánceres
—especialmente en edades tempranas— suelen deberse a mutaciones
somáticas *de novo* y no tanto a variantes heredadas de los padres.

Por el contrario, la **edad** ($p = 0,462$), el **recuento de glóbulos
blancos** ($p = 0,501$) y el **recuento de células sanguíneas**
($p = 0,316$) no resultan estadísticamente significativos. En biología,
esto encaja con que en este grupo de edad las diferencias etarias son
acotadas y con que los recuentos sanguíneos generales no suelen
alterarse de forma clara ni constante por el simple hecho de tener
cáncer.

En conjunto, se rechaza la hipótesis nula de forma parcial: dentro de
este modelo, los antecedentes genéticos maternos y paternos sí muestran
una relación significativa con el diagnóstico de cáncer, mientras que la
edad y los recuentos de glóbulos blancos y células sanguíneas no aportan
diferencias significativas.

## 3.4 Conclusión general para el Cáncer

Los análisis descriptivos, bivariantes y multivariantes realizados sobre
los pacienetes con cáncer reflejan que el cáncer es una **enfermedad
compleja y multifacorial**, cuyo desarrollo no depende de una única
variable clínica ni de un patrón hereditario simple.

Por un lado, la exploración de los antecedentes familiares muestra que
la mayoría de los casos aparecen sin varaitnes registradas en ninguno de
los progenitores y que la herencia materna y paterna actúan de manera
independiente entre sí, lo cual es coherente con el peso que tienen las
**mutaciones somáticas adquiridas (*de novo*)** y los factores
ambientales frente a la herencia geminal clásica, especialmente al
comparar el cáncer con otros trastornos estrictamente monogénicos o
mitocondriales.

Por otro lado, ni el recuento de glóbulos blancos ni el de células
sanguíneas ni la edad muestran diferencias estadísticamente
significativas tanto en los contrastes individuales como en e l momdelo
lineal generalizado (GLM), lo que refleja la gran heterogeneidad
biológica entre distintos tipos de timores y confirma que los parámetros
generales de la sangre no bastan por sí solos para caracterizar esta
patología.

De este modo, los resultados respaldan la necesidad de abordar el
estudio del cáncer desde una perspectiva integradora que combine
información genética, molecular y clínica más específica, más allá de
los antecedentes parentales básicos o los recuentos celulares
rutinarios.

### 3.4.1 Análisis estadísticos descriptivos para la Neuropatía óptica hereditaria de Leber

Para caracterizar el subconjunto de pacientes diagnosticados con
Neuropatía óptica hereditaria de Leber ($n = 488$), se filtró el
conjunto de datos depurado (`datos_seleccion_limpio.csv`) y se realizó
una exploración descriptiva inicial de las variables demográficas,
genéticas y hematológicas incluidas en el estudio.

Este resumen inicial permite observar cómo se comportan las variables
por separado, comprobar qué categoría predomina en las variables
cualitativas y detectar la posible presencia de valores extremos
atípicos en las variables numéricas antes de abordar los contrastes de
hipótesis.

La variable género se distribuye de forma equilibrada entre las
categorías registradas (Female, Male y Ambiguous), siendo esta última
una categoría propia del dataset original que recoge casos con sexo
biológico no determinado o ambiguo en el registro clínico.

| edad_media | edad_mediana | edad_sd | wbc_media | wbc_mediana | wbc_sd | rbc_media | rbc_mediana | rbc_sd |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| 6.8 | 7 | 4.39 | 7.46 | 7.48 | 2.66 | 4.9 | 4.9 | 0.19 |

Tabla 3. Estadísticos descriptivos de las variables numéricas en
pacientes con Neuropatía óptica hereditaria de Leber (n = 488).

|  Variable   | Categoría | Frecuencia |
|:-----------:|:---------:|:----------:|
|   Género    | Ambiguous |    174     |
|   Género    |  Female   |    151     |
|   Género    |   Male    |    163     |
| Gen materno |    No     |    114     |
| Gen materno |    Yes    |    374     |
| Gen paterno |    No     |    183     |
| Gen paterno |    Yes    |    305     |

Tabla 4. Frecuencias absolutas de las variables categóricas en pacientes
con Neuropatía óptica hereditaria de Leber.

Para visualizar de forma clara la distribución individual de cada
variable, se representaron diagramas de barras para las **variables
categóricas** (`Gender`, `Genes.in.mother.s.side` y `Paternal.gene`) y
diagramas de cajas (boxplots) para las **variables numéricas**
(`Patient.Age`, `Blood.cell.count..mcL.` y
`White.Blood.cell.count..thousand.per.microliter.`)

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos descriptivos leber-1.png" alt="Gráfico 4. Distribución por género en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 4. Distribución por género en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos descriptivos leber-2.png" alt="Gráfico 5. Presencia de gen materno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 5. Presencia de gen materno en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos descriptivos leber-3.png" alt="Gráfico 6. Presencia de gen paterno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 6. Presencia de gen paterno en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos descriptivos leber-4.png" alt="Gráfico 7. Distribución de la edad en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 7. Distribución de la edad en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos descriptivos leber-5.png" alt="Gráfico 8. Recuento de glóbulos rojos en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 8. Recuento de glóbulos rojos en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos descriptivos leber-6.png" alt="Gráfico 9. Recuento de glóbulos blancos en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 9. Recuento de glóbulos blancos en pacientes con LHON.
</p>

</div>

**Lo que este análisis descriptivo representa es:**

**Predominio de la herencia materna:** En la muestra analizada
($n = 488$ pacientes con la enfermedad), se observa una clara
predominancia de la presencia del gen por **vía materna (Yes)**,
reflejando visualmente el patrón de transmisión **mitocondrial**
característico de esta patología.

**Perfil homogéneo:** Las variables numéricas **(edad, glóbulos rojos y
glóbulos blancos)** muestran distribuciones estables sin valores
extremos anómalos relevantes, y el **género** se distribuye de forma
equilibrada.

#### 3.4.1.1 Análisis Test de independencia.

Antes de aplicar los contrastes de hipótesis y el modelo de regresión
logística, se prepararon las variables categóricas como factores y se
fijó **‘No’** como categoría de referencia para que los análisis
posteriores evalúen la probabilidad de presentar el gen **‘Yes’** frente
a no presentarlo **‘No’**.

Posteriormente, para comprobar si la presencia del gen materno
(`Genes.in.mother.s.side`) guarda relación con el gen paterno
(`Paternal.gene`) o con el sexo biológico (`Gender`), se representaron
diagramas de barras apiladas en proporciones (0–100 %) y se aplicó el
test de independencia de chi-cuadrado.

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_chisq_leber-1.png" alt="Gráfico 10. Herencia paterna según gen materno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 10. Herencia paterna según gen materno en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_chisq_leber-2.png" alt="Gráfico 11. Distribución por género según gen materno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 11. Distribución por género según gen materno en pacientes con
LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_chisq_leber-3.png" alt="Gráfico 12. Distribución por género según gen paterno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 12. Distribución por género según gen paterno en pacientes con
LHON.
</p>

</div>

``` r
# Test de independencia gen materno vs gen paterno
chisq_genes <- chisq.test(valores_maternos, valores_paternos)
print(chisq_genes)
```

    ## 
    ##  Pearson's Chi-squared test with Yates' continuity correction
    ## 
    ## data:  valores_maternos and valores_paternos
    ## X-squared = 0.02747, df = 1, p-value = 0.8684

``` r
# Test de independencia gen materno vs género
chisq_madre_genero <- chisq.test(valores_maternos, valores_genero)
print(chisq_madre_genero)
```

    ## 
    ##  Pearson's Chi-squared test
    ## 
    ## data:  valores_maternos and valores_genero
    ## X-squared = 3.0038, df = 2, p-value = 0.2227

``` r
# Test de independencia gen paterno vs género
chisq_padre_genero <- chisq.test(valores_paternos, valores_genero)
print(chisq_padre_genero)
```

    ## 
    ##  Pearson's Chi-squared test
    ## 
    ## data:  valores_paternos and valores_genero
    ## X-squared = 1.3019, df = 2, p-value = 0.5215

Todos los cruces entre el gen materno, el gen paterno y el género
arrojaron valores de $p > 0,05$. Por tanto, no se rechaza la hipótesis
nula: la presencia del gen hereditario materno es independiente del sexo
biológico del paciente y de la presencia de variantes en el gen paterno.

#### 3.4.1.2 Análisis T.test.

Una vez evaluadas las variables categóricas, el siguiente paso consiste
en **analizar** si la edad del paciente (`Patient.Age`), el recuento de
glóbulos rojos (`Blood.cell.count..mcL.`) o el recuento de glóbulos
blancos (`White.Blood.cell.count..thousand.per.microliter.`) **presentan
diferencias significativas en función de la presencia o ausencia del gen
materno y paterno.**

Para explorar visualmente estas comparaciones se emplearon diagramas de
cajas con dispersión de puntos (jitter), seguidos de la prueba
(t.test()):

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_ttest_leber-1.png" alt="Gráfico 13. Edad según gen materno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 13. Edad según gen materno en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_ttest_leber-2.png" alt="Gráfico 14. Edad según gen paterno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 14. Edad según gen paterno en pacientes con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_ttest_leber-3.png" alt="Gráfico 15. Recuento de glóbulos rojos según gen materno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 15. Recuento de glóbulos rojos según gen materno en pacientes
con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_ttest_leber-4.png" alt="Gráfico 16. Recuento de glóbulos rojos según gen paterno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 16. Recuento de glóbulos rojos según gen paterno en pacientes
con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_ttest_leber-5.png" alt="Gráfico 17. Recuento de glóbulos blancos según gen materno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 17. Recuento de glóbulos blancos según gen materno en pacientes
con LHON.
</p>

</div>

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/graficos_ttest_leber-6.png" alt="Gráfico 18. Recuento de glóbulos blancos según gen paterno en pacientes con LHON." width="60%" />
<p class="caption">

Gráfico 18. Recuento de glóbulos blancos según gen paterno en pacientes
con LHON.
</p>

</div>

``` r
# Extraemos vectores numéricos
edad <- datos_leber %>% 
  pull(Patient.Age)
c_sanguineas <- datos_leber %>%
  pull(Blood.cell.count..mcL.)
g_blancos <- datos_leber %>%
  pull(White.Blood.cell.count..thousand.per.microliter.)

# t.test para gen materno
t.test(edad ~ valores_maternos)
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  edad by valores_maternos
    ## t = 0.24114, df = 205.5, p-value = 0.8097
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.7688306  0.9831096
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          6.877193          6.770053

``` r
t.test(c_sanguineas ~ valores_maternos)
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  c_sanguineas by valores_maternos
    ## t = -0.060698, df = 202.38, p-value = 0.9517
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.03859532  0.03629005
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          4.897726          4.898879

``` r
t.test(g_blancos ~ valores_maternos)
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  g_blancos by valores_maternos
    ## t = -1.2726, df = 187.47, p-value = 0.2047
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.9216370  0.1988244
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          7.187481          7.548887

``` r
# t.test para gen paterno
t.test(edad ~ valores_paternos)
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  edad by valores_paternos
    ## t = 1.3351, df = 386.26, p-value = 0.1826
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.2582701  1.3511663
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          7.136612          6.590164

``` r
t.test(c_sanguineas ~ valores_paternos)
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  c_sanguineas by valores_paternos
    ## t = 0.5461, df = 401.15, p-value = 0.5853
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.02435526  0.04309104
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          4.904464          4.895096

``` r
t.test(g_blancos ~ valores_paternos)
```

    ## 
    ##  Welch Two Sample t-test
    ## 
    ## data:  g_blancos by valores_paternos
    ## t = 0.95747, df = 378.34, p-value = 0.3389
    ## alternative hypothesis: true difference in means between group No and group Yes is not equal to 0
    ## 95 percent confidence interval:
    ##  -0.2519057  0.7300870
    ## sample estimates:
    ##  mean in group No mean in group Yes 
    ##          7.613892          7.374801

Al comparar las medias de **edad, glóbulos rojos y glóbulos blancos**
según la **presencia** (Yes) o **ausencia** (No) del **gen materno (y
paterno)**, todos los contrastes obtuvieron valores de $p > 0,05$. En
consecuencia, **no se rechaza la hipótesis nula:** los parámetros
hematológicos analizados y la edad del paciente no varían
significativamente en función de haber heredado el gen.

## 3.5 Modelo lineal generalizado (GLM) para la Neuropatía óptica hereditaria de Leber.

Para responder de forma conjunta a la hipótesis principal, las pruebas
de correlación y regresión lineal simple (lm) se omitieron debido a que
la variable respuesta (`Genes.in.mother.s.side`) es una variable
categórica binaria (Yes/No). Dado que la **patología es mitocondrial y
de transmisión exclusivamente materna**, lo más coherente es ajustar un
modelo lineal generalizado (GLM) de familia binomial para comprobar si
la edad, el género y los recuentos sanguíneos explican de manera
multivariante la presencia del gen materno (omitiendo el modelo para el
gen paterno).

``` r
modelo_glm_madre <- glm(Genes.in.mother.s.side ~ Patient.Age + Gender + Blood.cell.count..mcL. + White.Blood.cell.count..thousand.per.microliter., data = datos_leber, family = binomial)

summary(modelo_glm_madre)
```

    ## 
    ## Call:
    ## glm(formula = Genes.in.mother.s.side ~ Patient.Age + Gender + 
    ##     Blood.cell.count..mcL. + White.Blood.cell.count..thousand.per.microliter., 
    ##     family = binomial, data = datos_leber)
    ## 
    ## Coefficients:
    ##                                                   Estimate Std. Error z value
    ## (Intercept)                                       0.509843   2.842814   0.179
    ## Patient.Age                                      -0.007711   0.024721  -0.312
    ## GenderFemale                                      0.459608   0.271447   1.693
    ## GenderMale                                        0.093565   0.251687   0.372
    ## Blood.cell.count..mcL.                            0.037110   0.578644   0.064
    ## White.Blood.cell.count..thousand.per.microliter.  0.052352   0.040734   1.285
    ##                                                  Pr(>|z|)  
    ## (Intercept)                                        0.8577  
    ## Patient.Age                                        0.7551  
    ## GenderFemale                                       0.0904 .
    ## GenderMale                                         0.7101  
    ## Blood.cell.count..mcL.                             0.9489  
    ## White.Blood.cell.count..thousand.per.microliter.   0.1987  
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## (Dispersion parameter for binomial family taken to be 1)
    ## 
    ##     Null deviance: 530.55  on 487  degrees of freedom
    ## Residual deviance: 525.72  on 482  degrees of freedom
    ## AIC: 537.72
    ## 
    ## Number of Fisher Scoring iterations: 4

Al evaluar los resultados del modelo de regresión logística (AIC =
537.72), ninguna de las variables explicativas resultó estadísticamente
significativa:

- **Edad (`Patient.Age`):** $p = 0,755$
- **Género femenino (`GenderFemale`):** $p = 0,090$
- **Género masculino (`GenderMale`):** $p = 0,710$
- **Glóbulos rojos (`Blood.cell.count..mcL.`):** $p = 0,949$
- **Glóbulos blancos
  (`White.Blood.cell.count..thousand.per.microliter.`):** $p = 0,199$

Dado que se toma por defecto la categoría **Ambiguous** como nivel de
referencia (por orden alfabético), el modelo compara frente a ella tanto
la categoría **Female** ($p = 0,090$) como **Male** ($p = 0,710$). Al
ser ambos valores de $p > 0,05$, se confirma que **no existen
diferencias estadísticamente significativas** según el género en la
probabilidad de heredar el gen materno, respaldando la hipótesis nula.

Asimismo, la **mínima reducción** observada entre la desviación nula
**(530.55)** y la desviación residual **(525.72)** confirma la
**ausencia de capacidad predictiva** del conjunto de variables clínicas
y demográficas sobre la presencia del gen materno, por ello no procede
realizar predicciones sobre nuevos casos.

## 3.6 Conclusión general para la Neuropatía óptica hereditaria de Leber.

De manera global, los resultados obtenidos nos permiten **no rechazar la
hipótesis nula:** la edad, el género y los parámetros analíticos
sanguíneos no están asociados con la herencia del gen materno en
pacientes con Neuropatía óptica hereditaria de Leber **(p\>0,05)** en
todas las pruebas bivariantes y en el modelo multivariante GLM.

Esto resulta coherente con la biología de la enfermedad, al tratarse de
un trastorno mitocondrial de transmisión exclusivamente materna, la
herencia del gen ocurre de manera independiente a las características
clínicas, hematológicas o al sexo biológico del individuo (aunque a
nivel clínico los varones presenten una mayor penetrancia o expresión de
los síntomas visuales). De este modo, al igual que ocurre en el cáncer,
los resultados muestran que los recuentos celulares y las variables
demográficas básicas resultan insuficientes para explicar la patología,
por lo que sería interesante explorar a futuro otras líneas basadas en
marcadores moleculares mitocondriales, factores genéticos moduladores o
exposiciones ambientales que podrían condicionar la penetrancia clínica
de la enfermedad en el sexo masculino.

<div id="refs" class="references csl-bib-body hanging-indent">

<div id="ref-Cohorte_Swedish" class="csl-entry">

Hedström, Johan, Maria Nilsson, Sofia Fagerström, Martin Engvall, Pete A
Williams, and Abinaya Priya Venkataraman. 2026. “Functional and
Structural Analysis in Relation to Age at Onset of Leber Hereditary
Optic Neuropathy: A Swedish Cohort.” *Eye*, 1–8.

</div>

<div id="ref-Consenso_cancer_sociedad_española" class="csl-entry">

LOS, CÓMO SE IDENTIFICAN. 2012. *Consenso En cáncer Hereditario Entre La
Sociedad Española de Oncologı́a médica (SEOM) y Las Sociedades de
Atención Primaria (SEMFYC, SEMERGEN y SEMG)*.

</div>

<div id="ref-Leber_hereditary_optic_neuropathy" class="csl-entry">

Man, Patrick Yu Wai, DM Turnbull, and PF Chinnery. 2002. “Leber
Hereditary Optic Neuropathy.” *Journal of Medical Genetics* 39 (3):
162–69.

</div>

<div id="ref-Cancer_hospital_mexico" class="csl-entry">

Pérez-Ramı́rez, Monserrat, José Bonilla-Delgado, Ricardo Godı́nez-Aguilar,
Georgina Victoria-Acosta, Icela Palma-Lara, and Carmen Palacios-Reyes.
2020. “Cáncer Hereditario: Genes Involucrados y Diagnóstico Genético
Hereditary Cancer: Participant Genes and Genetic Diagnosis.” *Rev Hosp
Jua Mex* 87 (4): 203–13.

</div>

<div id="ref-Manifestaciones_e_identificacion_Leber" class="csl-entry">

Santiesteban-Freixas, Rosaralis, M Rodrı́guez-Hernández, CE
Mendoza-Santiesteban, et al. 1999. “Manifestaciones Clı́nicas e
Identificación Molecular de Pacientes Con Neuropatı́a
<span class="nocase">ó</span>ptica Hereditaria de Leber En Centro de
Referencia Nacional Para La Neuroftalmologı́a En Cuba.” *Rev Neurol* 29
(5): 408–15.

</div>

<div id="ref-Genetic_disorder_cancer" class="csl-entry">

Vessey, Carina J, Christopher J Norbury, and Ian D Hickson. 1999.
“Genetic Disorders Associated with Cancer Predisposition and Genomic
Instability.” *Progress in Nucleic Acid Research and Molecular Biology*
63: 189–221.

</div>

</div>
