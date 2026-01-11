{smcl}
{* *! version 1.0.1  17feb2023}{...}
{title:Lasso with clustered data}

{pstd}
Specifying a cluster variable will affect how the log-likelihood function is
computed and how the sample is split in cross-validation.  The log-likelihood
function is computed as the sum of the log likelihood at the cluster levels.
If option {bf:selection(cv)} is specified, the cross-validation sample is
split by the clusters defined by clustvar.  That is, the subsample in each
fold is drawn on the cluster level.  Therefore, all observations in a cluster
are kept together in the same subsample.
{p_end}
