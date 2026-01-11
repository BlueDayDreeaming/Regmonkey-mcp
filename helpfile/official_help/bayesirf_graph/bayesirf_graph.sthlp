{smcl}
{* *! version 1.0.0  12apr2021}{...}
{viewerdialog "bayesirf graph" "dialog bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf graph" "mansection BAYES bayesirfgraph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf graph" "help irf graph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesirf" "help bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf cgraph" "help bayesirf cgraph"}{...}
{vieweralsosee "[BAYES] bayesirf ograph" "help bayesirf ograph"}{...}
{vieweralsosee "[BAYES] bayesirf create" "help bayesirf create"}{...}
{vieweralsosee "[BAYES] bayesirf table" "help bayesirf table"}{...}
{viewerjumpto "Syntax" "bayesirf_graph##syntax"}{...}
{viewerjumpto "Menu" "bayesirf_graph##menu"}{...}
{viewerjumpto "Description" "bayesirf_graph##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf_graph##linkspdf"}{...}
{viewerjumpto "Options" "bayesirf_graph##options"}{...}
{viewerjumpto "Examples" "bayesirf_graph##examples"}{...}
{viewerjumpto "Stored results" "bayesirf_graph##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[BAYES] bayesirf graph} {hline 2}}Graphs of Bayesian IRFs,
dynamic-multiplier functions, and FEVDs{p_end}
{p2col:}({mansection BAYES bayesirfgraph:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bayesirf} {opt g:raph} {it:stat} 
[{cmd:,} {help bayesirf_graph##bayes_options:{it:options}}]

{synoptset 23 tabbed}{...}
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
{p 4 6 2}Notes: 1. No statistic may appear more than once.{p_end}
{p 11 14 2}2. If credible intervals are included (the default), only two
statistics may be included.{p_end}
{p 11 14 2}3. If credible intervals are suppressed (option {cmd:nocri}), up
to four statistics may be included.{p_end}
{p 11 14 2}4. Only {cmd:irf} is available after {cmd:bayes: dsge} and {cmd:bayes: dsgenl}.

{marker bayes_options}{...}
{synopthdr}
{synoptline}
{synopt :{it:irf_options}}any {it:options} documented in
{manhelp irf_graph TS:irf graph}{p_end}

{syntab:Bayesian}
INCLUDE help bayesirf_summ_opts

{syntab:CrI plot}
{synopt :{cmd:{ul:cri}}{ul:{it:#}}{cmd:opts(}{it:{help area_options}}{cmd:)}}affect rendition of the credible
interval for the {it:#} {it:stat}{p_end}
{synoptline}
{p 4 6 2}
The {bf:CrI plot} tab replaces the {bf:CI plot} tab of
{manhelp irf_graph TS:irf graph}.{p_end}
INCLUDE help com_prefix


INCLUDE help bayesirf_menu


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayesirf graph} graphs Bayesian impulse-response functions
(IRFs), dynamic-multiplier functions, and forecast-error
variance decompositions (FEVDs) over time.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirfgraphQuickstart:Quick start}

        {mansection BAYES bayesirfgraphRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{marker irf_options}{...}
{phang}
{it:irf_options} are any of the {it:options} documented in
{manhelp irf_graph TS:irf graph}.  {opt level(#)} is a synonym for
{opt clevel(#)}, {opt noci} is a synonym for {opt nocri}, and
{cmd:ci}{it:#}{cmd:opts()} is a synonym for {cmd:cri}{it:#}{cmd:opts()}.
Synonymous options do not appear on the dialog box.

{dlgtab:Bayesian}

INCLUDE help bayesirf_summ_optsdes

{dlgtab:CrI plot}

{phang}
{opt cri1opts(area_options)} and {opt cri2opts(area_options)} affect the
rendition of the credible intervals for the first ({cmd:cri1opts()}) and
second ({cmd:cri2opts()}) statistics in {it:stat}.  {it:area_options} are as
described in {manhelpi area_options G-3}.  {cmd:irf}'s
{cmd:ci}{it:#}{cmd:opts()} is a synonym for {cmd:cri}{it:#}{cmd:opts()}.

{pmore}
The {bf:CrI plot} tab replaces the {bf:CI plot} tab of
{manhelp irf_graph TS:irf graph}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}

{pstd}Fit Bayesian vector autoregression model and save MCMC results{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var dln_inv dln_inc dln_consump}

{pstd}Estimate IRFs and FEVDs and save under {cmd:order1} in {cmd:myirf1}{p_end}
{phang2}{cmd:. bayesirf create order1, set(myirf1, replace)}

{pstd}Graph the orthogonalized impulse-response function, using
    {cmd:dln_inc} as the impulse variable and {cmd:dln_consump} as the
    response variable{p_end}
{phang2}{cmd:. bayesirf graph oirf, impulse(dln_inc) response(dln_consump)}

{pstd}Same as above, but use 1 for the first step{p_end}
{phang2}{cmd:. bayesirf graph oirf, impulse(dln_inc) response(dln_consump) lstep(1)}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayesirf set myirf2}{p_end}
{phang2}{cmd:. bayes, saving(dsgemodel) prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}

{pstd}Estimate IRFs and save under {cmd:model1} in {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf create model1}

{pstd}Graph the simple impulse-response function, using {cmd:z} as the impulse
{p_end}
{phang2}{cmd:. bayesirf graph irf, impulse(z)}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
For stored results, see {helpb irf graph##results:{it:Stored results}}
in {manhelp irf_graph TS:irf graph}.
{p_end}
