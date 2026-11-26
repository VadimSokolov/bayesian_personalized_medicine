# Backward induction for the single arm stopping example (n_max = 60, Beta(3,7) prior).
stop_dp <- function(M = 10, cost = 0.002, p0 = 0.3, N = 60, a = 3, b = 7) {
  V <- vector("list", N + 1); cont <- vector("list", N + 1)
  phat <- function(n, x) (a + x) / (a + b + n)
  V[[N + 1]] <- pmax(M * (phat(N, 0:N) - p0), 0)
  for (n in (N - 1):0) {
    x <- 0:n; ph <- phat(n, x)
    wait <- -cost + ph * V[[n + 2]][x + 2] + (1 - ph) * V[[n + 2]][x + 1]
    stopv <- pmax(M * (ph - p0), 0)
    V[[n + 1]] <- pmax(stopv, wait); cont[[n + 1]] <- wait > stopv
  }
  list(cont = cont, N = N, M = M, p0 = p0, a = a, b = b)
}
# Exact operating characteristics: P(adopt) and expected sample size at true p.
stop_oc <- function(d, p) {
  pr <- 1; adopt <- 0; en <- 0
  for (n in 0:d$N) {
    x <- 0:n
    go <- if (n < d$N) d$cont[[n + 1]] else rep(FALSE, n + 1)
    st <- pr * !go
    adopt <- adopt + sum(st[(d$a + x) / (d$a + d$b + n) > d$p0])
    en <- en + n * sum(st)
    if (n < d$N) { nxt <- numeric(n + 2)
      nxt[x + 2] <- nxt[x + 2] + (pr * go) * p; nxt[x + 1] <- nxt[x + 1] + (pr * go) * (1 - p); pr <- nxt }
  }
  c(adopt = adopt, n = en)
}
