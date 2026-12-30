# ============================================================
# PROJET D'ÉCONOMÉTRIE DES SÉRIES TEMPORELLES
# ============================================================

# 1. DONNÉES RÉELLES
# a. Téléchargement des séries temporelles sur Yahoo Finance
install.packages("quantmod")
# Chargement du package nécessaire

library(quantmod)
# Première série : indice S&P 500

getSymbols("^GSPC", src = "yahoo")
head(GSPC)
# Deuxième série : indice NASDAQ Composite

getSymbols("^IXIC", src = "yahoo")
head(IXIC)
# Troisième série : action Apple

getSymbols("AAPL", src = "yahoo")

head(AAPL)
# Quatrième série : action Tesla

getSymbols("TSLA", src = "yahoo")

head(TSLA)
# Cinquième série : ETF SPDR S&P 500

getSymbols("SPY", src = "yahoo")

head(SPY)
# Sixième série : ETF Invesco QQQ

getSymbols("QQQ", src = "yahoo")

head(QQQ)
# Septième série : taux de change EUR/USD

EURUSD <- getSymbols("EURUSD=X", src = "yahoo", auto.assign = FALSE)

head(EURUSD)
# Huitième série : crypto-monnaie Bitcoin

BTCUSD <- getSymbols("BTC-USD",
                     src = "yahoo",
                     auto.assign = FALSE)

head(BTCUSD)
# Neuvième série : crypto-monnaie Ethereum

ETHUSD <- getSymbols("ETH-USD", src = "yahoo", auto.assign = FALSE)

head(ETHUSD)
# Dixième série : Futures sur l'or

GOLD <- getSymbols("GC=F", src = "yahoo", auto.assign = FALSE)

head(GOLD)
# ============================================================
# b. Transformation des prix en rentabilités
# ============================================================

# Première série : S&P 500

# Prix de clôture
prix_GSPC <- Cl(GSPC)

# Calcul des rentabilités
rend_GSPC <- dailyReturn(prix_GSPC, type = "arithmetic")
plot(prix_GSPC,
     main = "Évolution du prix du S&P 500",
     xlab = "Date",
     ylab = "Prix")

# Création du dossier Graphiques
dir.create("Graphiques", showWarnings = FALSE)

# Graphique du prix du S&P 500
png("Graphiques/GSPC_prix.png",
    width = 1200,
    height = 800)

plot(prix_GSPC,
     main = "Évolution du prix du S&P 500",
     xlab = "Date",
     ylab = "Prix")

dev.off()
# Graphique des rentabilités du S&P 500

plot(rend_GSPC,
     main = "Évolution des rentabilités du S&P 500",
     xlab = "Date",
     ylab = "Rentabilité")
