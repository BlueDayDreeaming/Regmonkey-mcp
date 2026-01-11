{smcl}
{* *! version 1.0.1  03sep2020}{...}
{vieweralsosee "[R] permute" "help permute"}{...}
{title:Monte Carlo errors in permutation tests}

{pstd} 
Because permutation tests are performed via a Monte Carlo procedure, the
calculated {it:p}-values are approximations to the true exact {it:p}-values.
{helpb permute} reports a standard error and confidence interval for each
{it:p}-value.  The standard errors and confidence intervals are not used for
traditional inference but instead are used to determine whether more
permutations are necessary to increase the precision of the {it:p}-values.  To
make standard errors smaller and confidence intervals narrower, use the
{opt reps(#)} option to increase the number of permutations.

{pstd}
For information on the estimation of standard errors and {it:p}-values,
see {mansection R permuteMethodsandformulas:{it:Methods and formulas}}
in {bf:[R] permute}.
{p_end}
