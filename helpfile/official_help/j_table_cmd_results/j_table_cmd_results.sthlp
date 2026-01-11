{smcl}
{* *! version 1.0.2  16nov2021}{...}
{vieweralsosee "[R] table" "mansection R table"}{...}

{title:Specifying the results from a Stata command to be included in a table}

{pstd}
You may specify a list of results stored by the command that are to 
be included in your table.  The list of results may include
{it:result identifiers} and {it:named expressions}.

{pstd}
{it:result identifiers} are results stored in {cmd:r()} and {cmd:e()} by the
{it:command}.  For instance, {it:result identifiers} could be {cmd:r(mean)},
{cmd:r(C)}, or {cmd:e(chi2)}.
After estimation commands, {it:result identifiers} also include the following:

{p2col 11 28 30 2:Identifier}Result{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt _r_b}}coefficients or transformed coefficients reported
by {it:command}{p_end}
{p2col 11 28 30 2:{opt _r_se}}standard errors of {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z}}test statistics for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z_abs}}absolute values of {opt _r_z}{p_end}
{p2col 11 28 30 2:{opt _r_df}}degrees of freedom for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_p}}{it:p}-values for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ci}}confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_lb}}lower bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ub}}upper bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_cri}}credible intervals (CRIs) of Bayesian estimates{p_end}
{p2col 11 28 30 2:{opt _r_crlb}}lower bounds of CRIs of Bayesian estimates{p_end}
{p2col 11 28 30 2:{opt _r_crub}}upper bounds of CRIs of Bayesian estimates{p_end}
{p2line 10 2}

{pstd}
{it:named expressions} are specified as {it:name} {cmd:=} {it:exp}, where
{it:name} may be any valid Stata name and {it:exp} is an expression, typically
an expression that involves one or more {it:result identifiers}.  Examples of
named expressions are {cmd:mean = r(mean)} and {cmd:sd = sqrt(r(variance))}.

{pstd}
For r-class commands, the default is to include all numeric scalars posted
to {cmd:r()} in the table results. For e-class commands, the default is to
include {cmd:_r_b} in the table results.
{p_end}
