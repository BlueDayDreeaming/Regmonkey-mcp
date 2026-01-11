{smcl}
{* *! version 1.0.1  14apr2021}{...}
{viewerdialog "bayesirf create" "dialog bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf create" "mansection BAYES bayesirfcreate"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesirf" "help bayesirf"}{...}
{vieweralsosee "[TS] irf" "help irf"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: dsge" "help bayes dsge"}{...}
{vieweralsosee "[BAYES] bayes: dsgenl" "help bayes dsgenl"}{...}
{vieweralsosee "[BAYES] bayes: var" "help bayes var"}{...}
{viewerjumpto "Syntax" "bayesirf_create##syntax"}{...}
{viewerjumpto "Menu" "bayesirf_create##menu"}{...}
{viewerjumpto "Description" "bayesirf_create##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf_create##linkspdf"}{...}
{viewerjumpto "Options" "bayesirf_create##options"}{...}
{viewerjumpto "Examples" "bayesirf_create##examples"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayesirf create} {hline 2}}Obtain Bayesian IRFs,
dynamic-multiplier functions, and FEVDs{p_end}
{p2col:}({mansection BAYES bayesirfcreate:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayesirf} {opt cr:eate}
{it:irfname}
[{cmd:,} {it:options}]

{pstd}
{it:irfname} is any valid name that does not exceed 15 characters.

{marker options}{...}
{synoptset 32 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{cmd:set(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}make
{it:filename} active{p_end}
{synopt :{cmd:replace}}replace {it:irfname} if it already exists{p_end}
{synopt :{opt st:ep(#)}}set forecast horizon to {it:#}; default is
{cmd:step(8)}{p_end}
{synopt :{opth o:rder(varlist)}}specify Cholesky ordering of endogenous variables; available only after {cmd:bayes: var}{p_end}
{synopt :{opt est:imates(estname)}}use previously stored results {it:estname}; default is to use active results{p_end}

{syntab:Bayesian}
{synopt :{opt cl:evel(#)}}set credible interval level; default is
{cmd:clevel(95)}{p_end}
{synopt :{opt equalt:ailed}}save equal-tailed credible intervals; the
default{p_end}
{synopt :{opt hpd}}save HPD credible intervals instead of the default
equal-tailed credible intervals{p_end}
{synopt :{opt mcmcsav:ing}{cmd:(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save simulation results to {it:filename}{cmd:.dta}{p_end}
{synopt :{opt mcmcsav:ing}}save simulation results to {it:irfname}{cmd:_mcmc.dta}{p_end}
{synoptline}
{p 4 6 2}
{cmd:bayesirf} {cmd:create} can be used only after {cmd:bayes: var},
{cmd:bayes: dsge}, and {cmd:bayes: dsgenl}.{p_end}
{p 4 6 2}
You must {cmd:tsset} your data before using {cmd:bayes: var} or
{cmd:bayes: dsge} and, hence, before using {cmd:bayesirf} {cmd:create}; 
see {manhelp tsset TS}.


INCLUDE help bayesirf_menu


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayesirf} {cmd:create} computes posterior summaries of
impulse-response functions (IRFs), dynamic-multiplier
functions, and forecast-error variance decompositions (FEVDs).
Posterior means, medians, and credible intervals of all of these
functions are referred to collectively as Bayesian IRF results
and are saved in an IRF file under a specified filename.  Once
you have created a set of Bayesian IRF results, you can use the
other {helpb bayesirf} commands to analyze
them.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirfcreateQuickstart:Quick start}

        {mansection BAYES bayesirfcreateRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesirfcreateMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:set(}{it:{help filename}}[{cmd:, replace}]{cmd:)}, {cmd:replace},
{opt step(#)}, {opth order(varlist)}, and {opt estimates(estname)};
 see {manhelp irf_create TS:irf create}.
Option {cmd:order()} is available only after estimation using {cmd:bayes: var}.

{dlgtab:Bayesian}

{phang}
{opt clevel(#)} specifies the credible level, as a percentage, for
equal-tailed and HPD credible intervals.  The default is {cmd:clevel(95)} or
as set by {manhelp clevel BAYES:set clevel}.

{phang}
{cmd:equaltailed} displays the equal-tailed credible intervals.

{phang}
{opt hpd} displays the HPD credible intervals instead of the
default equal-tailed credible intervals.

{phang}
{cmd:mcmcsaving(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves simulation
results in {it:filename}{cmd:.dta}.  The {cmd:replace} option specifies to
overwrite {it:filename}{cmd:.dta} if it exists.  If the {cmd:mcmcsaving()}
option is not specified, simulation results are not saved.

{marker simulation_dataset}{...}
{pmore}
The saved dataset has the following structure.  Variable {cmd:_chain}
records chain identifiers.  Variable {cmd:_index} records iteration
numbers.  {cmd:bayesirf create} saves only states (sets of values)
that are different from one iteration to another and the frequency of
each state in variable {cmd:_frequency}.  As such, {cmd:_index} may not
necessarily contain consecutive integers.  Remember to use {cmd:_frequency} as
a frequency weight if you need to obtain any summaries of this dataset.
MCMC values for each computed function {it:func} for each combination of
an impulse {it:#1} and response {it:#2} variables and for each time
period {it:t} are saved in a separate variable in the dataset. These
variables are named as {it:func}{cmd:_}{it:#1}{cmd:_}{it:#2}{cmd:_}{it:t}.

{phang}
{opt mcmcsaving} saves the simulation results in {it:irfname}{cmd:_mcmc.dta}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}After {cmd:bayes: var}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}

{pstd}Bayesian vector autoregression model with {cmd:dln_inv}, {cmd:dln_inc}, 
    and {cmd:dln_consump} endogenous variables and 2 lags{p_end}
{phang2}{cmd:. bayes, saving(mybvar): var dln_inv dln_inc dln_consump}

{pstd}Create impulse-response functions {cmd:myirf1} with default 8 forecast
    periods and save them in {cmd:myirfs.irf}{p_end}
{phang2}{cmd:. bayesirf create myirf1, set(myirfs)}

{pstd}Create impulse-response functions {cmd:myirf2} using 80% HPD credible
    intervals and add them to {cmd:myirfs.irf}{p_end}
{phang2}{cmd:. bayesirf create myirf2, clevel(80) hpd}

{pstd}Create impulse-response functions {cmd:myirf3} with 4 forecast periods 
    and save simulation results in {cmd:myirf3mcmc} dataset{p_end}
{phang2}{cmd:. bayesirf create myirf3, step(4) mcmcsaving(myirfs3mcmc)}

{pstd}Describe IRF results in {cmd:myirfs.irf}{p_end}
{phang2}{cmd:. bayesirf describe}

    {hline}
{pstd}After {cmd:bayes: dsge}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayesirf set myirfs, replace}

{pstd}Estimate parameters of a Bayesian linear DSGE model{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1)) saving(dsgemodel): dsge (y=z) (F.z={rho}*z, state)}

{pstd}Create impulse-response functions{p_end}
{phang2}{cmd:. bayesirf create model1}

    {hline}
{pstd}After {cmd:bayes: dsgenl}

{pstd}Estimate parameters of a Bayesian nonlinear DSGE model{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1)) saving(dsgenlmodel): dsgenl (y=z) (ln(F.z)={rho}*ln(z)), exostate(z) observed(y)}

{pstd}Create impulse-response functions{p_end}
{phang2}{cmd:. bayesirf create model2}

{pstd}Display summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}

    {hline}
