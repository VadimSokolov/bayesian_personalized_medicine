# Helpers for chapter 3 (Modal Doctor, Bayesian Patient). Ported from simulation.py of the authors' Modal Doctor paper
# (May 2026 version, ~/pap/docbayes/code). In the lymph node (LNI) state that version, unlike the draft's, models missed
# nodal disease as progression to prostate cancer death by year 11 to 13 (paths end before the horizon), and RP+ as a
# 50/50 mix of cure and failure over the full horizon.
STATES <- c("OC", "CP", "SVI", "LNI")
ACTIONS <- c("AS", "RPp", "RPm", "EBRT", "HIFU")
H <- 30

# Beta(alpha, beta) with mean pihat and P(|pi - pihat| <= eps) = c
calib_abs <- function(pihat, c, eps) {
  gap <- function(n) diff(pbeta(c(max(0, pihat - eps), min(1, pihat + eps)), pihat * n, (1 - pihat) * n)) - c
  n <- uniroot(gap, c(0.5, 5000))$root
  c(alpha = pihat * n, beta = (1 - pihat) * n)
}
# Beta(alpha, beta) with mean pihat whose q-quantile equals thr; largest root in n
calib_thr <- function(pihat, thr, q = 0.975) {
  gap <- function(n) qbeta(q, pihat * n, (1 - pihat) * n) - thr
  ns <- exp(seq(log(1), log(10000), length.out = 400)); v <- sapply(ns, gap)
  i <- max(which(v[-length(v)] * v[-1] < 0))
  n <- uniroot(gap, c(ns[i], ns[i + 1]))$root
  c(alpha = pihat * n, beta = (1 - pihat) * n)
}

# Discounted QALYs of a phase list (rows: q, duration)
dqaly <- function(ph, r) {
  Tj <- cumsum(ph$d); T0 <- Tj - ph$d
  sum(ph$q * (exp(-r * T0) - exp(-r * Tj)) / r)
}
P <- function(...) { a <- c(...); data.frame(q = a[c(TRUE, FALSE)], d = a[c(FALSE, TRUE)]) }
traj <- list(
  RPp = list(OC = P(.87, .5, .95, H - .5), CP = P(.87, .5, .94, H - .5),
             SVI = P(.87, .5, .78, 1, .92, H - 1.5),
             LNI = P(.87, .5, .84, 1.5, .89, 10, .74, 3, .61, 3, .46, H - 18)),
  RPm = list(OC = P(.87, .5, .96, H - .5), CP = P(.87, .5, .93, H - .5),
             SVI = P(.87, .5, .93, 5, .78, 3, .62, 2, .55, H - 10.5),
             LNI = P(.87, .5, .92, 4.5, .65, 2, .50, 2, .35, 2, .20, 2)),
  EBRT = list(OC = P(.85, 1, .91, H - 1), CP = P(.85, 1, .89, H - 1),
              SVI = P(.85, 1, .88, 7, .72, 3, .60, 2, .50, H - 13),
              LNI = P(.85, 1, .86, 4, .65, 3, .45, 2, .25, 2)),
  HIFU = list(OC = P(.93, .5, .96, H - .5), CP = P(.93, .5, .94, 5, .85, .5, .92, H - 6),
              SVI = P(.93, .5, .88, 4, .74, 3, .60, 2, .55, H - 9.5),
              LNI = P(.93, .5, .86, 3.5, .65, 3, .50, 2, .30, 2)),
  AS = list(OC = P(.97, H), CP = P(.95, 3, .85, .5, .91, H - 3.5),
            SVI = P(.93, 3, .85, .5, .78, 4, .62, 3, .50, H - 10.5),
            LNI = P(.95, 2, .78, 1, .65, 2, .45, 3, .30, 3, .20, 2)))
# State by action utility matrix at discount rate r
Umat <- function(r) sapply(ACTIONS, function(a) sapply(STATES, function(s) dqaly(traj[[a]][[s]], r)))
eu <- function(pi, r) drop(pi %*% Umat(r))
# Certainty equivalent E[U] - (alpha/2) Var(U), with U = sum_k pi_k U_k and the variance over independent Beta draws of pi renormalised to the simplex (ambiguity about the state probabilities, not outcome risk); seeded so every call is reproducible
ce <- function(hyper, r, alpha, n = 1e5, seed = 42) {
  set.seed(seed)
  pis <- sapply(STATES, function(s) rbeta(n, hyper[[s]][1], hyper[[s]][2])); pis <- pis / rowSums(pis)
  u <- pis %*% Umat(r)
  colMeans(u) - alpha / 2 * apply(u, 2, var)
}
bayes_map <- function(pi, r) {
  U <- Umat(r); e <- drop(pi %*% U); m <- U[which.max(pi), ]
  list(bayes = ACTIONS[which.max(e)], map = ACTIONS[which.max(m)], wedge = max(e) - e[which.max(m)], eu = e)
}
# Hyperpriors of the low risk patient (OC and CP from reported accuracy, SVI and LNI anchored to a 5 percent threshold at quantile q)
hyper_low <- function(q = 0.975) {
  b <- calib_thr(0.01, 0.05, q)
  list(OC = calib_abs(0.78, 0.85, 0.10), CP = calib_abs(0.20, 0.75, 0.10), SVI = b, LNI = b)
}
PI_LOW <- c(0.78, 0.20, 0.01, 0.01); PI_MID <- c(0.45, 0.40, 0.07, 0.08); PI_2004 <- c(0.61, 0.35, 0.02, 0.02)
