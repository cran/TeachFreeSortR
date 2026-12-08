# TeachFreeSortR

<!-- badges: start -->
<!-- badges: end -->

`TeachFreeSortR` est un package pédagogique pour l'analyse de données de
**tri libre** (*free sorting task*), une méthode utilisée en analyse
sensorielle et en cartographie perceptuelle. Il accompagne un cours
universitaire en français sur le tri libre, et réimplémente étape par étape
le déroulé classique de l'analyse : dissimilarité entre produits,
positionnement multidimensionnel (MDS), partition consensuelle et
comparaison de partitions — plutôt qu'une unique fonction "boîte noire".

Les méthodes de partition consensuelle suivent :

> Courcoux, Ph., Faye, P., Qannari, E.M. (2014). Determination of the
> consensus partition and cluster analysis of subjects in a free sorting
> task experiment. *Food Quality and Preference*, 32, 107-112.
> <https://doi.org/10.1016/j.foodqual.2013.06.013>

Le cours complet (en français) est disponible ici :
<https://galharret.github.io/TL/>

## Installation

Une fois publié sur le CRAN :

```r
install.packages("TeachFreeSortR")
```

Version de développement depuis GitHub :

```r
# install.packages("remotes")
remotes::install_github("GALHARRET/TeachFreeSortR")
```

## Exemple

```r
library(TeachFreeSortR)

# Données d'un tri libre : produits en lignes, individus en colonnes
tri <- data.frame(
  sujet1 = c("A", "A", "B", "B", "C"),
  sujet2 = c(1, 1, 2, 2, 2),
  sujet3 = c("X", "Y", "Y", "Z", "Z")
)
rownames(tri) <- paste0("Produit", 1:5)

# Dissimilarité totale entre produits
D <- total_dissim(tri)

# Carte perceptuelle (MDS) des produits
mds_plot(tri, k = 2, n_boot = 0)

# Partition consensuelle des produits
cons <- consensus_partition(tri, ngroups = 2, type = "cutree")
cons$consensus
```

Pour un déroulé complet et commenté, voir la vignette :

```r
vignette("tri-libre", package = "TeachFreeSortR")
```

## Fonctions principales

| Fonction | Rôle |
|---|---|
| `dissim_partition()` | Dissimilarité binaire entre produits, par individu |
| `total_dissim()` | Dissimilarité totale agrégée entre produits |
| `compute_mds()` | Positionnement multidimensionnel (MDS) |
| `bootstrap_mds()` | Stabilité de la configuration MDS (bootstrap + Procuste) |
| `mds_plot()` | Carte MDS avec ellipses de confiance |
| `consensus_partition()` | Partition consensuelle des produits |
| `mds_plot_consensus()` | Carte MDS colorée par partition consensuelle |
| `rand_index()` / `adjusted_rand_index()` | Comparaison de deux partitions |
| `ari_distance()` | Distance entre deux individus (basée sur l'ARI) |

## Contexte

Ce package est développé comme matériel de cours et n'a pas vocation à
remplacer des packages de référence plus complets sur le tri libre, tels que
`FreeSortR`. Il vise avant tout la pédagogie : chaque étape du calcul reste
accessible et modifiable par les étudiants.

## Licence

MIT © Jean-Michel Galharret
