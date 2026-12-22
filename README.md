## Trabajo individual para la asignatura "Big Data"

Repo utilizado para elaborar el trabajo para la asignatura "Programación y manejo de datos en la era del Big Data" de la Universitat de València durante el curso 2026-2027.
La página web de la asignatura puede verse aquí: <https://perezp44.github.io/intro-ds-26-27-web/>

**Autor:** Christian Zappino.

**Título:** Estacionalidad turística en Cerdeña y Baleares: un análisis comparativo (2020-2025).

Se comparan las pernoctaciones turísticas, su distribución mensual, el peso de los no residentes y las pernoctaciones por habitante con datos de Eurostat.

**Web del trabajo:** <https://christianzappino.github.io/trabajo_BigData/>

### Reproducir el trabajo

1. Abrir el proyecto de RStudio `trabajo_BigData.Rproj`.
2. Tener instalados `tidyverse`, `gt`, `scales` y `quarto` (programa). Para volver a descargar los datos: `eurostat`.
3. Abrir `trabajo.qmd` y ejecutar los bloques de código. Después, Render Website (o `quarto render` en la terminal).
4. La carpeta `docs/` se genera al renderizar. No hace falta descargar de nuevo los datos para renderizar.

Los CSV guardados corresponden a una extracción de la API de Eurostat del 19/12/2026. El script `datos/00_descargar_datos.R` sirve para repetir la descarga; los datos publicados por Eurostat pueden sufrir revisiones.

### Materiales de clase utilizados

- [Slides 03: R base](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_03_R-base-01.html): vectores, factores, `head()`, `sum(is.na())`.
- [Slides 04: cargar datos](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_04_cargar-datos.html) y [04B: Eurostat](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_04B_datos-de-Eurostat.html): `read_csv()`, `get_eurostat()`, `write_csv()`, `if_else()`.
- [Slides 05B: data munging II](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_05B_data-munging.html): `filter()`, `select()`, `mutate()`, `arrange()`, `slice()`, `group_by()`, `summarise()`, `ungroup()`, `left_join()` y tablas con `gt()`.
- [Slides 06B: ggplot2](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_06_ggplot2_B.html) y [06C: tipos de gráficos](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_06_ggplot2_C.html): gráficos, `facet_wrap()`, escalas de colores, `fct_recode()` y temas.
- [Slides 07B: Quarto](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_07b_intro-a-Quarto.html) y [07C: webs](https://perezp44.github.io/intro-ds-26-27-web/materiales/slides_07c_webs-con-quarto.html): código plegable, imágenes, columnas, bibliografía y plantilla con CSS.
