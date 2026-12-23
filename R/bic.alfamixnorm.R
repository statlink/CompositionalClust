################################
#### BIC for normal mixture models for compositional data
#### Tsagris Michail 5/2015
#### mtsagris@yahoo.gr
#### References: Ryan P. Browne, Aisha ElSherbiny and
#### Paul D. McNicholas (2015)
#### R package mixture: Mixture Models for Clustering and Classification
################################
bic.alfamixnorm <- function(x, G, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1, nstart = 10,
                            maxiter = 1000, tol = 1e-4, graph = TRUE) {
  ## x is the compositional data
  ## A is the maximum number of components to be considered
  ## type is either 'alr' or 'ilr'
  n <- dim(x)[1]   ;   p <- dim(x)[2]  ## dimensionality of the data
  if ( min(x) == 0 )  a <- a[a > 0]
  la <- length(a)
  abic <- aicl <- la
  model <- numeric(la)
  veo <- FALSE
  if ( n <= p - 1 )  veo <- TRUE

  for ( i in 1:la ) {
    z <- Compositional::alfa(x, a[i])
    y <- z$aff
    sa <- z$sa
    mod <- mixture::gpcm(y, G = G, mnames = NULL, start = 0, mmax = 100, veo = veo)
    abic[i] <- mod$best_model$BIC + 2 * sa - ( abs(a[i]) > 1e-12 ) * log(n) ## BIC for all models
    model[i] <- mod$best_model$model_type
    w <- mod$best_model$model_obj[[1]]$zigs
    w[w == 0] <- NA
    aicl[i] <- abic[i] + 2 * sum(w * log(w), na.rm = TRUE)
  }
  info <- data.frame(model = model, abic = abic, aicl = aicl)
  rownames(info) <- paste("alfa=", a, sep = "")

  ## Next, we plot the BIC for all models
  if ( graph ) {
    plot( a, info[, 3], pch = 16, xlab = expression( paste(alpha, " values") ),
          ylab = "ICL values", cex.lab = 1.2, cex.axis = 1.2, xaxt = "n" )
    axis(1, at = a, labels = a)
    abline(v = a, col = "lightgrey", lty = 2)
    abline(h = seq( min(info[, 3]), max(info[, 3]), length = 10 ), col = "lightgrey", lty = 2)
    points(a, info[, 3], pch = 16)
    lines(a, info[, 3], lwd = 2)
  }

  info
}
