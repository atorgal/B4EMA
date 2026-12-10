**B4. Predict the genetic disorders dataset-of genomes**
================
Elena Montero Solis, Marta Pedraza Ramírez y Alba Tortosa Galvín
2026-12-10

- [1 **Introducción**.](#1-introducción)
  - [1.1 Contexto y origen de los
    datos.](#11-contexto-y-origen-de-los-datos)
  - [1.2 Enfermedades objeto de
    estudio.](#12-enfermedades-objeto-de-estudio)
  - [1.3 Selección de variables y estructura del dataset
    limpio.](#13-selección-de-variables-y-estructura-del-dataset-limpio)
- [2 **Hipótesis**.](#2-hipótesis)
  - [2.1 **Hipótesis para la Neuropatía Óptica hereditaria de
    Leber:**](#21-hipótesis-para-la-neuropatía-óptica-hereditaria-de-leber)
  - [2.2 **Hipótesis nula:**](#22-hipótesis-nula)
  - [2.3 **Hipótesis alternativa:**](#23-hipótesis-alternativa)
  - [2.4 **Hipótesis para el Cáncer:**](#24-hipótesis-para-el-cáncer)
  - [2.5 **Hipótesis nula:**](#25-hipótesis-nula)
  - [2.6 **Hipótesis alternativa:**](#26-hipótesis-alternativa)
- [3 **Materiales y métodos**.](#3-materiales-y-métodos)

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
  caption = "Tabla 1. Primeras 10 observaciones del conjunto de datos depurado (n = 567)."
)
```

|  | Disorder.Subclass | Patient.Age | Gender | Genes.in.mother.s.side | Paternal.gene | Blood.cell.count..mcL. | White.Blood.cell.count..thousand.per.microliter. |
|----|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| 2 | Cancer | 11 | Male | Yes | Yes | 4.720703 | 4.098210 |
| 3 | Leber’s hereditary optic neuropathy | 11 | Male | Yes | No | 5.073391 | 8.605348 |
| 4 | Leber’s hereditary optic neuropathy | 10 | Female | Yes | Yes | 5.067562 | 3.494528 |
| 5 | Cancer | 13 | Female | Yes | No | 4.970531 | 10.711108 |
| 7 | Leber’s hereditary optic neuropathy | 13 | Female | Yes | Yes | 4.805143 | 3.756223 |
| 8 | Leber’s hereditary optic neuropathy | 0 | Female | No | No | 4.906732 | 4.859230 |
| 9 | Leber’s hereditary optic neuropathy | 2 | Male | No | No | 4.946925 | 9.949413 |
| 10 | Cancer | 12 | Male | Yes | No | 5.015183 | 3.480522 |
| 11 | Cancer | 4 | Ambiguous | No | No | 4.688240 | 11.531087 |
| 12 | Leber’s hereditary optic neuropathy | 8 | Male | Yes | No | 4.577999 | 6.573182 |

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

## 2.1 **Hipótesis para la Neuropatía Óptica hereditaria de Leber:**

## 2.2 **Hipótesis nula:**

No existe relación estadísticamente significativa entre entre las
variables edad, variantes en genes maternos, recuento de glóbulos
blancos y células sanguíneas sobre la Neuropatía Óptica hereditaria de
Leber.

## 2.3 **Hipótesis alternativa:**

Existe relación estadísticamente significativa entre las variables edad,
variantes en genes maternos, recuento de glóbulos blancos y células
sanguíneas sobre la Neuropatía Óptica hereditaria de Leber.

## 2.4 **Hipótesis para el Cáncer:**

## 2.5 **Hipótesis nula:**

No existe relación estadísticamente significativa entre las variables
edad, variantes en genes maternos y paternos, recuento de glóbulos
blancos y células sanguíneas sobre el Cáncer.

## 2.6 **Hipótesis alternativa:**

Existe relación estadísticamente significativa entre las variables edad,
variantes en genes maternos y paternos, recuento de glóbulos blancos y
células sanguíneas sobre la Neuropatía Óptica hereditaria de Leber.

# 3 **Materiales y métodos**.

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
