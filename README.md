# Práctica 2: regresión logística bayesiana

Razonamiento con incertidumbre (UC3M). Autores: Fabián Alejandro Gutiérrez Peña y Sergio Mínguez Cruces.

Regresión logística bayesiana con Stan sobre datos simulados inspirados en `MASS::birthwt`.

## Reproducibilidad

- Datos: `R/simular_birthwt.R` (función facilitada, sin modificar), en R, con semilla `50628900`.
- Partición 80/20 estratificada por `low`: semilla `2026`.
- Stan (NUTS): 4 cadenas × 2000 iteraciones (1000 de calentamiento), semilla `2026`.
- Versiones: ver el Anexo A del PDF (R 4.3, rstan 2.32.5, loo 2.6.0, bayesplot 1.11.1).

## Estructura

```
main.Rmd             documento principal (portada, anexos)
secciones/           una sección por tarea (01_datos ... 09_conclusiones, anexo_ia)
stan/logistica.stan  modelo de Stan (Bernoulli-logit, log_lik, y_rep)
R/simular_birthwt.R  función de simulación
R/shinystan.R        exploración interactiva del modelo final con ShinyStan (fuera del PDF)
preambulo.tex, uc3m_logo.jpg   portada y ajustes de LaTeX
referencias.bib, apa.csl       bibliografía (formato APA)
```

## Cómo generar el PDF

En RStudio, abrir `main.Rmd` y pulsar *Knit*, o desde la consola de R:

```r
rmarkdown::render("main.Rmd")
```

Paquetes necesarios: `rstan`, `loo`, `bayesplot`, `ggplot2`, `patchwork`, `knitr`, `kableExtra`, `bookdown`.
En Windows, `rstan` necesita **Rtools** (compilador C++) instalado para compilar el modelo de Stan.
La primera compilación tarda unos minutos; los ajustes quedan en caché (`main_cache/`).
