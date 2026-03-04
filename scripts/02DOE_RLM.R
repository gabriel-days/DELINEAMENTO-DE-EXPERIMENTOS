##1
# O conjunto de dados mtcars já existe no R, não precisa importar
dados <- mtcars

# Criando o modelo linear (lm = linear model)
modelo <- lm(mpg ~ hp + wt, data = dados)

##2
# Isso vai te dar o R-quadrado, Erro Padrão, Coeficientes, Valor-P, etc.
summary(modelo)

# O summary() não mostra o intervalo de confiança (95% Inferior/Superior). 
# Para pegar os intervalos, use:
confint(modelo)

# Gera a tabela de Análise de Variância
anova(modelo)

##3
# Criando uma tabela com o valor real, a previsão e o erro (resíduo)
resultados_residuos <- data.frame(
  Observacao = 1:nrow(dados),
  Real_mpg = dados$mpg,
  Previsto_mpg = fitted(modelo),
  Residuos = residuals(modelo)
)

# Mostrando as primeiras linhas para você ver
head(resultados_residuos)

##4
plot(modelo, which = 2, main = "Plotagem de Probabilidade Normal")

# Gráfico para 'hp'
plot(dados$hp, residuals(modelo), 
     main = "hp Plotagem de resíduos",
     xlab = "hp", ylab = "Resíduos", pch = 16, col = "darkblue")
abline(h = 0, lty = 2, col = "gray") # Adiciona a linha do zero

# Gráfico para 'wt'
plot(dados$wt, residuals(modelo), 
     main = "wt Plotagem de resíduos",
     xlab = "wt", ylab = "Resíduos", pch = 16, col = "darkblue")
abline(h = 0, lty = 2, col = "gray") # Adiciona a linha do zero