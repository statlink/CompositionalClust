\name{bic.alfamixnorm}
\alias{bic.alfamixnorm}
\title{
Mixture model selection with the \eqn{\alpha}-transformation using BIC/ICL
}

\description{
Mixture model selection with the \eqn{\alpha}-transformation using BIC/ICL.
}

\usage{
bic.alfamixnorm(x, G, a = seq(-1, 1, by = 0.1), start = 0, ncores = 1, graph = TRUE)
}

\arguments{
\item{x}{
A matrix with compositional data.
}
\item{G}{
A numeric vector with the number of components, clusters, to be considered, e.g. 1:3.
}
\item{a}{
A vector with a grid of values of the power transformation, it has to be between
-1 and 1. If zero values are present it has to be greater than 0. If \eqn{\alpha=0}
the isometric log-ratio transformation is applied.
}
\item{start}{
If 0 then the random soft function is used for initialization. If 1 then the random
hard function is used for initialization. If 2 then the kmeans function is used for
initialization. If >2 then multiple random soft starts are used for initialization.
If is.matrix then matrix is used as an initialization matrix as along as it
has non-negative elements. Note: only models with the same number of columns
of this matrix will be fit.
}
\item{ncores}{
Number of cores to use.
}
\item{graph}{
A boolean variable, TRUE or FALSE specifying whether a graph should be drawn or not.
}
}

\details{
The \eqn{\alpha}-transformation is applied to the compositional data first, and
then mixtures of multivariate Gaussian distributions are fitted. BIC or ICL is
used to decide on the optimal model and number of components.
}

\value{
A list including:
\item{abic}{
The BIC values for each number of components and type of model, for each value of \eqn{\alpha}.
}
\item{aicl}{
The ICL values for each number of components and type of model, for each value of \eqn{\alpha}.
}
\item{best}{
A data frame with two rows, the optimal value of \eqn{\alpha}, number of components
and model type, based n the BIC (first row), and based on the ICL (second row).
}
If graph is set equal to TRUE a plot with the ICL of the best model at
each value of \eqn{\alpha}.
}

\references{
Tsagris M. and Kontemeniotis N. (2025). Simplicial clustering using the \eqn{\alpha}--transformation.
Lobachevskii Journal of Mathematics, 46(12): 6471--6482.
https://arxiv.org/pdf/2509.05945.

Ryan P. Browne, Aisha ElSherbiny and Paul D. McNicholas (2018). mixture: Mixture Models
for Clustering and Classification. R package version 1.5.

Ryan P. Browne and Paul D. McNicholas (2014). Estimating Common Principal Components in
High Dimensions. Advances in Data Analysis and Classification, 8(2), 217-226.

Tsagris M.T., Preston S. and Wood A.T.A. (2011). A data-based power transformation for
compositional data. In Proceedings of the 4th Compositional Data Analysis Workshop, Girona, Spain.
https://arxiv.org/pdf/1106.1451.pdf
}

\author{
Michail Tsagris.

R implementation and documentation: Michail Tsagris \email{mtsagris@uoc.gr}.
}

%\note{
%%  ~~further notes~~
%}

\seealso{
\code{\link{alfa.mix.norm}
}
}

\examples{
\donttest{
x <- as.matrix( iris[, 1:3] )
x <- x / rowSums(x)
bic.alfamixnorm(x, 1:3, a = c(0.5, 1), graph = TRUE)
}
}

