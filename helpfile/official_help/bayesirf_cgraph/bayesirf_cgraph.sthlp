{smcl}
{* *! version 1.0.0  15apr2021}{...}
{viewerdialog "bayesirf cgraph" "dialog bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf cgraph" "mansection BAYES bayesirfcgraph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf cgraph" "help irf cgraph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesirf" "help bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf graph" "help bayesirf graph"}{...}
{vieweralsosee "[BAYES] bayesirf ograph" "help bayesirf ograph"}{...}
{vieweralsosee "[BAYES] bayesirf create" "help bayesirf create"}{...}
{vieweralsosee "[BAYES] bayesirf table" "help bayesirf table"}{...}
{viewerjumpto "Syntax" "bayesirf_cgraph##syntax"}{...}
{viewerjumpto "Menu" "bayesirf_cgraph##menu"}{...}
{viewerjumpto "Description" "bayesirf_cgraph##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf_cgraph##linkspdf"}{...}
{viewerjumpto "Options" "bayesirf_cgraph##options"}{...}
{viewerjumpto "Examples" "bayesirf_cgraph##examples"}{...}
{viewerjumpto "Stored results" "bayesirf_cgraph##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayesirf cgraph} {hline 2}}Combined graphs of Bayesian IRF
results{p_end}
{p2col:}({mansection BAYES bayesirfcgraph:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bayesirf} {opt cg:raph}
{cmd:(}{it:{help bayesirf_cgraph##spec:spec_1}}{cmd:)}
[{cmd:(}{it:spec_2}{cmd:)} ... {cmd:(}{it:spec_N}{cmd:)}
[{cmd:,} {help bayesirf_cgraph##bayes_options:{it:options}}]

{marker spec}{...}
{pstd}
where {opt (spec_k)} is

{p 8 12 2}
{cmd:(}{it:irfname}
{it:impulsevar}
{it:responsevar}
{it:{help bayesirf_cgraph##stat:stat}}
[{cmd:,} {it:{help bayesirf_cgraph##spec_options:spec_options}}]{cmd:)}

{pstd}
{it:irfname} is the name of a set of IRF results in the active IRF file.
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
{manhelp irf_cgraph TS:irf cgraph}{p_end}

{syntab:Bayesian}
INCLUDE help bayesirf_summ_opts

{syntab:CrI plot}
{synopt :{cmd:{ul:cri}}{ul:{it:#}}{cmd:opts(}{it:{help area_options}}{cmd:)}}affect rendition of the credible
interval for the {it:#} {it:stat}{p_end}
{synoptline}
{p 4 6 2}
The {bf:CrI plot} tab replaces the {bf:CI plot} tab of
{manhelp irf_cgraph TS:irf cgraph}.{p_end}
INCLUDE help com_prefix

{marker spec_options}{...}
{synopthdr:spec_options}
{synoptline}
{synopt :{it:irf_spec_options}}any {it:spec_options} documented in
{manhelp irf_cgraph TS:irf cgraph}{p_end}

{syntab:Bayesian}
INCLUDE help bayesirf_summ_opts

{syntab:CrI plot}
{synopt :{cmd:{ul:cri}}{ul:{it:#}}{cmd:opts(}{it:{help area_options}}{cmd:)}}affect rendition of the credible interval for the {it:#}
{it:stat}{p_end}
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
{cmd:bayesirf cgraph} makes a combined graph of Bayesian impulse-response
function (IRF) results.  A graph is made for specified combinations of named
IRF results, impulse variables, response variables, and statistics.
{cmd:bayesirf cgraph} combines these graphs into one image, unless separate
graphs are requested.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirfcgraphQuickstart:Quick start}

        {mansection BAYES bayesirfcgraphRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{marker irf_options}{...}
{phang}
{it:irf_options} and {it:irf_spec_options} are any of the {it:options} and
{it:spec_options}, respectively, documented in
{manhelp irf_cgraph TS:irf cgraph}.  {opt level(#)} is a synonym for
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
{manhelp irf_cgraph TS:irf cgraph}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}{p_end}
{phang2}{cmd:. bayes, saving(mybvar1): var dln_inv dln_inc dln_consump, lags(2)}{p_end}
{phang2}{cmd:. bayesirf create myirf1, set(myirfs)}{p_end}
{phang2}{cmd:. bayes, saving(mybvar2): var dln_inv dln_inc dln_consump, lags(3)}{p_end}
{phang2}{cmd:. bayesirf create myirf2}{p_end}

{pstd}Graph impulse-response functions of dependent variable {cmd:dln_consump}
    given a shock to {cmd:dln_inv} for {cmd:myirf1} and {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf cgraph (myirf1 dln_inv dln_consump irf)}
          {cmd:(myirf2 dln_inv dln_consump irf)}

{pstd}Graph orthogonalized impulse-response functions for {cmd:myirf1}
    and {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf cgraph (myirf1 dln_inv dln_consump oirf)}
          {cmd:(myirf2 dln_inv dln_consump oirf)}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. bayesirf set results3}{p_end}
{phang2}{cmd:. bayes, saving(varmodela): var inflation ogap}{p_end}
{phang2}{cmd:. bayesirf create modela}{p_end}
{phang2}{cmd:. bayes, saving(varmodelb): var inflation ogap fedfunds}{p_end}
{phang2}{cmd:. bayesirf create modelb}

{pstd}Graph simple and orthogonalized impulse-response functions for
    {cmd:modela} and {cmd:modelb}{p_end}
{phang2}{cmd:. bayesirf cgraph (modela ogap inflation irf oirf)}
        {cmd:(modelb ogap inflation irf oirf)}

{pstd}Same as above, but show {cmd:modela} and {cmd:modelb} as individual graphs
{p_end}
{phang2}{cmd:. bayesirf cgraph (modela ogap inflation irf oirf)}
        {cmd:(modelb ogap inflation irf oirf), individual}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayesirf set myirf2}{p_end}
{phang2}{cmd:. bayes, saving(dsgemodel) prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}

{pstd}Estimate IRFs and save under {cmd:model1} in {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf create model1}

{pstd}Graph the simple impulse-response function, using {cmd:z} as the impulse
    and {cmd:z} and {cmd:y} as responses{p_end}
{phang2}{cmd:. bayesirf cgraph (model2 z y irf) (model2 z z irf)}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
For stored results, see {helpb irf cgraph##results:{it:Stored results}}
in {manhelp irf_cgraph TS:irf cgraph}.
{p_end}