png("Graphiques/GSPC_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_GSPC,
     main = "Évolution des rentabilités du S&P 500",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Deuxième série : NASDAQ Composite

# Prix de clôture
prix_IXIC <- Cl(IXIC)

# Calcul des rentabilités
rend_IXIC <- dailyReturn(prix_IXIC, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/IXIC_prix.png",
    width = 1200,
    height = 800)

plot(prix_IXIC,
     main = "Évolution du prix du NASDAQ Composite",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/IXIC_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_IXIC,
     main = "Évolution des rentabilités du NASDAQ Composite",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Troisième série : action Apple

# Prix de clôture
prix_AAPL <- Cl(AAPL)

# Calcul des rentabilités
rend_AAPL <- dailyReturn(prix_AAPL, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/AAPL_prix.png",
    width = 1200,
    height = 800)

plot(prix_AAPL,
     main = "Évolution du prix de l'action Apple",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/AAPL_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_AAPL,
     main = "Évolution des rentabilités de l'action Apple",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Quatrième série : action Tesla

# Prix de clôture
prix_TSLA <- Cl(TSLA)

# Calcul des rentabilités
rend_TSLA <- dailyReturn(prix_TSLA, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/TSLA_prix.png",
    width = 1200,
    height = 800)

plot(prix_TSLA,
     main = "Évolution du prix de l'action Tesla",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/TSLA_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_TSLA,
     main = "Évolution des rentabilités de l'action Tesla",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Cinquième série : ETF SPDR S&P 500

# Prix de clôture
prix_SPY <- Cl(SPY)

# Calcul des rentabilités
rend_SPY <- dailyReturn(prix_SPY, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/SPY_prix.png",
    width = 1200,
    height = 800)

plot(prix_SPY,
     main = "Évolution du prix de l'ETF SPY",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/SPY_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_SPY,
     main = "Évolution des rentabilités de l'ETF SPY",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Sixième série : ETF Invesco QQQ

# Prix de clôture
prix_QQQ <- Cl(QQQ)

# Calcul des rentabilités
rend_QQQ <- dailyReturn(prix_QQQ, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/QQQ_prix.png",
    width = 1200,
    height = 800)

plot(prix_QQQ,
     main = "Évolution du prix de l'ETF QQQ",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/QQQ_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_QQQ,
     main = "Évolution des rentabilités de l'ETF QQQ",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Septième série : taux de change EUR/USD

# Prix de clôture
prix_EURUSD <- Cl(EURUSD)

# Calcul des rentabilités
rend_EURUSD <- dailyReturn(prix_EURUSD, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/EURUSD_prix.png",
    width = 1200,
    height = 800)

plot(prix_EURUSD,
     main = "Évolution du taux de change EUR/USD",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/EURUSD_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_EURUSD,
     main = "Évolution des rentabilités EUR/USD",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Huitième série : crypto-monnaie Bitcoin

# Prix de clôture
prix_BTCUSD <- Cl(BTCUSD)

# Calcul des rentabilités
rend_BTCUSD <- dailyReturn(prix_BTCUSD, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/BTCUSD_prix.png",
    width = 1200,
    height = 800)

plot(prix_BTCUSD,
     main = "Évolution du prix du Bitcoin",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/BTCUSD_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_BTCUSD,
     main = "Évolution des rentabilités du Bitcoin",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Neuvième série : crypto-monnaie Ethereum

# Prix de clôture
prix_ETHUSD <- Cl(ETHUSD)

# Calcul des rentabilités
rend_ETHUSD <- dailyReturn(prix_ETHUSD, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/ETHUSD_prix.png",
    width = 1200,
    height = 800)

plot(prix_ETHUSD,
     main = "Évolution du prix de l'Ethereum",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/ETHUSD_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_ETHUSD,
     main = "Évolution des rentabilités de l'Ethereum",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# Dixième série : Futures sur l'or

# Prix de clôture
prix_GOLD <- Cl(GOLD)

# Calcul des rentabilités
rend_GOLD <- dailyReturn(prix_GOLD, type = "arithmetic")

# Sauvegarde du graphique des prix
png("Graphiques/GOLD_prix.png",
    width = 1200,
    height = 800)

plot(prix_GOLD,
     main = "Évolution du prix des Futures sur l'or",
     xlab = "Date",
     ylab = "Prix")

dev.off()

# Sauvegarde du graphique des rentabilités
png("Graphiques/GOLD_rentabilites.png",
    width = 1200,
    height = 800)

plot(rend_GOLD,
     main = "Évolution des rentabilités des Futures sur l'or",
     xlab = "Date",
     ylab = "Rentabilité")

dev.off()
# ============================================================
# c. Statistiques descriptives
# ============================================================

# Fonction de calcul des statistiques descriptives
stats_desc <- function(x) {
  c(
    Moyenne = mean(x, na.rm = TRUE),
    Variance = var(x, na.rm = TRUE),
    Ecart_type = sd(x, na.rm = TRUE),
    Minimum = min(x, na.rm = TRUE),
    Maximum = max(x, na.rm = TRUE)
  )
}
# Calcul pour les 10 séries

statistiques <- rbind(
  GSPC   = stats_desc(rend_GSPC),
  IXIC   = stats_desc(rend_IXIC),
  AAPL   = stats_desc(rend_AAPL),
  TSLA   = stats_desc(rend_TSLA),
  SPY    = stats_desc(rend_SPY),
  QQQ    = stats_desc(rend_QQQ),
  EURUSD = stats_desc(rend_EURUSD),
  BTCUSD = stats_desc(rend_BTCUSD),
  ETHUSD = stats_desc(rend_ETHUSD),
  GOLD   = stats_desc(rend_GOLD)
)

statistiques
# ============================================================
# d. Analyse visuelle de la stationnarité
# ============================================================

# L'analyse visuelle sera réalisée à partir des graphiques
# des prix et des rentabilités déjà obtenus précédemment.
# ============================================================
# 2. DONNÉES SIMULÉES
# ============================================================
# a. Simulation des modèles ARMA stationnaires

# Modèle AR(1)

set.seed(123)

AR1 <- arima.sim(
  model = list(ar = 0.7),
  n = 1000
)
# Sauvegarde de la trajectoire du modèle AR(1)

png("Graphiques/AR1_trajectoire.png",
    width = 1200,
    height = 800)

plot(AR1,
     type = "l",
     main = "Trajectoire simulée du modèle AR(1)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle AR(2)

set.seed(123)

AR2 <- arima.sim(
  model = list(ar = c(0.5, 0.2)),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle AR(2)

png("Graphiques/AR2_trajectoire.png",
    width = 1200,
    height = 800)

plot(AR2,
     type = "l",
     main = "Trajectoire simulée du modèle AR(2)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle AR(3)

set.seed(123)

AR3 <- arima.sim(
  model = list(ar = c(0.4, 0.2, 0.1)),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle AR(3)

png("Graphiques/AR3_trajectoire.png",
    width = 1200,
    height = 800)

plot(AR3,
     type = "l",
     main = "Trajectoire simulée du modèle AR(3)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle MA(1)

set.seed(123)

MA1 <- arima.sim(
  model = list(ma = 0.6),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle MA(1)

png("Graphiques/MA1_trajectoire.png",
    width = 1200,
    height = 800)

plot(MA1,
     type = "l",
     main = "Trajectoire simulée du modèle MA(1)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle MA(2)

set.seed(123)

MA2 <- arima.sim(
  model = list(ma = c(0.5, 0.3)),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle MA(2)

png("Graphiques/MA2_trajectoire.png",
    width = 1200,
    height = 800)

plot(MA2,
     type = "l",
     main = "Trajectoire simulée du modèle MA(2)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle MA(3)

set.seed(123)

MA3 <- arima.sim(
  model = list(ma = c(0.4, 0.3, 0.2)),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle MA(3)

png("Graphiques/MA3_trajectoire.png",
    width = 1200,
    height = 800)

plot(MA3,
     type = "l",
     main = "Trajectoire simulée du modèle MA(3)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle ARMA(1,1)

set.seed(123)

ARMA11 <- arima.sim(
  model = list(ar = 0.5, ma = 0.4),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle ARMA(1,1)

png("Graphiques/ARMA11_trajectoire.png",
    width = 1200,
    height = 800)

plot(ARMA11,
     type = "l",
     main = "Trajectoire simulée du modèle ARMA(1,1)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle ARMA(1,2)

set.seed(123)

ARMA12 <- arima.sim(
  model = list(ar = 0.5, ma = c(0.4, 0.2)),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle ARMA(1,2)

png("Graphiques/ARMA12_trajectoire.png",
    width = 1200,
    height = 800)

plot(ARMA12,
     type = "l",
     main = "Trajectoire simulée du modèle ARMA(1,2)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle ARMA(2,1)

set.seed(123)

ARMA21 <- arima.sim(
  model = list(ar = c(0.5, 0.2), ma = 0.4),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle ARMA(2,1)

png("Graphiques/ARMA21_trajectoire.png",
    width = 1200,
    height = 800)

plot(ARMA21,
     type = "l",
     main = "Trajectoire simulée du modèle ARMA(2,1)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# Modèle ARMA(2,2)

set.seed(123)

ARMA22 <- arima.sim(
  model = list(
    ar = c(0.5, 0.2),
    ma = c(0.4, 0.2)
  ),
  n = 1000
)

# Sauvegarde de la trajectoire du modèle ARMA(2,2)

png("Graphiques/ARMA22_trajectoire.png",
    width = 1200,
    height = 800)

plot(ARMA22,
     type = "l",
     main = "Trajectoire simulée du modèle ARMA(2,2)",
     xlab = "Temps",
     ylab = "Valeur")

dev.off()
# ============================================================
# c. Propriétés statistiques des séries simulées
# ============================================================

# Fonction de calcul
stats_sim <- function(x) {
  acf_x <- acf(x, plot = FALSE)$acf
  
  c(
    Moyenne = mean(x),
    Variance = var(x),
    Autocorrelation_lag1 = acf_x[2],
    Autocorrelation_lag2 = acf_x[3],
    Autocorrelation_lag3 = acf_x[4]
  )
}
# Calcul pour tous les modèles simulés

stats_simulees <- rbind(
  AR1    = stats_sim(AR1),
  AR2    = stats_sim(AR2),
  AR3    = stats_sim(AR3),
  MA1    = stats_sim(MA1),
  MA2    = stats_sim(MA2),
  MA3    = stats_sim(MA3),
  ARMA11 = stats_sim(ARMA11),
  ARMA12 = stats_sim(ARMA12),
  ARMA21 = stats_sim(ARMA21),
  ARMA22 = stats_sim(ARMA22)
)

stats_simulees
# ============================================================
# d. Corrélogrammes et analyse de la stationnarité
# ============================================================

# Fonction pour sauvegarder les corrélogrammes

sauvegarder_acf <- function(serie, nom) {
  
  png(paste0("Graphiques/", nom, "_ACF.png"),
      width = 1200,
      height = 800)
  
  acf(serie,
      main = paste("Corrélogramme du modèle", nom))
  
  dev.off()
}
# Corrélogrammes des modèles AR

sauvegarder_acf(AR1, "AR1")
sauvegarder_acf(AR2, "AR2")
sauvegarder_acf(AR3, "AR3")

# Corrélogrammes des modèles MA

sauvegarder_acf(MA1, "MA1")
sauvegarder_acf(MA2, "MA2")
sauvegarder_acf(MA3, "MA3")

# Corrélogrammes des modèles ARMA

sauvegarder_acf(ARMA11, "ARMA11")
sauvegarder_acf(ARMA12, "ARMA12")
sauvegarder_acf(ARMA21, "ARMA21")
sauvegarder_acf(ARMA22, "ARMA22")
# ============================================================
# 3. COMPARAISON
# ============================================================

# a. Comparaison de la stationnarité des prix et des rentabilités
# L'interprétation sera présentée dans le rapport.

# b. Comparaison entre les rentabilités réelles
# et les trajectoires des séries simulées
# L'interprétation sera présentée dans le rapport.
