# Latent class models for diagnostic tests without a gold standard.
# Run from vol2/: Rscript code/08-latent-class.R
# Writes figures/08-*.png and data/08-*.csv. Base R sampler plus ggplot2.
suppressMessages(library(ggplot2))
set.seed(808)

# Random-walk Metropolis, one coordinate at a time, on a named parameter vector.
mh1 <- function(logpost, init, step, n = 12000, burn = 2000) {
  th <- init; lp <- logpost(th); out <- matrix(NA, n, length(th), dimnames = list(NULL, names(th)))
  for (i in seq_len(n)) {
    for (j in seq_along(th)) {
      prop <- th; prop[j] <- th[j] + rnorm(1, 0, step[j]); lpp <- logpost(prop)
      if (is.finite(lpp) && log(runif(1)) < lpp - lp) { th <- prop; lp <- lpp }
    }
    out[i, ] <- th
  }
  out[-seq_len(burn), ]
}
# Several chains from dispersed starts; returns the pooled draws and prints the Gelman-Rubin R-hat per parameter.
rhat <- function(ch) {
  n <- nrow(ch[[1]]); m <- length(ch)
  sapply(colnames(ch[[1]]), function(k) {
    x <- sapply(ch, function(z) z[, k]); W <- mean(apply(x, 2, var)); B <- n * var(colMeans(x))
    sqrt(((n - 1) / n * W + B / n) / W) })
}
mh <- function(logpost, starts, step, label, ...) {
  ch <- lapply(starts, function(s) mh1(logpost, s, step, ...))
  r <- rhat(ch); cat(label, "R-hat:", paste(names(r), round(r, 3), collapse = "  "), "\n")
  do.call(rbind, ch)
}
inunit <- function(x) all(x > 0 & x < 1)
# Cell probabilities for (T1,T2) = (++,+-,-+,--) given disease status, independent tests.
cells <- function(s1, s2) c(s1 * s2, s1 * (1 - s2), (1 - s1) * s2, (1 - s1) * (1 - s2))

# ---- 1. Strongyloides counts, two tests, one population (Joseph, Gyorkos, Coupal 1995) ----
# Cells: stool+ serology+, stool- serology+, stool+ serology-, stool- serology-.
y <- c(38, 87, 2, 35)
# Test 1 is serology, test 2 is stool, so cells are (sero+stool+, sero+stool-, sero-stool+, sero-stool-).
# Informative Beta priors: serology sensitivity mean 0.80, specificity mean 0.70 (wide); stool sensitivity mean 0.25, specificity mean 0.95. Published priors, Joseph, Gyorkos and Coupal (1995), Table 5.
pr <- list(pi = c(1, 1), s1 = c(21.96, 5.49), c1 = c(4.1, 1.76), s2 = c(4.44, 13.31), c2 = c(71.25, 3.75))
y_ss <- c(38, 87, 2, 35)
lp_ind <- function(th, pri) {
  if (!inunit(th) || th["s1"] + th["c1"] <= 1 || th["s2"] + th["c2"] <= 1) return(-Inf)  # identifiability: S + C > 1
  p <- th["pi"] * cells(th["s1"], th["s2"]) + (1 - th["pi"]) * rev(cells(th["c1"], th["c2"]))
  sum(y_ss * log(p)) + sum(mapply(function(x, a) dbeta(x, a[1], a[2], log = TRUE), th, pri))
}
nm <- c("pi", "s1", "c1", "s2", "c2")
# Four dispersed starting points, all inside the constraint region S + C > 1.
starts <- list(c(pi = .3, s1 = .95, c1 = .3, s2 = .9, c2 = .5),
               c(pi = .8, s1 = .6, c1 = .9, s2 = .2, c2 = .95),
               c(pi = .5, s1 = .9, c1 = .6, s2 = .5, c2 = .6),
               c(pi = .2, s1 = .7, c1 = .5, s2 = .6, c2 = .9))
init <- starts[[3]]
step <- rep(.1, 5)
informative <- mh(function(th) lp_ind(th, pr), starts, step, "informative")
flat <- mh(function(th) lp_ind(th, list(pi = c(1,1), s1 = c(1,1), c1 = c(1,1), s2 = c(1,1), c2 = c(1,1))), starts, step, "flat")

