{smcl}
{* *! version 1.0.1  03sep2020}{...}
{vieweralsosee "[R] permute" "help permute"}{...}
{title:Approximate standard errors and confidence intervals for two-sided p-values}

{pstd}
Standard errors and confidence intervals for one-sided {it:p}-values are
calculated as follows.  The {it:p}-value is the proportion of permutations
having test statistics that are more extreme than the test statistic observed
in the original data.  Its standard error and confidence interval are based on
the binomial distribution as described in
{mansection R permuteMethodsandformulas:{it:Methods and formulas}}
in {bf:[R] permute}.
The confidence interval is an exact confidence interval.

{pstd}
For two-sided {it:p}-values, standard errors and confidence intervals are 
only approximate.  {helpb permute} calculates the two-sided {it:p}-value as 
{it:p} = 2*min({it:p}_lower, {it:p}_upper), where {it:p}_lower is the 
lower one-sided {it:p}-value and {it:p}_upper the upper one-sided
{it:p}-value.  Because this definition does not yield a simple formula for the
standard error or confidence interval, the following ad hoc procedure is used.
If {it:p}_lower is the minimum one-sided {it:p}-value, its count {it:c} is
doubled.  If {it:p}_upper is the minimum one-sided {it:p}-value, its count
{it:c} is doubled.  The distribution of this doubled count {it:c2} is assumed
to be approximately binomial.  Its standard errors and confidence intervals
are computed using

	{cmd:. cii proportions} {it:n} {it:c2}{cmd:, wald}

{pstd}
where {it:n} is the number of permutations.
The confidence intervals are asymptotic confidence intervals.
{p_end}
