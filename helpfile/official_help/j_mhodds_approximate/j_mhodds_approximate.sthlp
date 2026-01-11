{smcl}
{* *! version 1.0.1  03sep2020}{...}
{title:Approximate odds ratio reported by mhodds}

{pstd}
When the exposure variable has multiple levels, {helpb mhodds} calculates an
approximate estimate of the odds ratio for a one-unit increase in exposure as
the ratio of the score statistic to its variance.  This is a one-step
Newton–Raphson approximation to the maximum likelihood estimate.
Within-stratum estimates are combined with Mantel–Haenszel weights.
{p_end}
