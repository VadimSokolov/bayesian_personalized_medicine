# Simulation in the spirit of the Lanarkshire milk experiment.
library(ggplot2)
set.seed(1930)
expit <- function(x) 1 / (1 + exp(-x))
n <- 2000
S <- rnorm(n)
eps <- rnorm(n, sd = 0.5)
gain <- function(t) 1 - 0.3 * S + 0.2 * t + eps
tr <- rbinom(n, 1, expit(-1.2 * S))
g <- gain(tr)
tr_rand <- rbinom(n, 1, 0.5)
g_rand <- gain(tr_rand)
est <- c(Naive = mean(g[tr == 1]) - mean(g[tr == 0]),
         "Regression on size" = unname(coef(lm(g ~ tr + S))["tr"]),
         Randomized = mean(g_rand[tr_rand == 1]) - mean(g_rand[tr_rand == 0]))
print(est, digits = 3)
# Unrecorded nourishment U, correlation r with recorded size S; 1,000 trials each.
one <- function(r) {
  S <- rnorm(n); U <- r * S + sqrt(1 - r^2) * rnorm(n)
  t <- rbinom(n, 1, expit(-1.2 * U))
  g <- 1 - 0.3 * S - 0.3 * U + 0.2 * t + rnorm(n, sd = 0.5)
  X <- cbind(1, t, S)
  lm.fit(X, g)$coefficients[2]
}
rs <- c(0.95, 0.8, 0.5, 0)
res <- sapply(rs, function(r) { b <- replicate(1000, one(r)); c(mean = mean(b), mcse = sd(b) / sqrt(1000)) })
tab <- data.frame(r = rs, mean = res["mean", ], mcse = res["mcse", ])
write.csv(rbind(data.frame(r = NA, mean = est[1], mcse = NA, row.names = NULL), tab), "data/04a-milk.csv", row.names = FALSE)
print(tab, digits = 3)
p1 <- ggplot(data.frame(S = S, Group = ifelse(tr == 1, "Milk", "Control")), aes(S, fill = Group)) +
  geom_density(alpha = 0.5) + labs(x = "Initial size (standardized)", y = "Density") +
  theme_minimal() + theme(legend.position = "bottom")
p2 <- ggplot(data.frame(m = factor(names(est), levels = names(est)), e = est), aes(m, e)) +
  geom_point(size = 2.5) + geom_hline(yintercept = 0.2, linetype = 2) +
  labs(x = NULL, y = "Estimated effect on gain") + theme_minimal() +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))
ggsave("figures/04a-milk.png", p1 + p2, width = 6.5, height = 3.4, dpi = 320)
