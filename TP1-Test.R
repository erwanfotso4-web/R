##################################################################
########### Tests_hyothèses-----TP1 – Estimation
### FOTSO KWAYEP
### 06/11/2025
###################################################################

setwd('C:/Users/W10/Downloads/TP1-Test')# ou je mets mon chemin(je choisi telech
#argement ou documets ou ...)
getwd() # verifier que ça fonctionne rééllement.

##### 1 Estimateur de l'espérence ####

## 1.
"La formule pour l'estimateur de l'espérence est la moyenne empirique"

## 2.
x <- rnorm(1e4, mean = 0, sd = 1)
x

#### 3. 
hat_mu <- mean(x)
hat_mu

## 4.
moyenne <- rep(NA,length(x))
for (i in 1:length(x)){
  moyenne[i] <- mean(x[1:i])
}
moyenne

## 5.
plot(moyenne, type = "l")

## 6.
abline(h = 0, col = "red", lwd = 2, lty = 2)

## 7.
"On remarque que plus le n est grand plus la moyenne tend vers 0 qui est la 
qui est la moyenne de la loi normale, c'est la loi faible des grands nombres qui
nous le dit."




