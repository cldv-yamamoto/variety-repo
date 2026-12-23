set.seed(42)
df <- data.frame(x = 1:50)
df$y <- 3 * df$x + rnorm(50, sd = 10)

fit <- lm(y ~ x, data = df)
print(summary(fit)$coefficients)

plot(df$x, df$y, pch = 19, col = "steelblue", main = "Linear Regression")
abline(fit, col = "tomato", lwd = 2)
