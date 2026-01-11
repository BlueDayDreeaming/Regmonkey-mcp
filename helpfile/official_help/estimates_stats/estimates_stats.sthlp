{smcl}
{* *! version 2.2.1  21jun2022}{...}
{viewerdialog "estimates stats" "dialog estimates_stats"}{...}
{vieweralsosee "[R] estimates stats" "mansection R estimatesstats"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] estimates" "help estimates"}{...}
{viewerjumpto "Syntax" "estimates_stats##syntax"}{...}
{viewerjumpto "Menu" "estimates_stats##menu"}{...}
{viewerjumpto "Description" "estimates_stats##description"}{...}
{viewerjumpto "Links to PDF documentation" "estimates_stats##linkspdf"}{...}
{viewerjumpto "Options" "estimates_stats##options"}{...}
{viewerjumpto "Examples" "estimates_stats##examples"}{...}
{viewerjumpto "Stored results" "estimates_stats##results"}{...}
{p2colset 1 24 26 2}{...}
{p2col:{bf:[R] estimates stats} {hline 2}}Model-selection statistics{p_end}
{p2col:}({mansection R estimatesstats:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 12 2}
{opt est:imates} {opt stat:s} 
[{it:namelist}]
[{cmd:,} {it:options}]

{phang}
where {it:namelist} is a name, a list of names, {cmd:_all}, or 
{cmd:*}.{break}
A name may be {cmd:.}, meaning the current (active) estimates.{break}
{cmd:_all} and {cmd:*} mean the same thing.

{marker ic_options}{...}
{synoptset 16}{...}
{synopthdr}
{synoptline}
{synopt :{opt aiccor:rected}}report AICc instead of AIC{p_end}
{synopt :{opt aiccon:sistent}}report CAIC instead of AIC{p_end}
{synopt :{opt all}}report all four information criteria: AIC, BIC, AICc, and CAIC{p_end}
{synopt :{opt n(#)}}specify {it:N} to be used in calculating BIC, AICc, and CAIC; see {manhelp ic_note R:IC note}{p_end}
{synopt :{opt df(#)}}specify degrees of freedom {it:k} to be used in calculating AIC, BIC, AICc, and CAIC{p_end}
{synopt :{opt icdetail}}produce a table showing the type of {it:N} used in BIC, AICc, and CAIC calculation{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Postestimation}


{marker description}{...}
{title:Description}

{pstd}
{cmd:estimates} {cmd:stats} reports model-selection statistics, including the
Akaike (AIC), consistent Akaike's (CAIC), corrected Akaike's (AICc),
and Schwarz's Bayesian (BIC) information criteria.  These measures are
appropriate for maximum likelihood models.

{pstd}
If {cmd:estimates} {cmd:stats} is used for a non-likelihood-based model,
such as {cmd:qreg}, missing values are reported.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R estimatesstatsQuickstart:Quick start}

        {mansection R estimatesstatsRemarksandexamples:Remarks and examples}

        {mansection R estimatesstatsMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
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

{phang}
{opt icdetail} produces a table showing the type of {it:N} used in the BIC,
AICc, and CAIC calculations.  Most estimation commands use the number of
observations in the estimation sample for the information criteria.  For some
models, however, other types of {it:N}, such as the number of cases in choice
models, should be used.  When the default table of {cmd:estimates} {cmd:stats}
contains more than one type of {it:N}, specifying {cmd:icdetail} allows you to
see the different types of {it:N} used for the BIC, AICc, and CAIC.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. logistic foreign mpg weight displ}

{pstd}Create a table for the most recent estimation results{p_end}
{phang2}{cmd:. estimates stats}

{pstd}Compare two models{p_end}
{phang2}{cmd:. logistic foreign mpg weight displ}{p_end}
{phang2}{cmd:. estimates store full}{p_end}
{phang2}{cmd:. logistic foreign mpg weight}{p_end}
{phang2}{cmd:. estimates store sub}{p_end}
{phang2}{cmd:. estimates stats full sub}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estimates} {cmd:stats} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(S)}}matrix with columns ({cmd:N}, {cmd:ll(null)}, {cmd:ll(model)}, {cmd:df}, and information criteria) and rows corresponding to models in the table{p_end}
{p2colreset}
