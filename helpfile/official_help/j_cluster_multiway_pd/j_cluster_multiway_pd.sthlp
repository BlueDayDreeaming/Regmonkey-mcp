{smcl}
{* *! version 1.0.1  11may2023}{...}
{title:Multiway-cluster variance-covariance matrix is not positive semidefinite}

{pstd}You requested a multiway-cluster variance-covariance matrix of the
estimators (VCE) by specifying option {cmd:vce(cluster} {it:clustvar}{cmd:)}.
This matrix is not positive semidefinite.  Negative
{helpb mf_eigensystem:eigenvalues} have been replaced with 0s to make the
VCE positive semidefinite.  Inference may be unreliable; see Cameron, Gelbach,
and Miller (2011) for details.


{title:Reference}

{phang}
Cameron, A. C., J. B. Gelbach, and D. L. Miller.  2011.  Robust inference with
multiway clustering.
{it:Journal of Business and Economic Statistics} 29: 238-249.
{browse "https://doi.org/10.1198/jbes.2010.07136"}.
{p_end}
