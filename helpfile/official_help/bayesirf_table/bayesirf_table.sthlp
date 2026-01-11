{smcl}
{* *! version 1.0.0  15apr2021}{...}
{viewerdialog "bayesirf table" "dialog bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf table" "mansection BAYES bayesirftable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf table" "help irf table"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesirf" "help bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf ctable" "help bayesirf ctable"}{...}
{vieweralsosee "[BAYES] bayesirf graph" "help bayesirf graph"}{...}
{vieweralsosee "[BAYES] bayesirf create" "help bayesirf create"}{...}
{viewerjumpto "Syntax" "bayesirf_table##syntax"}{...}
{viewerjumpto "Menu" "bayesirf_table##menu"}{...}
{viewerjumpto "Description" "bayesirf_table##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf_table##linkspdf"}{...}
{viewerjumpto "Options" "bayesirf_table##options"}{...}
{viewerjumpto "Examples" "bayesirf_table##examples"}{...}
{viewerjumpto "Stored results" "bayesirf_table##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[BAYES] bayesirf table} {hline 2}}Tables of Bayesian IRFs,
dynamic-multiplier functions, and FEVDs{p_end}
{p2col:}({mansection BAYES bayesirftable:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bayesirf} {opt t:able}
{it:{help bayesirf_table##stat:stat}}
[{cmd:,} {help bayesirf_table##bayes_options:{it:options}}]

{marker stat}{...}
{synoptset 20 tabbed}{...}
{synopthdr:stat}
{synoptline}
{syntab:Main}
{synopt :{cmd:irf}}IRF{p_end}
{synopt :{cmd:oirf}}orthogonalized IRF{p_end}
{synopt :{cmd:dm}}dynamic-multiplier function{p_end}
{synopt :{cmd:cirf}}cumulative IRF{p_end}
{synopt :{cmd:coirf}}cumulative orthogonalized IRF{p_end}
{synopt :{cmd:cdm}}cumulative dynamic-multiplier function{p_end}
{synopt :{cmd:fevd}}Cholesky forecast-error variance decomposition{p_end}
{synoptline}
{p 4 6 2}If {it:stat} is not specified, all statistics are included. You may specify more than one {it:stat}.{p_end}
{p 4 6 2}Note: Only {cmd:irf} is available after {cmd:bayes: dsge} and {cmd:bayes: dsgenl}.

{marker bayes_options}{...}
{synopthdr}
{synoptline}
{synopt :{it:irf_options}}any {it:options} documented in
{manhelp irf_table TS:irf table}{p_end}

{syntab:Bayesian}
INCLUDE help bayesirf_summ_opts
{synopt :{opt stddev}}include posterior standard deviations in the
tables{p_end}
{synoptline}
INCLUDE help com_prefix


INCLUDE help bayesirf_menu


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayesirf table} makes a table of the values of the requested Bayesian
statistics at each time since impulse.   Each column represents a combination
of an impulse variable and a response variable for each statistic from the
named impulse-response function (IRF) results.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirftableQuickstart:Quick start}

        {mansection BAYES bayesirftableRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{marker irf_options}{...}
{phang}
{it:irf_options} are any of the {it:options} documented in
{manhelp irf_table IRF:irf table}.  {opt level(#)} is a synonym for
{opt clevel(#)}, {opt noci} is a synonym for {opt nocri}, and {opt stderror}
is a synonym for {opt stddev}.
Synonymous options do not appear on the dialog box

{dlgtab:Bayesian}

INCLUDE help bayesirf_summ_optsdes

{phang}
{opt stddev} specifies that posterior standard deviations for each statistic 
also be included in the table.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}{p_end}
{phang2}{cmd:. bayes, saving(mybvar): var dln_inv dln_inc dln_consump}{p_end}
{phang2}{cmd:. bayesirf create myirf1, set(myirfs) mcmcsaving(myirfs1mcmc)}{p_end}
    
{pstd}Table of impulse-response function of dependent variable
{cmd::dln_consump} given a shock to {cmd::dln_inv}{p_end}
{phang2}{cmd:. bayesirf table irf, impulse(dln_inv) response(dln_consump)}
    
{pstd}As above but using 80% HPD credible intervals{p_end}
{phang2}{cmd:. bayesirf table irf, impulse(dln_inv) response(dln_consump) clevel(80) hpd}
    
{pstd}Table of forecast-error variance decompositions for a shock to
{cmd:dln_inv}{p_end}
{phang2}{cmd:. bayesirf table fevd, impulse(dln_inv)}
    
{pstd}As above but without credible intervals{p_end}
{phang2}{cmd:.bayesirf table fevd, impulse(dln_inv) nocri}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. bayesirf set myirf1, replace}{p_end}
{phang2}{cmd:. bayes, saving(varmodela): var ogap inflation fedfunds}{p_end}
{phang2}{cmd:. bayesirf create order1}{p_end}
{phang2}{cmd:. bayes, saving(varmodelb): var fedfunds ogap inflation}{p_end}
{phang2}{cmd:. bayesirf create order2}{p_end}

{pstd}Create a table of orthogonalized impulse-response functions and
    FEVDs for models {cmd:order1} and {cmd:order2} using {cmd:fedfunds} as the
    impulse variable and {cmd:ogap} as the response variable{p_end}
{phang2}{cmd:. bayesirf table oirf fevd, impulse(fedfunds) response(ogap)}

{pstd}As above, but do not show CrIs and do show standard errors{p_end}
{phang2}{cmd:. bayesirf table oirf fevd, impulse(fedfunds) response(ogap) noci stderror}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayesirf set myirf2}{p_end}
{phang2}{cmd:. bayes, saving(dsgemodel) prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}

{pstd}Estimate IRFs and save under {cmd:model1} in {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf create model1}

{pstd}Graph the simple impulse-response function, using {cmd:z} as the
impulse{p_end}
{phang2}{cmd:. bayesirf table irf, impulse(z)}

{pstd}As above, but do not show CrIs and do show standard errors{p_end}
{phang2}{cmd:. bayesirf table irf, impulse(z) nocri stderr}

    {hline}

{marker results}{...}
{title:Stored results}

{pstd}
For stored results, see {helpb irf table##results:{it:Stored results}}
in {manhelp irf_table TS:irf table}.
{p_end}
