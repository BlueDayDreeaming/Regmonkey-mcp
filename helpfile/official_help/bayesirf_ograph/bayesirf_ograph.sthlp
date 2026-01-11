{smcl}
{* *! version 1.0.0  15apr2021}{...}
{viewerdialog "bayesirf ograph" "dialog bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf ograph" "mansection BAYES bayesirfograph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf ograph" "help irf ograph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesirf" "help bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf graph" "help bayesirf graph"}{...}
{vieweralsosee "[BAYES] bayesirf cgraph" "help bayesirf cgraph"}{...}
{vieweralsosee "[BAYES] bayesirf create" "help bayesirf create"}{...}
{vieweralsosee "[BAYES] bayesirf table" "help bayesirf table"}{...}
{viewerjumpto "Syntax" "bayesirf_ograph##syntax"}{...}
{viewerjumpto "Menu" "bayesirf_ograph##menu"}{...}
{viewerjumpto "Description" "bayesirf_ograph##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf_ograph##linkspdf"}{...}
{viewerjumpto "Options" "bayesirf_ograph##options"}{...}
{viewerjumpto "Examples" "bayesirf_ograph##examples"}{...}
{viewerjumpto "Stored results" "bayesirf_ograph##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayesirf ograph} {hline 2}}Overlaid graphs of Bayesian IRF 
results{p_end}
{p2col:}({mansection BAYES bayesirfograph:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bayesirf} {opt og:raph}
{cmd:(}{it:{help bayesirf_ograph##spec:spec_1}}{cmd:)}
[{cmd:(}{it:spec_2}{cmd:)}
... [{cmd:(}{it:spec_15}{cmd:)}]]
[{cmd:,} {help bayesirf_ograph##bayes_options:{it:options}}]

{marker spec}{...}
{pstd}
where {opt (spec_k)} is

{p 8 12 2}
{cmd:(}{it:irfname}
{it:impulsevar}
{it:responsevar}
{it:{help bayesirf_ograph##stat:stat}}
[{cmd:,} {it:{help bayesirf_ograph##spec_options:spec_options}}]{cmd:)}

{pstd}
{it:irfname} is the name of a set of IRF results in the active IRF file
or "{cmd:.}", which means the first named result in the active IRF file.
{it:impulsevar} should be specified as an endogenous variable for all
statistics except {cmd:dm} and {cmd:cdm}; for those, specify as an exogenous
variable.
{it:responsevar} is an endogenous variable name. 
{it:stat} is one or more statistics from the list below:

{marker stat}{...}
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
{p 4 6 2}Note: Only {cmd:irf} is available after {cmd:bayes: dsge} and
{cmd:bayes: dsgenl}.

{marker bayes_options}{...}
{synopthdr}
{synoptline}
{synopt :{it:irf_options}}any {it:options} documented in
{manhelp irf_ograph TS:irf ograph}{p_end}

{syntab:Bayesian}
{synopt :{opt cri}}add credible bands to the graph{p_end}
{synopt :{opt clev:el(#)}}set credible interval level; default
is set by {cmd:bayesirf create}{p_end}
{synopt :{opt equalt:ailed}}display equal-tailed credible intervals; default
is set by {cmd:bayesirf create}{p_end}
{synopt :{opt hpd}}display HPD credible intervals; default
is set by {cmd:bayesirf create}{p_end}
{synopt :{opt median}}display posterior medians instead of posterior means{p_end}

{syntab:CrI plot}
{synopt :{opth criop:ts(area_options)}}affect rendition of the credible
intervals{p_end}
{synoptline}
{p 4 6 2}
The {bf:CrI plot} tab replaces the {bf:CI plot} tab of
{manhelp irf_ograph TS:irf ograph}.{p_end}
INCLUDE help com_prefix

{marker spec_options}{...}
{synopthdr:spec_options}
{synoptline}
{synopt :{it:irf_spec_options}}any {it:spec_options} documented in
{manhelp irf_ograph TS:irf ograph}{p_end}

{syntab:Bayesian}
{synopt :{opt cri}}add credible bands to the graph{p_end}
{synopt :{opt clev:el(#)}}set credible interval level; default
is set by {cmd:bayesirf create}{p_end}
{synopt :{opt equalt:ailed}}display equal-tailed credible intervals; default
is set by {cmd:bayesirf create}{p_end}
{synopt :{opt hpd}}display HPD credible intervals; default
is set by {cmd:bayesirf create}{p_end}
{synopt :{opt median}}display posterior medians instead of posterior means{p_end}

{syntab:CrI plot}
{synopt :{opth criop:ts(area_options)}}affect rendition of the credible
intervals{p_end}
{synoptline}
{p 4 6 2}
{it:spec_options} may be specified within a graph specification, globally, or
in both.  When specified in a graph specification, the {it:spec_options}
affect only the specification in which they are used.  When supplied globally,
the {it:spec_options} affect all graph specifications.  When supplied in both
places, options in the graph specification take precedence.


INCLUDE help bayesirf_menu


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayesirf ograph} displays plots of Bayesian impulse-response function
(IRF) results on one graph (one pair of axes).


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirfographQuickstart:Quick start}

        {mansection BAYES bayesirfographRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{marker irf_options}{...}
{phang}
{it:irf_options} and {it:irf_spec_options} are any of the {it:options}
and {it:spec_options}, respectively, documented in
{manhelp irf_ograph TS:irf ograph}.  {opt level(#)} is a synonym
for {opt clevel(#)}, {opt ci} is a synonym for {opt cri}, and {opt ciopts()}
is a synonym for {opt criopts()}.
Synonymous options do not appear on the dialog box.

{dlgtab:Bayesian}

{phang}
{opt cri} displays the credible intervals for each statistic.
It is implied if {cmd:hpd} or {cmd:equaltailed} is specified.

{phang}
{opt clevel(#)}, {opt equaltailed}, and {opt hpd} affect the calculation of
credible intervals. When the specified options do not correspond to the default
credible intervals saved in the current IRF file by {helpb bayesirf create},
{opt bayesirf} will need an IRF MCMC sample to recompute the credible
intervals. You can save this sample by specifying option {cmd:mcmcsaving()}
with {cmd:bayesirf create}. Alternatively, if you would like to save the
desired credible intervals as the default credible intervals in the current
IRF file, you can specify the corresponding options directly with
{cmd:bayesirf create}. See
{mansection BAYES bayesirfcreateRemarksandexamples:{it:Remarks and examples}}
in {bf:[BAYES] bayesirf create}.

{phang2}
{opt clevel(#)} specifies the credible level, as a percentage, for
equal-tailed and HPD credible intervals.

{phang2}
{opt equaltailed} displays the equal-tailed credible intervals.
{cmd:equaltailed} may not be specified with {cmd:hpd}.

{phang2}
{opt hpd} displays the HPD credible intervals.
{cmd:hpd} may not be specified with {cmd:equaltailed}.

{phang}
{opt median} displays the posterior medians instead of the default
posterior means.

{dlgtab:CrI plot}

{phang}
{opt criopts(area_options)} affects the rendition of the credible intervals
for the plotted statistics; see {manhelpi area_options G-3}.  {cmd:criopts()}
implies {opt cri}.  {cmd:irf}'s {opt ciopts()} is a synonym for
{cmd:criopts()}.

{pmore}
The {bf:CrI plot} tab replaces the {bf:CI plot} tab of
{manhelp irf_ograph TS:irf ograph}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}{p_end}
{phang2}{cmd:. bayes, saving(mybvar1): var dln_inv dln_inc dln_consump, lags(2)}{p_end}
{phang2}{cmd:. bayesirf create myirf1, set(myirfs)}{p_end}
{phang2}{cmd:. bayes, saving(mybvar2): var dln_inv dln_inc dln_consump, lags(3)}{p_end}
{phang2}{cmd:. bayesirf create myirf2}{p_end}

{pstd}Overlaid graphs of impulse-response functions of dependent variable
    {cmd:dln_consump} given a shock to {cmd:dln_inv} for models {cmd:myirf1}
    and {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf ograph (myirf1 dln_inv dln_consump irf) (myirf2 dln_inv dln_consump irf)}{p_end}

{pstd}Overlaid graphs of cumulative orthogonalized impulse-response functions
    for models {cmd:myirf1} and {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf ograph (myirf1 dln_inv dln_consump coirf) (myirf2 dln_inv dln_consump coirf)}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. bayesirf set myirf1, replace}{p_end}
{phang2}{cmd:. bayes, saving(varmodela): var ogap inflation fedfunds}{p_end}
{phang2}{cmd:. bayesirf create order1}{p_end}
{phang2}{cmd:. bayes, saving(varmodelb): var fedfunds ogap inflation}{p_end}
{phang2}{cmd:. bayesirf create order2}{p_end}

{pstd}Graph the orthogonalized impulse-response functions for two
    different Cholesky orderings{p_end}
{phang2}{cmd:. bayesirf ograph (order1 fedfunds ogap oirf) (order2 fedfunds ogap oirf)}{p_end}

{pstd}As above, but add a title{p_end}
{phang2}{cmd:. bayesirf ograph (order1 fedfunds ogap oirf) (order2 fedfunds ogap oirf), title("Comparison of orthogonalized impulse-response functions")}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayesirf set myirf2}{p_end}
{phang2}{cmd:. bayes, saving(dsgemodel) prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}{p_end}

{pstd}Estimate IRFs and save under {cmd:model1} in {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf create model1}{p_end}

{pstd}Graph the simple impulse-response function, using {cmd:z} as the impulse
    and {cmd:z} and {cmd:y} as responses{p_end}
{phang2}{cmd:. bayesirf ograph (model2 z y irf) (model2 z z irf)}{p_end}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
For stored results, see {helpb irf ograph##results:{it:Stored results}}
in {manhelp irf_ograph TS:irf ograph}.
{p_end}
