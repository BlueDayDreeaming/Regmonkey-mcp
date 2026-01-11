{smcl}
{* *! version 1.0.0  15apr2023}{...}
{vieweralsosee "[BMA] bmaregress" "mansection BMA bmaregress"}{...}
{title:Default priors in bmaregress}

{pstd}
For convenience, the {helpb bmaregress} command provides default priors for 
models and parameter {it:g} of a Zellner's {it:g} prior for regression
coefficients.  It uses the default beta-binomial prior with shape parameters of
one on the model space, which assumes the uniform prior for the model size,
and the default benchmark (fixed) prior for the {it:g} parameter.  You can
change them by specifying the {cmd:mprior()} and {cmd:gprior()} options,
respectively.

{pstd}
Default priors are provided for convenience.  They are chosen based on the
recommendations in the literature, which found them to be fairly uninformative
in a variety of cases.  But they may not apply to all cases.  You should
carefully evaluate the choice of priors and specify the priors that are
appropriate for your model and research questions.  You cannot simply rely on
the provided defaults.  You should also consider various priors to check the
sensitivity of the results to the prior assumptions.  See
{mansection BMA bmaregressRemarksandexamplesbmaregpriors:{it:Priors}} in
{mansection BMA bmaregressRemarksandexamplesIntroductiontoBMAforlinearregression:{it:Introduction to BMA for linear regression}} in {bf:[BMA] bmaregress}.
{p_end}
