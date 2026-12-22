# descargo los datos y guardo una copia en datos/.
# solo hace falta ejecutar este script si quiero actualizar los datos.

library(tidyverse)
library(eurostat)

# Cerdeña (ITG2) y Baleares (ES53), datos mensuales de 2020 a 2025.
# filtro por código NUTS 2 y por tipo de alojamiento.
# con unit = "NR" obtengo el número de pernoctaciones, no una tasa.
mensual <- get_eurostat("tour_occ_nin2m", time_format = "num",
                        filters = list(geo = c("ITG2", "ES53"),
                                       nace_r2 = "I551-I553", unit = "NR")) |>
  filter(freq == "A", TIME_PERIOD %in% 2020:2025,
         c_resid %in% c("TOTAL", "DOM", "FOR")) |>
  select(geo, year = TIME_PERIOD, month, c_resid, noches = values) |>
  arrange(geo, year, month, c_resid)

# serie anual: incluyo 2019 para tener una referencia anterior a la pandemia.
# la serie mensual empieza en 2020, por eso utilizo otra tabla para 2019.
anual <- get_eurostat("tgs00111", time_format = "num",
                      filters = list(geo = c("ITG2", "ES53"),
                                     nace_r2 = "I551-I553", unit = "NR")) |>
  filter(freq == "A", TIME_PERIOD %in% 2019:2025,
         c_resid %in% c("TOTAL", "DOM", "FOR")) |>
  select(geo, year = TIME_PERIOD, c_resid, noches = values) |>
  arrange(geo, year, c_resid)

# población a 1 de enero: total de edades y de ambos sexos.
# me servirá para calcular las pernoctaciones por habitante.
poblacion <- get_eurostat("demo_r_d2jan", time_format = "num",
                          filters = list(geo = c("ITG2", "ES53"),
                                         sex = "T", age = "TOTAL", unit = "NR")) |>
  filter(freq == "A", TIME_PERIOD %in% 2020:2025) |>
  select(geo, year = TIME_PERIOD, poblacion = values) |>
  arrange(geo, year)

# miro el número de filas y cuento los NA antes de guardar los ficheros.
nrow(mensual)
nrow(anual)
nrow(poblacion)
sum(is.na(mensual$noches))
sum(is.na(anual$noches))
sum(is.na(poblacion$poblacion))

# guardo las tablas en CSV para poder cargarlas sin conexión.
write_csv(mensual, "./datos/eurostat_turismo_mensual.csv")
write_csv(anual, "./datos/eurostat_turismo_anual.csv")
write_csv(poblacion, "./datos/eurostat_poblacion.csv")
