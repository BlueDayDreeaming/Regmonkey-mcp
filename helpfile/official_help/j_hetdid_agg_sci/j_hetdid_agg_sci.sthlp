{smcl}
{* *! version 1.0.1  04jan2023}{...}
{vieweralsosee "[CAUSAL] didregress" "mansection CAUSAL didregress"}{...}
{title:Simultaneous confidence intervals}

{p 4 4 2}
Let ATET(g,t) denote the average treatment effects on the treated for cohort g
at time t.  Let b1 denote an aggregation of ATET(g,t) across cohorts and
time.  Suppose there are k requested aggregations, ranging from b1, b2, to bk.
Then the simultaneous confidence intervals are guaranteed to cover all the
requested aggregations with a probability of at least 1 - α.

{p 4 4 2}
The simultaneous confidence intervals are computed using the multiplier
bootstrap algorithm in Callaway and Sant'Anna (2021).  Its construction uses
the estimated standard errors from the bootstrapped samples.


{title:References}

{phang}
Callaway, B. and P. H. C. Sant'Anna. 2021. 
Difference-in-differences with multiple time periods.
{it:Journal of Econometrics} 225: 200-230.
{p_end}
