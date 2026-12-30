# ============================================================
# 4. COMPLÉMENT : AUTOMATISATION EN PYTHON
# ============================================================

# a. Analyse automatique des données réelles

import yfinance as yf
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
# Liste des séries financières

tickers = {
    "GSPC": "^GSPC",
    "IXIC": "^IXIC",
    "AAPL": "AAPL",
    "TSLA": "TSLA",
    "SPY": "SPY",
    "QQQ": "QQQ",
    "EURUSD": "EURUSD=X",
    "BTCUSD": "BTC-USD",
    "ETHUSD": "ETH-USD",
    "GOLD": "GC=F"
}
# Téléchargement automatique des données réelles

donnees_reelles = {}

for nom, ticker in tickers.items():
    print(f"Téléchargement de {nom}...")
    
    data = yf.download(
        ticker,
        progress=False
    )
    
    donnees_reelles[nom] = data

print("Téléchargement terminé.")
# Extraction des prix de clôture et calcul des rentabilités

prix = {}
rentabilites = {}

for nom, data in donnees_reelles.items():

    prix_cloture = data["Close"].squeeze()

    rendement = prix_cloture.pct_change().dropna()

    prix[nom] = prix_cloture
    rentabilites[nom] = rendement

    print(f"Rentabilités calculées pour {nom}")

print("Calcul des rentabilités terminé.")

# Statistiques descriptives des rentabilités

statistiques = {}

for nom, rendement in rentabilites.items():

    statistiques[nom] = {
        "Moyenne": rendement.mean(),
        "Variance": rendement.var(),
        "Ecart_type": rendement.std(),
        "Minimum": rendement.min(),
        "Maximum": rendement.max()
    }

# Conversion en tableau
tableau_stats = pd.DataFrame(statistiques).T

print("\nStatistiques descriptives :")
print(tableau_stats)

# Création automatique des graphiques

import os

os.makedirs("Graphiques_Python", exist_ok=True)

for nom in tickers.keys():

    # Graphique des prix
    plt.figure(figsize=(12, 6))
    prix[nom].plot()
    plt.title(f"Évolution du prix - {nom}")
    plt.xlabel("Date")
    plt.ylabel("Prix")
    plt.tight_layout()
    plt.savefig(f"Graphiques_Python/{nom}_prix.png")
    plt.close()

    # Graphique des rentabilités
    plt.figure(figsize=(12, 6))
    rentabilites[nom].plot()
    plt.title(f"Évolution des rentabilités - {nom}")
    plt.xlabel("Date")
    plt.ylabel("Rentabilité")
    plt.tight_layout()
    plt.savefig(f"Graphiques_Python/{nom}_rentabilites.png")
    plt.close()

print("Graphiques des données réelles enregistrés.")

# ============================================================
# b. Analyse automatique des données simulées
# ============================================================

from statsmodels.tsa.arima_process import ArmaProcess

np.random.seed(123)

n = 1000

# Paramètres des modèles ARMA

modeles = {
    "AR1":    ([0.7], []),
    "AR2":    ([0.5, 0.2], []),
    "AR3":    ([0.4, 0.2, 0.1], []),
    "MA1":    ([], [0.6]),
    "MA2":    ([], [0.5, 0.3]),
    "MA3":    ([], [0.4, 0.3, 0.2]),
    "ARMA11": ([0.5], [0.4]),
    "ARMA12": ([0.5], [0.4, 0.2]),
    "ARMA21": ([0.5, 0.2], [0.4]),
    "ARMA22": ([0.5, 0.2], [0.4, 0.2])
}
# Simulation automatique des séries

series_simulees = {}

for nom, (ar_params, ma_params) in modeles.items():

    # Convention utilisée par statsmodels
    ar = np.r_[1, -np.array(ar_params)]
    ma = np.r_[1, np.array(ma_params)]

    processus = ArmaProcess(ar, ma)

    serie = processus.generate_sample(nsample=n)

    series_simulees[nom] = serie

    print(f"Série simulée : {nom}")

print("Simulation des séries terminée.")

# Statistiques des séries simulées

from statsmodels.tsa.stattools import acf

stats_simulees = {}

for nom, serie in series_simulees.items():

    autocorr = acf(serie, nlags=3, fft=False)

    stats_simulees[nom] = {
        "Moyenne": np.mean(serie),
        "Variance": np.var(serie, ddof=1),
        "Autocorrelation_lag1": autocorr[1],
        "Autocorrelation_lag2": autocorr[2],
        "Autocorrelation_lag3": autocorr[3]
    }

# Conversion en tableau
tableau_stats_simulees = pd.DataFrame(stats_simulees).T

print("\nStatistiques des séries simulées :")
print(tableau_stats_simulees)

# Sauvegarde automatique des trajectoires et corrélogrammes

from statsmodels.graphics.tsaplots import plot_acf

os.makedirs("Graphiques_Python_Simulees", exist_ok=True)

for nom, serie in series_simulees.items():

    # Trajectoire de la série simulée
    plt.figure(figsize=(12, 6))
    plt.plot(serie)
    plt.title(f"Trajectoire simulée du modèle {nom}")
    plt.xlabel("Temps")
    plt.ylabel("Valeur")
    plt.tight_layout()
    plt.savefig(f"Graphiques_Python_Simulees/{nom}_trajectoire.png")
    plt.close()

    # Corrélogramme
    fig, ax = plt.subplots(figsize=(12, 6))
    plot_acf(serie, lags=30, ax=ax)
    ax.set_title(f"Corrélogramme du modèle {nom}")
    plt.tight_layout()
    plt.savefig(f"Graphiques_Python_Simulees/{nom}_ACF.png")
    plt.close()

print("Graphiques des séries simulées enregistrés.")
