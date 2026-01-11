{smcl}
{* *! version 1.0.0  08apr2021}{...}
{viewerdialog "bayesvarstable" "dialog bayesvarstable"}{...}
{vieweralsosee "[BAYES] bayesvarstable" "mansection BAYES bayesvarstable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: var" "help bayes var"}{...}
{vieweralsosee "[BAYES] bayes: var postestimation" "help bayes var postestimation"}{...}
{vieweralsosee "[TS] varstable" "help varstable"}{...}
{viewerjumpto "Syntax" "bayesvarstable##syntax"}{...}
{viewerjumpto "Menu" "bayesvarstable##menu"}{...}
{viewerjumpto "Description" "bayesvarstable##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesvarstable##linkspdf"}{...}
{viewerjumpto "Options" "bayesvarstable##options"}{...}
{viewerjumpto "Examples" "bayesvarstable##examples"}{...}
{viewerjumpto "Stored results" "bayesvarstable##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[BAYES] bayesvarstable} {hline 2}}Check the stability condition of
Bayesian VAR estimates{p_end}
{p2col:}({mansection BAYES bayesvarstable:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayesvarstable}
[{cmd:,} {it:options}]

{marker opts_table}{...}
{synoptset 30}{...}
{synopthdr}
{synoptline}
{synopt :{opt est:imates(estname)}}use previously stored results {it:estname};
default is to use active results{p_end}
{synopt :{opt cl:evel(#)}}set credible interval level; default is
{cmd:clevel(95)}{p_end}
{synopt :{opt hpd}}save HPD credible intervals instead of the default
equal-tailed credible intervals{p_end}
{synopt :{opt mcmcsav:ing}{cmd:(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save simulation results to {it:filename}{cmd:.dta}{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Multivariate time series > Bayesian models > Check stability condition of VAR estimates}


{marker description}{...}
{title:Description}

{pstd}
{opt bayesvarstable} checks the eigenvalue stability condition after 
fitting Bayesian vector autoregression (VAR) by using {cmd:bayes: var}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesvarstableQuickstart:Quick start}

        {mansection BAYES bayesvarstableRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesvarstableMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt estimates(estname)} requests that {cmd:bayesvarstable} use the 
previously obtained set of {cmd:bayes: var} estimates stored as {it:estname}.
By default, {cmd:bayesvarstable} uses the active estimation
results.  See {manhelp estimates R} for information on manipulating
estimation results.

INCLUDE help bayesmh_credintoptsdes

{phang}
{cmd:mcmcsaving(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves simulation
results in {it:filename}{cmd:.dta}.  The {cmd:replace} option specifies to
overwrite {it:filename}{cmd:.dta} if it exists.  If the {cmd:mcmcsaving()}
option is not specified, simulation results are not saved.

{marker simulation_dataset}{...}
{pmore}
The saved dataset has the following structure.  Variable {cmd:_chain} records
chain identifiers.  Variable {cmd:_index} records iteration numbers.
{cmd:bayesvarstable} saves only states (sets of values) that are different
from one iteration to another and the frequency of each state in variable
{cmd:_frequency}.  As such, {cmd:_index} may not necessarily contain
consecutive integers.  Remember to use {cmd:_frequency} as a frequency weight
if you need to obtain any summaries of this dataset.  Values for modulus of
each eigenvalue are saved in a separate variable in the dataset.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}{p_end}
{phang2}{cmd:. bayes, saving(mybvar1): var dln_inv dln_inc dln_consump}{p_end}
{phang2}{cmd:. estimates store bvar1}{p_end}
{phang2}{cmd:. bayes, saving(mybvar2): var dln_inv dln_inc dln_consump, lags(1)}

{pstd}Check stability condition for the last fitted model{p_end}
{phang2}{cmd:. bayesvarstable}

{pstd}Report 90% HPD credible intervals for eigenvalues{p_end}
{phang2}{cmd:. bayesvarstable, clevel(90) hpd}

{pstd}Check stability condition for the first model{p_end}
{phang2}{cmd:. bayesvarstable, estimates(bvar1)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bayesvarstable} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(prob_incl)}}probability of unit circle inclusion of all eigenvalues{p_end}
{synopt:{cmd:r(mcmcsize)}}MCMC sample size{p_end}
{synopt:{cmd:r(compsize)}}companion matrix size{p_end}

{p2col 5 20 24 2: Matrices}{p_end}
{synopt:{cmd:r(summary)}}matrix with posterior summary statistics for eigenvalues{p_end}
{p2colreset}{...}
