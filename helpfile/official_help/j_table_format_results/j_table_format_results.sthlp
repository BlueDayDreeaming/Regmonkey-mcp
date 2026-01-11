{smcl}
{* *! version 1.0.2  16nov2021}{...}
{vieweralsosee "[R] table" "mansection R table"}{...}

{title:Specifying results to be formatted in a table}

{pstd}
When results are not selected, the specified format will
be applied to all values reported in the table.  
You may, however, specify a list of results to which the 
format is applied.

{pstd}
You may select one or more of the statistics from the list.
If you are running another command and reporting it's results, 
you may type the name of the results that you wish to format
in the {cmd:Results:} box.

{pstd}
Results that may be specified are anything stored in {cmd:r()} and 
{cmd:e()} by the command.  For instance, if a command stores 
{cmd:r(mean)}, you may type {cmd: mean}, or if a command stores 
{cmd:e(chi2)}, you may type {cmd:chi2}.
After estimation commands, the following results are also available:

{p2col 11 28 30 2:Result}Meaning{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt _r_b}}coefficients or transformed coefficients reported
by {it:command}{p_end}
{p2col 11 28 30 2:{opt _r_se}}standard errors of {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z}}test statistics for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_df}}degrees of freedom for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_p}}{it:p}-values for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z_abs}}absolute values of {opt _r_z}{p_end}
{p2col 11 28 30 2:{opt _r_ci}}confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_lb}}lower bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ub}}upper bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_cri}}credible intervals (CRIs) of Bayesian estimates{p_end}
{p2col 11 28 30 2:{opt _r_crlb}}lower bounds of CRIs of Bayesian estimates{p_end}
{p2col 11 28 30 2:{opt _r_crub}}upper bounds of CRIs of Bayesian estimates{p_end}
{p2line 10 2}

