# One logistic posterior, three accountings (Bayesian bootstrap of the ML fit, 400 draws).
library(ggplot2)
set.seed(2002)
expit <- function(x) 1 / (1 + exp(-x))
n <- 1500
a <- rnorm(n)
tr <- rbinom(n, 1, expit(0.8 * a))
y <- rbinom(n, 1, expit(-0.5 + 0.8 * tr + 0.6 * a - 0.7 * tr * a))
d <- data.frame(y, tr, a)
a_old <- rnorm(5000, mean = 1, sd = 1)
ate <- function(fit, ages) {
  p1 <- predict(fit, data.frame(tr = 1, a = ages), type = "response")
  p0 <- predict(fit, data.frame(tr = 0, a = ages), type = "response")
  mean(p1 - p0)
}
draws <- t(replicate(400, {
  w <- rexp(n)
  fit <- suppressWarnings(glm(y ~ tr * a, family = binomial, data = d, weights = w))
  c(sample = ate(fit, a), treated = ate(fit, a[tr == 1]), older = ate(fit, a_old))
}))
out <- data.frame(accounting = colnames(draws), mean = colMeans(draws), sd = apply(draws, 2, sd))
write.csv(out, "data/04a-tauq.csv", row.names = FALSE)
print(out, digits = 3)
lab <- c(sample = "Sample", treated = "Treated units", older = "Older cohort")
long <- data.frame(tau = c(draws), accounting = factor(rep(lab[colnames(draws)], each = nrow(draws)), levels = lab))
p <- ggplot(long, aes(tau, fill = accounting)) + geom_density(alpha = 0.5) +
  geom_vline(xintercept = 0, linetype = 3) +
  labs(x = "Average treatment effect (risk difference)", y = "Posterior density", fill = NULL) +
  theme_minimal() + theme(legend.position = "bottom")
ggsave("figures/04a-tauq.png", p, width = 6.5, height = 3.6, dpi = 320)
