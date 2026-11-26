# Confounded simulation: plug-in, IPW, AIPW and a one step TMLE, with the outcome model or the
# propensity model deliberately misspecified. True average effect = 1. Run from vol2/.
set.seed(2026)
one <- function(n = 1000) {
  x <- rnorm(n); a <- rbinom(n, 1, plogis(-0.5 + 0.6 * x + 0.6 * x^2))
  y <- a + x^2 + 0.5 * x + rnorm(n)
  d <- data.frame(x, a, y)
  bad_q <- glm(y ~ a + x, data = d); good_q <- glm(y ~ a + x + I(x^2), data = d)
  cap <- function(g) pmin(pmax(g, 0.025), 0.975)  # truncate extreme propensities
  bad_g <- cap(fitted(glm(a ~ x, binomial, d))); good_g <- cap(fitted(glm(a ~ x + I(x^2), binomial, d)))
  m <- function(f, v) predict(f, transform(d, a = v))
  aipw <- function(f, g) mean(m(f, 1) - m(f, 0) + a * (y - m(f, 1)) / g - (1 - a) * (y - m(f, 0)) / (1 - g))
  tmle <- function(f, g) {
    h <- a / g - (1 - a) / (1 - g); q <- predict(f)
    eps <- coef(lm(y ~ 0 + h + offset(q)))[["h"]]
    mean((m(f, 1) + eps / g) - (m(f, 0) - eps / (1 - g)))
  }
  c(naive = mean(y[a == 1]) - mean(y[a == 0]),
    plugin_wrong_outcome = mean(m(bad_q, 1) - m(bad_q, 0)),
    ipw_right_propensity = mean(a * y / good_g - (1 - a) * y / (1 - good_g)),
    aipw_wrong_outcome_right_propensity = aipw(bad_q, good_g),
    aipw_right_outcome_wrong_propensity = aipw(good_q, bad_g),
    aipw_both_wrong = aipw(bad_q, bad_g),
    tmle_wrong_outcome_right_propensity = tmle(bad_q, good_g))
}
r <- t(replicate(300, one()))
out <- data.frame(estimator = colnames(r), mean = colMeans(r), sd = apply(r, 2, sd), row.names = NULL)
out$bias <- out$mean - 1
out[-1] <- round(out[-1], 3)
dir.create("data", showWarnings = FALSE); write.csv(out, "data/05-aipw.csv", row.names = FALSE)
print(out)
