## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  fig.width = 6,
  fig.height = 5
)

## ----setup--------------------------------------------------------------------
library(TeachFreeSortR)

## ----data---------------------------------------------------------------------
set.seed(1)

tri <- data.frame(
  sujet1 = c("A", "A", "B", "B", "C"),
  sujet2 = c(1, 1, 2, 2, 2),
  sujet3 = c("X", "Y", "Y", "Z", "Z"),
  sujet4 = c("A", "A", "A", "B", "B"),
  sujet5 = c(1, 2, 2, 2, 3)
)
rownames(tri) <- paste0("Produit", 1:5)

tri

## ----dissim-partition---------------------------------------------------------
dissim_partition(tri)$sujet1

## ----total-dissim-------------------------------------------------------------
D <- total_dissim(tri)
D

## ----compute-mds--------------------------------------------------------------
config <- compute_mds(D, k = 2)
config$points
config$stress

## ----mds-plot-fast------------------------------------------------------------
mds_plot(tri, k = 2, n_boot = 0)

## ----mds-plot-boot------------------------------------------------------------
mds_plot(tri, k = 2, n_boot = 50)

## ----consensus----------------------------------------------------------------
cons <- consensus_partition(tri, ngroups = 2, type = "cutree")
cons$consensus
cons$crit

## ----consensus-auto-----------------------------------------------------------
cons_auto <- consensus_partition(tri, ngroups = 0, type = "cutree")
cons_auto$consensus
cons_auto$crit

## ----mds-plot-consensus-------------------------------------------------------
mds_plot_consensus(tri, k = 2, n_boot = 50, ngroups = 2)

## ----compare------------------------------------------------------------------
rand_index(tri$sujet1, tri$sujet4)
adjusted_rand_index(tri$sujet1, tri$sujet4)

## ----ari-distance-------------------------------------------------------------
ari_distance(tri, "sujet1", "sujet4")

