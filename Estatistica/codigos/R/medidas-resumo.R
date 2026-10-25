# Moda
moda <- function(x, na.rm = TRUE) {
  if (na.rm) x <- x[!is.na(x)]
  if (length(x) == 0) return(x[0])
  
  ux <- unique(x)
  cont <- tabulate(match(x, ux)) 
  ux[cont == max(cont)]

}

# Coeficiente de Variação
cv <- function(x) sd(x) / mean(x)

# Coeficientes de Assimetria
pearson_1 <- function(x, na.rm = TRUE) {
  if (na.rm) x <- x[!is.na(x)]
  (mean(x) - moda(x)[1]) / sd(x)
}

pearson_2 <- function(x, na.rm = TRUE) {
  if (na.rm) x <- x[!is.na(x)]
  3 * (mean(x) - median(x)) / sd(x)
}

skew_quantilic <- function(x, na.rm = TRUE) {
  if (na.rm) x <- x[!is.na(x)]
  q <- quantile(x, c(0.25, 0.5, 0.75), names = FALSE)
  (q[1] + q[3] - 2 * q[2]) / (q[3] - q[1])
}

skew_fisher <- function(x, na.rm = TRUE) {
  if (na.rm) x <- x[!is.na(x)]
  n <- length(x)
  sigma <- sqrt(mean((x - mean(x))^2))
  sqrt(n * (n-1)) / (n-2) * sum((x - mean(x))^3) / (n * sigma^3)
}

hist(cd_brasil$pop_urbana)
log_dados <- log(cd_brasil$pop_urbana)
hist(log_dados)
pearson_2(cd_brasil$pop_urbana)
skew_fisher(cd_brasil$pop_urbana)
pearson_2(log_dados)
skew_quantilic(log_dados)
skew_fisher(log_dados)
