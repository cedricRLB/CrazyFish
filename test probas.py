import numpy as np
import matplotlib.pyplot as plt

# Définition des états initiaux et finaux
etat_a = np.array([0.58, 0.21, 0.109, 0.06, 0.028, 0.012, 0.001])
etat_b = np.array([0.25, 0.24, 0.2, 0.15, 0.1, 0.05, 0.01])

# Nombre d'étapes d'interpolation
n_steps = 50

# Génération des interpolations
interpolations = [etat_a * (1 - t) + etat_b * t for t in np.linspace(0, 1, n_steps)]

# Normalisation pour assurer que la somme reste 1
interpolations = [arr / arr.sum() for arr in interpolations]

niveau_test = 2
print(etat_a * (1 - niveau_test) + etat_b * niveau_test)

# Affichage des interpolations
plt.figure(figsize=(10, 6))
for i, serie in enumerate(np.array(interpolations).T):
    plt.plot(range(n_steps), serie, label=f'Variable {i+1}')
plt.xlabel("Étapes d'interpolation")
plt.ylabel("Valeur normalisée")
plt.title("Interpolation Normalisée de A vers B")
plt.legend()
plt.show()