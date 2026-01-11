{smcl}
{* *! version 1.1.1  21jun2022}{...}
{viewerdialog estat "dialog estat"}{...}
{vieweralsosee "[R] estat ic" "mansection R estatic"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] estat" "help estat"}{...}
{vieweralsosee "[R] estat summarize" "help estat summarize"}{...}
{vieweralsosee "[R] estat vce" "help estat vce"}{...}
{vieweralsosee "[R] estimates stats" "help estimates stats"}{...}
{viewerjumpto "Syntax" "estat ic##syntax"}{...}
{viewerjumpto "Menu for estat" "estat ic##menu_estat"}{...}
{viewerjumpto "Description" "estat ic##description"}{...}
{viewerjumpto "Links to PDF documentation" "estat_ic##linkspdf"}{...}
{viewerjumpto "Options" "estat ic##options_estat_ic"}{...}
{viewerjumpto "Examples" "estat ic##examples"}{...}
{viewerjumpto "Stored results" "estat ic##results"}{...}
{p2colset 1 17 19 2}{...}
{p2col:{bf:[R] estat ic} {hline 2}}Display information criteria{p_end}
{p2col:}({mansection R estatic:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

        {cmd:estat ic} [{cmd:,} {it:options}]

{marker ic_options}{...}
{synoptset 16}{...}
{synopthdr}
{synoptline}
{synopt :{opt aiccor:rected}}report AICc instead of AIC{p_end}
{synopt :{opt aiccon:sistent}}report CAIC instead of AIC{p_end}
{synopt :{opt all}}report all four information criteria: AIC, BIC, AICc, and CAIC{p_end}
{synopt :{opt n(#)}}specify {it:N} to be used in calculating BIC, AICc, and CAIC; see {manhelp ic_note R:IC note}{p_end}
{synopt :{opt df(#)}}specify degrees of freedom {it:k} to be used in calculating AIC, BIC, AICc, and CAIC{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}{...}
{opt collect} is allowed; see {help prefix}.{p_end}


INCLUDE help menu_estat


{marker description}{...}
{title:Description}

{pstd}
{opt estat ic} computes Akaike's (AIC), consistent Akaike's (CAIC), corrected
Akaike's (AICc), and Schwarz's Bayesian (BIC) information criteria.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R estaticQuickstart:Quick start}

        {mansection R estaticRemarksandexamples:Remarks and examples}

        {mansection R estaticMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options_estat_ic}{...}
{title:Options}

{phang}
{opt aiccorrected} specifies that AICc be computed instead of AIC.  This
information criterion is a second-order approximation and is recommended for
small sample sizes.

{pmore}
Only one of {opt aiccorrected}, {opt aicconsistent}, or {opt all} is allowed.

{phang}
{opt aicconsistent} specifies that CAIC be computed instead of AIC.  This
information criterion is a consistent version of AIC; that is, the probability
of selecting the "true model" approaches 1 as sample size increases.

{pmore}
Only one of {opt aicconsistent}, {opt aiccorrected}, or {opt all} is allowed.

{phang}
{opt all} produces a table showing all four information criteria: AIC, BIC,
AICc, and CAIC.

{pmore}
Only one of {opt all}, {opt aiccorrected}, or {opt aicconsistent} is allowed.

{phang}
{opt n(#)} specifies {it:N} to be used in calculating BIC, AICc, and CAIC;
see {manhelp ic_note R:IC note}.

{phang}
{opt df(#)} specifies degrees of freedom {it:k} to be used in calculating
AIC, BIC, AICc, and CAIC.  By default, {it:k} is the number of estimated
parameters.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. regress price headroom trunk length mpg}{p_end}

{pstd}Obtain AIC and BIC{p_end}
{phang2}{cmd:. estat ic}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse sysdsn1}{p_end}
{phang2}{cmd:. mlogit insure age male nonwhite if age < 30}{p_end}

{pstd}Obtain all four information criteria -- AIC, BIC, AICc, and CAIC --
for a small sample size{p_end}
{phang2}{cmd:. estat ic, all}{p_end}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat ic} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(S)}}row vector with columns ({cmd:N}, {cmd:ll(null)}, {cmd:ll(model)}, {cmd:df}, and information criteria){p_end}
{p2colreset}{...}