# ---- 2. Conditional dependence (Dendukuri and Joseph 2001), same data and priors ----
# Nonnegative covariances, as in Dendukuri and Joseph (2001): 0 <= cov <= min(a, b) - a * b.
bounds <- function(a, b) c(lo = 0, hi = min(a * (1 - b), (1 - a) * b))
lp_dep <- function(th, pri) {
  if (!inunit(th[nm]) || th["s1"] + th["c1"] <= 1 || th["s2"] + th["c2"] <= 1) return(-Inf)
  s1 <- th["s1"]; s2 <- th["s2"]; c1 <- th["c1"]; c2 <- th["c2"]
  bs <- bounds(s1, s2); bc <- bounds(c1, c2)
  if (th["ds"] < bs["lo"] || th["ds"] > bs["hi"] || th["dc"] < bc["lo"] || th["dc"] > bc["hi"]) return(-Inf)
  ps <- cells(s1, s2) + th["ds"] * c(1, -1, -1, 1)
  pc <- rev(cells(c1, c2) + th["dc"] * c(1, -1, -1, 1))
  p <- th["pi"] * ps + (1 - th["pi"]) * pc
  # Uniform priors on the covariances over their admissible ranges.
  sum(y_ss * log(p)) + sum(mapply(function(x, a) dbeta(x, a[1], a[2], log = TRUE), th[nm], pri)) -
    log(bs["hi"] - bs["lo"]) - log(bc["hi"] - bc["lo"])
}
starts2 <- lapply(starts, function(s) c(s, ds = 0, dc = 0))
dep <- mh(function(th) lp_dep(th, pr), starts2, c(rep(.1, 5), .02, .02), "dependence")

summ <- function(m, label) {
  q <- apply(m, 2, quantile, c(.025, .5, .975))
  data.frame(model = label, parameter = colnames(m), lower = q[1, ], median = q[2, ], upper = q[3, ], row.names = NULL)
}
tab1 <- rbind(summ(flat[, nm], "flat priors, independence"),
              summ(informative[, nm], "informative priors, independence"),
              summ(dep, "informative priors, dependence"))
tab1[, 3:5] <- round(tab1[, 3:5], 3)
write.csv(tab1, "data/08-latent-class.csv", row.names = FALSE)
print(tab1)

lab <- c(pi = "Prevalence", s1 = "Sensitivity, serology", c1 = "Specificity, serology",
         s2 = "Sensitivity, stool", c2 = "Specificity, stool")
long <- function(m, label) do.call(rbind, lapply(nm, function(k) data.frame(model = label, parameter = lab[k], value = m[, k])))
d1 <- rbind(long(flat, "Flat priors"), long(informative, "Informative priors"), long(dep, "Informative priors, dependence"))
d1$parameter <- factor(d1$parameter, levels = lab)
p1 <- ggplot(d1, aes(value, colour = model)) + geom_density(adjust = 1.5, linewidth = .6) +
  facet_wrap(~parameter, scales = "free_y", nrow = 2) + scale_x_continuous(limits = c(0, 1)) +
  labs(x = NULL, y = "Posterior density", colour = NULL) + theme_minimal() + theme(legend.position = "bottom")
ggsave("figures/08-latent-class.png", p1, width = 6.5, height = 4.5, dpi = 320)

# ---- 3. Hui-Walter: two populations, simulated data, flat priors with S + C > 1 ----
truth <- c(pi1 = .15, pi2 = .55, s1 = .90, c1 = .95, s2 = .75, c2 = .90)
n <- c(500, 500)
sim <- function(pi, th) { d <- rbinom(n[1], 1, pi)
  t1 <- rbinom(length(d), 1, ifelse(d == 1, th["s1"], 1 - th["c1"]))
  t2 <- rbinom(length(d), 1, ifelse(d == 1, th["s2"], 1 - th["c2"]))
  tabulate(1 + (1 - t1) * 2 + (1 - t2), 4) }
set.seed(809)
yA <- sim(truth["pi1"], truth); yB <- sim(truth["pi2"], truth)
write.csv(data.frame(population = c("A","A","A","A","B","B","B","B"), cell = rep(c("++","+-","-+","--"), 2),
                     count = c(yA, yB)), "data/08-hui-walter-data.csv", row.names = FALSE)
lp_hw <- function(th) {
  if (!inunit(th) || th["s1"] + th["c1"] <= 1 || th["s2"] + th["c2"] <= 1) return(-Inf)
  pc <- function(pi) pi * cells(th["s1"], th["s2"]) + (1 - pi) * cells(1 - th["c1"], 1 - th["c2"])
  sum(yA * log(pc(th["pi1"]))) + sum(yB * log(pc(th["pi2"])))
}
set.seed(810)
hw <- mh(lp_hw, list(c(pi1 = .2, pi2 = .5, s1 = .8, c1 = .9, s2 = .8, c2 = .9),
                     c(pi1 = .4, pi2 = .7, s1 = .95, c1 = .6, s2 = .6, c2 = .95),
                     c(pi1 = .1, pi2 = .4, s1 = .6, c1 = .97, s2 = .95, c2 = .7),
                     c(pi1 = .3, pi2 = .8, s1 = .7, c1 = .8, s2 = .9, c2 = .8)),
         rep(.04, 6), "hui-walter", n = 8000, burn = 2000)
tab2 <- summ(hw, "Hui-Walter, flat priors")
tab2$truth <- truth[tab2$parameter]; tab2[, 3:6] <- round(tab2[, 3:6], 3)
write.csv(tab2, "data/08-hui-walter.csv", row.names = FALSE)
print(tab2)
