{smcl}
{* *! version 1.0.0  15apr2023}{...}
{vieweralsosee "[BMA] bmagraph msize" "mansection BMA bmagraphmsize"}{...}
{vieweralsosee "[BMA] bmastats msize" "mansection BMA bmastatsmsize"}{...}
{title:Analytical and frequency model-size distributions and their summaries}

{pstd}
{helpb bmastats msize} reports prior and posterior model-size summaries.
{helpb bmagraph msize} plots prior and posterior model-size distributions.
They use labels {cmd:Analytical} and {cmd:Frequency} in the output.
{cmd:Analytical} refers to a model-size distribution and its summaries that
use model probabilities computed using analytical formulas.  {cmd:Frequency}
refers to those that use frequency estimates of model probabilities based on
the Markov chain Monte Carlo (MCMC) sample.  Not all computations are
available in all cases.  In what follows, when we say "model-size summaries",
we imply the model-size distribution as well.

{pstd}
{cmd:Analytical} prior model-size summaries are always available, with a
caveat that in cases when the model space is not explored fully, these
analytical summaries are conditional on the visited models.

{pstd}
{cmd:Analytical} posterior model-size summaries are available only when {it:g}
is fixed in Zellner's {it:g}-prior, which is used for regression coefficients.

{pstd}
{cmd:Frequency} posterior model-size summaries are available only when an MCMC
sample of models is available, such as in the case of random {it:g}.  The MCMC
sample is also available for fixed {it:g} if you use the MCMC sampling, option
{cmd:sampling}, with {helpb bmaregress}.
{p_end}
