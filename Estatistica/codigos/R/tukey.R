library(MASS)

boxcox_transformer <- function(lambda) {
  if (lambda == 0) {
    return(function(x) log(x))
  }
  else {
    return(function(x) (x^lambda - 1) / lambda)
  }
}

obj_x <- function(x) {
  n <- length(x)
  function(lambda) {
    y <- boxcox_transformer(lambda)(x)
    mu <- mean(y)
    sigma2 <- (n-1)/n * var(y)
    -n/2 * log(sigma2) - 1/(2*sigma2) * sum((y - mu)^2) + (lambda - 1) * sum(log(x))
  }
}

x = rgamma(100, 0.5)
f <- obj_x(x)
opt <- optim(par = c(0), fn = f, method = "Brent", lower = -3, upper = 3, control = list(fnscale = -1))
dados <- boxcox_transformer(opt$par)(x)

bc <- boxcox(x ~ 1, plotit = FALSE)
lambda_otimo <- bc$x[which.max(bc$y)]


hist(x)
hist(dados)
hist(boxcox_transformer(lambda_otimo)(x))
