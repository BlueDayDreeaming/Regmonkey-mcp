{smcl}
{* *! version 1.0.0  05apr2023}{...}
{vieweralsosee "[ADAPT] gsbounds" "mansection ADAPT gsboundsMethodsandformulasmf_siglevel"}{...}
{title:Assumption of normality in a group sequential design}

{pstd}
A group sequential design assumes that a hypothesis test is conducted at 
each look, and the test statistics follow a multivariate normal distribution 
with a specific covariance structure; see 
{mansection ADAPT gsboundsMethodsandformulas:{it:Methods and formulas}} in 
{bf:[ADAPT] gsbounds}.  This assumption is automatically satisfied for 
hypothesis tests that rely on the normality assumption, such as a {it:z} test 
comparing one or two means with a known variance.  Other hypothesis tests, such 
as the log-rank test of survivor functions and the large-sample test of the 
equality of proportions, are asymptotically normal.

{pstd}
The boundary critical values for a group sequential design are reported on the 
{it:z} scale and are intended for direct comparison with test statistics that
follow a standard normal distribution under the null hypothesis.  Careful
consideration is needed when this assumption might be violated, such as in the
case of a {it:t} test comparing one or two means when the variance is unknown
and the sample size is not large.  In this case, you may not compare the
boundary critical values directly with the {it:t} statistic from a {it:t}
test.  An alternative is to compare the {it:p}-value from the test with the
{it:p}-value corresponding to the boundary critical value.  This procedure is
known as the significance level approach and is quite accurate as long as the
assumption about the covariance structure of the test statistics is satisfied.

{pstd}
Both {cmd:gsbounds} and {cmd:gsdesign} report {it:p}-value equivalents in the 
table of boundary critical values; however, they can be suppressed with the 
{cmd:nopvalues} option.  See 
{mansection ADAPT gsdesignonemeanRemarksandexamplesex2:examples 2} and 
{mansection ADAPT gsdesignonemeanRemarksandexamplesex3:3} in 
{it:Remarks and examples} of {bf:[ADAPT] gsdesign onemean}; 
{mansection ADAPT gsdesigntwomeansRemarksandexamplesex2:example 2} in 
{it:Remarks and examples} of {bf:[ADAPT] gsdesign twomeans}; and 
{mansection ADAPT gsdesigntwoproportionsRemarksandexamplesex2:examples 2} and 
{mansection ADAPT gsdesigntwoproportionsRemarksandexamplesex3:3} in 
{it:Remarks and examples} of {bf:[ADAPT] gsdesign twoproportions} for a 
demonstration of the significance level approach.  For formulas, see 
{mansection ADAPT gsboundsMethodsandformulasmf_siglevel:{it:significance level approach}} 
in {it:Methods and formulas} of {bf:[ADAPT] gsbounds}.

{pstd}
Many popular statistical tests satisfy the assumption about the covariance 
structure, which is also known as the assumption of independent increments.
{help j_gsd_pvalues##JT1999:Jennison and Turnbull (1999, 233)} provide several 
examples of scenarios where this assumption does not hold, even asymptotically, 
such as the group sequential analysis of longitudinal data comparing the mean 
response of two groups, where the within-subject response has an autoregressive 
element.  You should understand that the significance level approach 
does not justify the use of group sequential testing when the assumption of 
independent increments is violated; it applies only when this assumption is 
satisfied but the test statistics are not normally distributed.


{title:Reference}

{marker JT1999}{...}
{phang}
Jennison, C., and B. W. Turnbull.  1999.
{it:Group Sequential Methods with Applications to Clinical Trials}.
Boca Raton, FL: Chapman & Hall/CRC.
{p_end}
