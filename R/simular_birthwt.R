# Función de simulación facilitada con la práctica (simular_birthwt.R), sin modificar.
# La semilla (NIF sin letras) se fija en main.Rmd: semilla_datos = 50628900.

simular_birthwt = function(semilla, n = 189L) {
  stopifnot(length(semilla) == 1L, is.finite(semilla),
            semilla == floor(semilla), semilla >= 1, semilla <= 2147483647,
            length(n) == 1L, is.finite(n), n == floor(n), n > 0)
  set.seed(semilla)
  normal_truncada = function(n, media, de, minimo, maximo) {
    x = rnorm(n, media, de)
    fuera = x < minimo | x > maximo
    while (any(fuera)) {
      x[fuera] = rnorm(sum(fuera), media, de)
      fuera = x < minimo | x > maximo
    }
    as.integer(round(x))
  }
  age = normal_truncada(n, 23, 5.5, 14, 45)
  lwt = normal_truncada(n, 130, 30, 80, 250)
  race = sample(1:3, n, replace = TRUE, prob = c(.51, .14, .35))
  smoke = rbinom(n, 1, .39)
  ptl = sample(0:3, n, replace = TRUE, prob = c(.84, .13, .025, .005))
  ht = rbinom(n, 1, .065)
  ui = rbinom(n, 1, .15)
  ftv = sample(0:5, n, replace = TRUE,
                prob = c(.53, .25, .16, .04, .015, .005))
  eta = -1.45 - .20 * (age - 23)/5 - .35 * (lwt - 130)/30 +
    .45 * (race == 2) + .25 * (race == 3) + .75 * smoke +
    .55 * ptl + 1.10 * ht + .85 * ui - .12 * ftv
  low = rbinom(n, 1, plogis(eta))
  bwt = integer(n)
  bwt[low == 1] = normal_truncada(sum(low == 1), 2050, 400, 500, 2499)
  bwt[low == 0] = normal_truncada(sum(low == 0), 3300, 500, 2500, 5000)
  datos = data.frame(low, age, lwt, race, smoke, ptl, ht, ui, ftv, bwt)
  stopifnot(identical(as.integer(datos$bwt < 2500), as.integer(datos$low)))
  datos
}
