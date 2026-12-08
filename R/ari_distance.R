#' Adjusted Rand Index distance between two individuals
#'
#' Computes a distance between two individuals (subjects) of a free-sorting
#' experiment, defined as \eqn{\sqrt{1 - ARI}}, where \code{ARI} is the
#' Adjusted Rand Index between the two individuals' sorting partitions. This
#' distance is 0 when the two individuals sorted the products identically,
#' and increases as their partitions disagree.
#'
#' @param data A matrix or data.frame with products in rows and individuals
#'   in columns (group labels), as used in \code{\link{total_dissim}}.
#' @param ind1 The first individual: a column index or column name of
#'   \code{data}.
#' @param ind2 The second individual: a column index or column name of
#'   \code{data}.
#'
#' @return A single numeric value: the ARI distance between the two
#'   individuals' partitions.
#'
#' @examples
#' df <- data.frame(
#'   ind1 = c("A", "A", "B", "B"),
#'   ind2 = c(1, 2, 2, 1),
#'   ind3 = c("X", "X", "X", "Y")
#' )
#' rownames(df) <- paste0("Product", 1:4)
#'
#' ari_distance(df, "ind1", "ind3")
#'
#' @export
ari_distance <- function(data, ind1, ind2) {
  sqrt(1 - adjusted_rand_index(data[, ind1], data[, ind2]))
}
