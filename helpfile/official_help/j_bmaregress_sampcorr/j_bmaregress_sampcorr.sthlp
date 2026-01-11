{smcl}
{* *! version 1.0.0  05apr2023}{...}
{vieweralsosee "[BMA] bmaregress" "mansection BMA bmaregress"}{...}

{title:What is sampling correlation?}
{title:And what does low, negative, or missing sample correlation mean?}

{pstd}
In {helpb bmaregress}, sampling correlation is used to evaluate the Markov
chain Monte Carlo (MCMC) convergence of the Bayesian model averaging (BMA)
model.  Sampling correlation is defined as the correlation between the
analytical posterior model probabilities (PMPs) and their MCMC estimates based
on sampling frequencies.  It measures the agreement between the expected and
observed PMPs.  When sampling correlation is negative or has a low positive
value (less than 10%), the nonconvergence is suspected.  You should review
your model specification carefully and potentially increase the MCMC sampling
size by specifying the {cmd:mcmcsize()} option.

{pstd}
Sampling correlation can also be missing.  This is always the case when there
is only one visited model.  It is possible that there is only one plausible
model in the BMA model space, which BMA found.  In this case, there is no
reason to suspect nonconvergence.  However, in general, unless the regression
model has no covariates, one visited model is insufficient to explore the full
model domain, and you should not trust the reported results.  This may happen
when there is an insufficient number of MCMC iterations.  These can be
increased by specifying {cmd:mcmcsize()}.

{pstd}
Sampling correlation is not a formal measure of MCMC convergence.  Its
precision may vary from one sample to another.  In fact, when the {it:g}
parameter of the Zellner's {it:g}-prior used for the regression coefficients
is random, there is no reliable way to estimate sampling correlation.  This is
because there is no analytical formula for PMPs.  In this case, sampling
correlation is computed based on the harmonic-mean approximation of the
analytical PMP distribution and is thus subject to the accuracy of the
approximation, in addition to the inherent sampling variability.  You should
interpret a sampling-correlation value as a guide for the MCMC convergence
rather than using it as a formal assessment of the convergence.

{pstd}
There is no formal way to determine MCMC convergence.  Sampling correlation is
just one way to explore MCMC convergence numerically.  You should also look at
graphical convergence diagnostics (see {helpb bmagraph pmp} and
{mansection BMA bmaregressRemarksandexamplesConvergenceofBMA:{it:Convergence of BMA}} in {manlink BMA bmaregress}) 
and other standard MCMC diagnostics tools (see, for example,
{mansection BAYES bayesmhRemarksandexamplesConvergenceofMCMC:{it:Convergence of MCMC}} in {manlink BAYES bayesmh}).
{p_end}
