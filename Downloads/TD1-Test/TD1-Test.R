##Série chronologique ---------------TD 1 – Prétraitemenet et lissage##

##FOTSO KWAYEP ERWAN-NELSON##

## Exercice 1

# Données initiales
i <- c(1,2,3,4,5,6,7,8,9,10)
ti <- c(0.31, 1.01, 1.33, 1.86, 2.86, 3.15, 3.30, 4.49, 4.54, 4.72)
yi <- c(0.98, 1.02, 1.05, 1.13, 1.67, 2.02, 2.20, 5.06, 5.20, 6.01)

#1 Calculez les séries transformées
z1i <- log(yi)
z1i
z2i <- sqrt(yi)
z2i
z3i <- yi^(1/4)
z3i

#2  calculons la tendance linéaire de la série.
lm_yi <- lm(yi~ti)
lm_z1i <- lm(z1i~ti)
lm_z2i <- lm(z2i~ti)
lm_z3i <- lm(z3i~ti)

#3  Calculons les prédictions
yi_predic <- predict(lm_yi) 
Z1i_predic <- predict(lm_z1i)
Z2i_predic <- predict(lm_z2i)
Z3i_predic <- predict(lm_z3i)

#4  Calculepons les résidus pour chacune de ces séries

e_yi <- yi - yi_predic 
e_yi
e_z1i <- yi - exp(Z1i_predic)
e_z1i
e_z2i <- yi - (Z2i_predic)^2
e_z2i
e_z3i <- yi - (Z3i_predic)^4
e_z3i

#5  Calculons le MSE pour chacune de ces tendances linéaires

MSE_yi <- mean(e_yi^2)  
MSE_yi
MSE_z1i <- mean(e_z1i^2)
MSE_z1i
MSE_z2i <- mean(e_z2i^2)
MSE_z2i
MSE_z3i <- mean(e_z3i^2)
MSE_z3i


#6 la transformation la plus adaptée est: MSE_z1i

## Exercice 2 :





