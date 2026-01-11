{smcl}
{* *! version 1.0.0  17apr2023}{...}
{vieweralsosee "[ADAPT] gs" "mansection ADAPT gs"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt glossary"}{...}
{viewerjumpto "Syntax" "gs##syntax"}{...}
{viewerjumpto "Menu" "gs##menu"}{...}
{viewerjumpto "Description" "gs##description"}{...}
{viewerjumpto "Links to PDF documentation" "gs##linkspdf"}{...}
{viewerjumpto "Stored results" "gs##results"}{...}
{viewerjumpto "References" "gs##references"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[ADAPT] gs} {hline 2}}Introduction to commands for group
sequential design{p_end}
{p2col:}({mansection ADAPT gs:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Compute stopping boundaries

{p 8 16 2}
{helpb gsbounds}{cmd:,} {it:{help gsbounds##sntx_options:gsboundopts}}

{phang}
where {it:gsboundopts} are options described in {manhelp gsbounds ADAPT}.


{pstd}
Compute sample size and boundaries

{p 8 16 2}
{cmd:gsdesign} {help gs##method:{it:method}} ...
[{cmd:,} {help gsdesign##sntx_designopts:{it:designopts}} 
{help gsdesign##sntx_boundopts:{it:boundopts}}]

{phang}
where {help gsdesign##sntx_designopts:{it:designopts}} are options 
controlling the sample-size calculation and
{help gsdesign##sntx_boundopts:{it:boundopts}} are options 
controlling the calculation of the stopping boundaries.


{synoptset 22 tabbed}{...}
{marker method}{...}
{synopthdr:method}
{synoptline}
{syntab:One sample}
{synopt:{helpb gsdesign onemean:onemean}}One-sample mean test{p_end}
{synopt:{helpb gsdesign oneproportion:{ul:oneprop}ortion}}One-sample proportion test{p_end}

{syntab:Two independent samples}
{synopt:{helpb gsdesign twomeans:twomeans}}Two-sample means test{p_end}
{synopt:{helpb gsdesign twoproportions:{ul:twoprop}ortions}}Two-sample proportions test{p_end}

{syntab:Survival analysis}
{synopt:{helpb gsdesign logrank:{ul:log}rank}}Log-rank test{p_end}

{syntab:User-defined methods}
{synopt:{help gsdesign_usermethod:{it:usermethod}}}Add your own method to
{cmd:gsdesign}{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Power, precision, and sample size}


{marker description}{...}
{title:Description}

{pstd}
The gs suite of commands is useful for planning group sequential trials.
These commands compute stopping boundaries and sample sizes for each look of a
{help adapt_glossary##def_groupseq:group sequential design}.  The gs
commands can be used to calculate critical values for efficacy boundaries,
futility boundaries, or both.  Boundary-calculation procedures include those of
{help gs##Pocock77:Pocock (1977)},
{help gs##OBrienFleming79:O'Brien and Fleming (1979)},
{help gs##WangTsiatis87:Wang and Tsiatis (1987)},
{help gs##KimDeMets87:Kim and DeMets (1987)}, and
{help gs##HwangShihdeCani90:Hwang, Shih, and de Cani (1990)}.

{pstd}
The {cmd:gsbounds} command calculates stopping boundaries that can be applied
to any group sequential clinical trial.  The {cmd:gsdesign} {it:method} set of
commands calculates both stopping boundaries and sample sizes for interim
analyses with five different hypothesis tests: one- and two-sample means
tests, one- and two-sample proportions tests, and the log-rank test.  Interim
analyses using other hypothesis tests are supported through the ability to
incorporate user-defined sample-size calculations.  Study designs can be
displayed in a table and a graph.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsRemarksandexamples:Remarks and examples}


{marker results}{...}
{title:Stored results}

{pstd}
See {help gsbounds##results:{it:Stored results}} in {helpb gsbounds}.

{pstd}
See {help gsdesign##results:{it:Stored results}} in {helpb gsdesign}.

{pstd}
Also see {it:Stored results} in the {cmd:gsdesign} {it:method}-specific
entries.{p_end}


{marker references}{...}
{title:References}

{marker HwangShihdeCani90}{...}
{phang}
Hwang, I. K., W. J. Shih, and J. S. de Cani. 1990. Group sequential designs
using a family of type I error probability
spending functions. {it:Statistics in Medicine} 9: 1439–1445.
{browse "https://doi.org/10.1002/sim.4780091207"}.

{marker KimDeMets87}{...}
{phang}
Kim, K., and D. L. DeMets. 1987. Design and analysis of group sequential tests
based on the type I error spending
rate function. {it:Biometrika} 74: 149–154.
{browse "https://doi.org/10.1093/biomet/74.1.149"}.

{marker OBrienFleming79}{...}
{phang}
O'Brien, P. C., and T. R. Fleming. 1979. A multiple testing procedure for
clinical trials. {it:Biometrics} 35: 549–556.
{browse "https://doi.org/10.2307/2530245"}.

{marker Pocock77}{...}
{phang}
Pocock, S. J. 1977. Group sequential methods in the design and analysis of
clinical trials. {it:Biometrika} 64: 191–199.
{browse "https://doi.org/10.1093/biomet/64.2.191"}.

{marker WangTsiatis87}{...}
{phang}
Wang, S. K., and A. A. Tsiatis. 1987. Approximately optimal one-parameter
boundaries for group sequential trials.
{it:Biometrics} 43: 193–199.
{browse "https://doi.org/10.2307/2531959"}.{p_end}
