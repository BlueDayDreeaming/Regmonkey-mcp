{smcl}
{* *! version 1.0.3  21feb2023}{...}
{vieweralsosee "[ST] stintcox" "mansection ST stintcox"}{...}
{title:Standard error estimation with interval-censored data}

{pstd}
With interval-censored data, the nonparametric maximum-likelihood estimation 
approach estimates regression
coefficients jointly with the contributions to the baseline cumulative hazard
function, which is infinite-dimensional. Thus, the classical estimator based
on the entire information matrix does not provide a valid estimator of the
variance{ch_endash}covariance matrix (VCE). Instead, the VCE for regression
coefficients is estimated based on the profile log likelihood, which is
obtained by maximizing the likelihood over the baseline hazard contributions
by holding the regression coefficients fixed.

{pstd}
Different methods are available to estimate the VCE for regression
coefficients. For small datasets or datasets with low proportions of
interval-censored observations, they may produce, sometimes noticeably,
different results. It is important to investigate such cases more carefully
and perhaps adjust the default tolerance to obtain more precise results.

{pstd}
See {mansection ST stintcoxRemarksandexamplesvce_ex:{it:Standard error estimation with interval-censored data}} and {mansection ST stintcoxRemarksandexamplesex6:{bind:example 6}} in {manhelp stintcox ST}.
