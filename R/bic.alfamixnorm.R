################################
#### BIC and ICL for normal mixture models for compositional data
#### Tsagris Michail 5/2015
#### mtsagris@yahoo.gr
#### References: Ryan P. Browne, Aisha ElSherbiny and
#### Paul D. McNicholas (2015)
#### R package mixture: Mixture Models for Clustering and Classification
################################
bic.alfamixnorm <- function(x, G, a = seq(-1, 1, by = 0.1), start = 0, ncores = 1, graph = TRUE) {
  ## x is the compositional data
  ## G is the vector with the numbers of components to be considered
  ## a is the vector with the values of the power parameter
  ## ncores is the number of cores to use, if more than 1 the values of a are run in parallel
  if ( min(x) == 0 )  a <- a[a > 0]
  la <- length(a)
  ncores <- min(ncores, la)

  find.max <- function(x) {
    i <- which.max(x)                       # ignores NAs
    if (length(i) == 0) return(data.frame(max = NA, row = NA, col = NA))
    ind <- arrayInd(i, dim(x))
    data.frame(max = x[i], row = ind[1], col = ind[2])
  }

  if ( ncores > 1 ) {
    cl <- parallel::makeCluster(ncores)
    on.exit( parallel::stopCluster(cl), add = TRUE )
    mod <- parallel::parLapply(cl, a, .bic.alfamix, dat = x, G = G, start = start)
  } else  mod <- lapply(a, .bic.alfamix, dat = x, G = G, start = start)

  abic <- lapply(mod, function(m) m$bic)
  aicl <- lapply(mod, function(m) m$icl)
  names(abic) <- names(aicl) <- paste("alfa=", a, sep = "")
  best <- sapply(aicl, max, na.rm = TRUE)

  ## Next, we plot the ICL for all models
  if ( graph ) {
    plot( a, best, pch = 16, xlab = expression( paste(alpha, " values") ),
          ylab = "ICL values", cex.lab = 1.2, cex.axis = 1.2, xaxt = "n" )
    axis(1, at = a, labels = a)
    abline(v = a, col = "lightgrey", lty = 2)
    abline(h = seq( min(best), max(best), length = 10 ), col = "lightgrey", lty = 2)
    points(a, best, pch = 16)
    lines(a, best, lwd = 2)
  }

  res <- do.call(rbind, lapply(abic, find.max))
  poio <- which.max(res[, 1])
  opt.a1 <- a[poio]
  opt.g1 <- as.numeric( rownames(abic[[ poio ]])[ res[poio, 2] ] )
  opt.model1 <- colnames(abic[[ poio ]])[ res[poio, 3] ]
  res <- do.call(rbind, lapply(aicl, find.max))
  poio <- which.max(res[, 1])
  opt.a2 <- a[poio]
  opt.g2 <- as.numeric( rownames(aicl[[ poio ]])[ res[poio, 2] ] )
  opt.model2 <- colnames(aicl[[ poio ]])[ res[poio, 3] ]

  best <- data.frame(alpha = c(opt.a1, opt.a2), g = c(opt.g1, opt.g2), model = c(opt.model1, opt.model2) )
  rownames(best) <- c("BIC", "ICL")
  list(abic = abic, aicl = aicl, best = best)
}


## BIC and ICL of all models for a single value of alpha (internal function)
.bic.alfamix <- function(a, dat, G, start) {

  ent.fun <- function(x) {
    if ( !is.list(x) ) return(NA)      # failed model
    w <- x$zigs
    w[w == 0] <- NA
    sum(w * log(w), na.rm = TRUE)
  }

  z <- Compositional::alfa(dat, a)
  mod <- mixture::gpcm(z$aff, G = G, mnames = NULL, start = start, mmax = 1000, veo = FALSE)
  bic <- matrix( mod$BIC[, , 3], nrow = dim(mod$BIC)[1], dimnames = dimnames(mod$BIC)[1:2] )
  bic <- bic + 2 * z$sa - ( abs(a) > 1e-12 ) * log( dim(dat)[1] )  ## BIC for all models

  ent <- sapply(mod$model_objs, ent.fun)
  pat <- "^Model: (\\S+) G:\\s+(\\d+)$"
  models <- sub(pat, "\\1", mod$lexicon)
  g <- sub(pat, "\\2", mod$lexicon)
  entropy <- bic
  entropy[cbind(g, models)] <- ent
  list( bic = bic, icl = bic + 2 * entropy )
}
