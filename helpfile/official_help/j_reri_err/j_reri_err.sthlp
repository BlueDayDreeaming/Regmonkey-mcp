{smcl}
{* *! version 1.0.1  20jun2022}{...}
{vieweralsosee "[R] reri" "help reri"}{...}
{title:Nonpositive estimates for excess relative risk}

{pstd}
When one or more interactions have a nonpositive estimate for excess relative
risk, the relative excess risk due to interaction statistic,
attributable proportion, and synergy index may be difficult to interpret.
These statistics assume that each of the three interactions of interest (-+,
+-, and ++) has a relative risk greater than 1, which implies ERR = RR
- 1 is greater than 0. 

{pstd}
Nonpositive excess relative risk estimates may be due to incorrectly specified base levels for
the variables representing the exposures of interest.  Base levels should be 
chosen so that a positive exposure is hypothesized to be associated with a 
greater probability of a positive outcome.  See 
{mansection R reriRemarksandexamplesex_negativeerrs:example 4}
in {bf:[R] reri}.
{p_end}
