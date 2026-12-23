// Regresión logística bayesiana: y_i ~ Bernoulli(p_i), logit(p_i) = alpha + X_i * beta
data {
  int<lower=0> N;                     // observaciones de entrenamiento
  int<lower=0> K;                     // predictores (sin el término independiente)
  matrix[N, K] X;                     // matriz de diseño (variables ya transformadas)
  array[N] int<lower=0, upper=1> y;   // respuesta: low
  real<lower=0> sd_alpha;             // desviación típica a priori del término independiente
  real<lower=0> sd_beta;              // desviación típica a priori de los coeficientes
  int<lower=0, upper=1> plana;        // 1 = a priori plana (impropia), sin bloque de a priori
}
parameters {
  real alpha;
  vector[K] beta;
}
model {
  if (plana == 0) {
    alpha ~ normal(0, sd_alpha);
    beta ~ normal(0, sd_beta);
  }
  y ~ bernoulli_logit(alpha + X * beta);   // enlace logit numéricamente estable
}
generated quantities {
  vector[N] log_lik;                  // log-verosimilitud puntual, para LOO
  array[N] int y_pred;                 // datos replicados, para las comprobaciones predictivas
  for (n in 1:N) {
    real eta = alpha + X[n] * beta;
    log_lik[n] = bernoulli_logit_lpmf(y[n] | eta);
    y_pred[n] = bernoulli_logit_rng(eta);
  }
}
