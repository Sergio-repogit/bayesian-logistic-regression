# Exploración interactiva del ajuste con ShinyStan, según se dio en clase (diapositivas de Stan,
# "Salida de Stan: ShinySTAN"). Se ejecuta aparte del informe: abre una aplicación en el navegador.
# Uso, desde la carpeta del proyecto:  source("R/shinystan.R")
# install.packages("shinystan")
library(rstan)
rstan_options(auto_write = TRUE)
options(mc.cores = parallel::detectCores())

# Mismos datos, partición, escalado y prior que el informe (Secciones 1-3)
source("R/simular_birthwt.R")
d = simular_birthwt(50628900); d$bwt = NULL
set.seed(2026)
id1 = which(d$low == 1); id0 = which(d$low == 0)
id_train = sort(c(sample(id1, round(0.8 * length(id1))), sample(id0, round(0.8 * length(id0)))))
train = d[id_train, ]
# Modelo final M2. Correspondencia de los coeficientes:
# beta[1] = lwt_z, beta[2] = race2, beta[3] = race3, beta[4] = smoke,
# beta[5] = ptl, beta[6] = ht, beta[7] = ui
X = with(train, cbind(lwt_z = (lwt - mean(lwt)) / sd(lwt),
                      race2 = as.integer(race == 2), race3 = as.integer(race == 3),
                      smoke = smoke, ptl = ptl, ht = ht, ui = ui))
datos = list(N = nrow(X), K = ncol(X), X = X, y = train$low, sd_alpha = 2, sd_beta = 1, plana = 0)

fit = stan("stan/logistica.stan", data = datos, chains = 4, iter = 2000, seed = 2026)

library(shinystan)
launch_shinystan(fit)
