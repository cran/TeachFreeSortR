#' Rand Index between two partitions
#'
#' Computes the (unadjusted) Rand Index (RI) between two partitions of the
#' same set of objects (Rand, 1971), i.e. the proportion of pairs of objects
#' on which the two partitions agree (placed together in both, or apart in
#' both).
#'
#' @param part1,part2 Two vectors of group labels (numeric, character, or
#'   factor), of the same length, giving the partition of each object under
#'   two different classifications.
#'
#' @return A single numeric value (RI) between 0 and 1, equal to 1 for
#'   identical partitions.
#'
#' @references
#' Rand, W.M. (1971). Objective criteria for the evaluation of clustering
#' methods. \emph{Journal of the American Statistical Association}, 66(336),
#' 846-850.
#'
#' @examples
#' part1 <- c("A", "A", "B", "B")
#' part2 <- c(1, 1, 1, 2)
#' rand_index(part1, part2)
#'
#' @export
rand_index <- function(part1, part2) {

  if (length(part1) != length(part2)) {
    stop("`part1` and `part2` must have the same length.")
  }

  tab <- table(part1, part2)
  n <- length(part1)

  sum_comb_tab <- sum(choose(tab, 2))
  sum_comb_rows <- sum(choose(rowSums(tab), 2))
  sum_comb_cols <- sum(choose(colSums(tab), 2))
  comb_n <- choose(n, 2)

  agreements <- comb_n + 2 * sum_comb_tab - sum_comb_rows - sum_comb_cols

  agreements / comb_n
}
