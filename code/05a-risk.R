# Programs A and B: risk sensitive criteria from the exact utility distributions
library(ggplot2)
x <- seq(-5, 5, by = 1e-4)
cdfA <- pnorm(x, 1, 0.35)
cdfB <- 0.88 * pnorm(x, 1.35, 0.35) + 0.12 * pnorm(x, -0.9, 0.5)
qA <- function(p) approx(cdfA, x, xout = p, ties = "ordered")$y
qB <- function(p) approx(cdfB, x, xout = p, ties = "ordered")$y
V <- function(q, beta, K = 20000) mean(q(pmin(pmax(beta((seq_len(K) - 0.5) / K), 1e-6), 1 - 1e-6)))
dist <- list(
  `Risk neutral (mean)` = function(u) u,
  `CVaR, level 0.25` = function(u) 0.25 * u,
  `Wang, eta = -0.75` = function(u) pnorm(qnorm(u) - 0.75),
  `Power averse, eta = 1` = function(u) 1 - (1 - u)^(1 / 2),
  `CPW, eta = 0.71` = function(u) u^0.71 / (u^0.71 + (1 - u)^0.71)^(1 / 0.71))
tab <- data.frame(criterion = names(dist), A = sapply(dist, function(b) V(qA, b)),
                  B = sapply(dist, function(b) V(qB, b)), row.names = NULL)
tab[, 2:3] <- round(tab[, 2:3], 2)
etas <- seq(0.05, 1, by = 0.01)
cv <- data.frame(eta = etas, A = sapply(etas, function(e) V(qA, function(u) e * u)),
                 B = sapply(etas, function(e) V(qB, function(u) e * u)))
cross <- approx(cv$A - cv$B, cv$eta, xout = 0)$y
write.csv(tab, "data/05a-risk.csv", row.names = FALSE)
write.csv(cv, "data/05a-cvar-curve.csv", row.names = FALSE)
print(tab); cat("crossover level", cross, "\n")
long <- rbind(data.frame(eta = cv$eta, v = cv$A, program = "A"), data.frame(eta = cv$eta, v = cv$B, program = "B"))
p <- ggplot(long, aes(eta, v, linetype = program)) + geom_line() + geom_vline(xintercept = cross, colour = "grey50", linetype = 3) +
  labs(x = "CVaR level", y = "Value of the criterion", linetype = "Program") + theme_minimal()
ggsave("figures/05a-cvar-curve.png", p, width = 6.5, height = 3.5, dpi = 320)
