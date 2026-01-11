{smcl}
{* *! version 1.0.0  15apr2021}{...}
{viewerdialog "bayesirf ctable" "dialog bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf ctable" "mansection BAYES bayesirfctable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf ctable" "help irf ctable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesirf" "help bayesirf"}{...}
{vieweralsosee "[BAYES] bayesirf table" "help bayesirf table"}{...}
{vieweralsosee "[BAYES] bayesirf graph" "help bayesirf graph"}{...}
{vieweralsosee "[BAYES] bayesirf create" "help bayesirf create"}{...}
{viewerjumpto "Syntax" "bayesirf_ctable##syntax"}{...}
{viewerjumpto "Menu" "bayesirf_ctable##menu"}{...}
{viewerjumpto "Description" "bayesirf_ctable##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf_ctable##linkspdf"}{...}
{viewerjumpto "Options" "bayesirf_ctable##options"}{...}
{viewerjumpto "Examples" "bayesirf_ctable##examples"}{...}
{viewerjumpto "Stored results" "bayesirf_ctable##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayesirf ctable} {hline 2}}Combined tables of Bayesian IRF
results{p_end}
{p2col:}({mansection BAYES bayesirfctable:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bayesirf} {opt ct:able}
{cmd:(}{it:{help bayesirf_ctable##spec:spec_1}}{cmd:)}
[{cmd:(}{it:spec_2}{cmd:)}
... [{cmd:(}{it:spec_N}{cmd:)}]]
[{cmd:,} {help bayesirf_table##bayes_options:{it:options}}]

{pstd}
{marker spec}
where {opt (spec_k)} is

{p 8 12 2}
{cmd:(}{it:irfname} {it:impulsevar}
{it:responsevar}
{it:{help bayesirf_ctable##stat:stat}}
[{cmd:,} {it:{help bayesirf_ctable##spec_options:spec_options}}]{cmd:)}

{pstd}
{it:irfname} is the name of a set of IRF results in the active IRF file.
{it:impulsevar} should be specified as an endogenous variable for all
statistics except {cmd:dm} and {cmd:cdm}; for those, specify as an exogenous
variable.
{it:responsevar} is an endogenous variable name. 
{it:stat} is one or more statistics from the list below:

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
{p 4 6 2}Note: Only {cmd:irf} is available after {cmd:bayes: dsge} and {cmd:bayes: dsgenl}.

{marker bayes_options}{...}
{synopthdr}
{synoptline}
{synopt :{it:irf_options}}any {it:options} documented in
{manhelp irf_ctable TS:irf ctable}{p_end}

{syntab:Bayesian}
INCLUDE help bayesirf_summ_opts
{synopt :{opt stddev}}include posterior standard deviations in the tables{p_end}
{synoptline}
INCLUDE help com_prefix

{marker spec_options}{...}
{synopthdr:spec_options}
{synoptline}
{synopt :{it:irf_spec_options}}any {it:spec_options} documented in
{manhelp irf_ctable TS:irf ctable}{p_end}

{syntab:Bayesian}
INCLUDE help bayesirf_summ_opts
{synopt :{opt stddev}}include posterior standard deviations in the tables{p_end}
{synoptline}
{p 4 6 2}
{it:spec_options} may be specified within a table specification, globally,
or both.  When specified in a table specification,
the {it:spec_options} affect only the specification in which they are used.
When supplied globally, the {it:spec_options}
affect all table specifications.  When specified in both places, options for
the table specification take precedence.{p_end}



INCLUDE help bayesirf_menu


{marker description}{...}
{title:Description}

{pstd}
{opt bayesirf ctable} makes a table or a combined table of Bayesian
impulse-response function (IRF) results.  A table is made for specified
combinations of named IRF results, impulse variables, response variables, and
statistics.  {cmd:irf ctable} combines these tables into one table, unless
separate tables are requested.

{pstd}
{cmd:bayesirf ctable} operates on the active IRF file; see
{manhelp irf_set TS:irf set}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirfctableQuickstart:Quick start}

        {mansection BAYES bayesirfctableRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{marker irf_options}{...}
{phang}
{it:irf_options} and {it:irf_spec_options} are any of the {it:options}
and {it:spec_options}, respectively, documented in
{manhelp irf_ctable IRF:irf ctable}.  {opt level(#)} is a synonym for
{opt clevel(#)}, {opt noci} is a synonym for {opt nocri}, and
{opt stderror} is a synonym for {opt stddev}.
Synonymous options do not appear on the dialog box.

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
{phang2}{cmd:. bayes, saving(mybvar1): var dln_inv dln_inc dln_consump, lags(2)}{p_end}
{phang2}{cmd:. bayesirf create myirf1, set(myirfs)}{p_end}
{phang2}{cmd:. bayes, saving(mybvar2): var dln_inv dln_inc dln_consump, lags(3)}{p_end}
{phang2}{cmd:. bayesirf create myirf2}{p_end}
    
{pstd}Combined tables of impulse-response functions of dependent
    variable {cmd:dln_consump} given a shock to {cmd:dln_inv} for models
    {cmd:myirf1} and {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf ctable (myirf1 dln_inv dln_consump irf)}
            {cmd:(myirf2 dln_inv dln_consump irf)}{p_end}
    
{pstd}Combined tables of cumulative orthogonalized impulse-response functions 
    for models {cmd:myirf1} and {cmd:myirf2} without credible intervals{p_end}
{phang2}{cmd:. bayesirf ctable (myirf1 dln_inv dln_consump coirf)}
            {cmd:(myirf2 dln_inv dln_consump coirf), nocri}{p_end}
    
{pstd}As above but reporting posterior medians{p_end}
{phang2}{cmd:. bayesirf ctable (myirf1 dln_inv dln_consump coirf)}
            {cmd:(myirf2 dln_inv dln_consump coirf), nocri median}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. bayesirf set myirf1, replace}{p_end}
{phang2}{cmd:. bayes, saving(varmodela): var ogap inflation fedfunds}{p_end}
{phang2}{cmd:. bayesirf create order1}{p_end}
{phang2}{cmd:. bayes, saving(varmodelb): var fedfunds ogap inflation}{p_end}
{phang2}{cmd:. bayesirf create order2}{p_end}

{pstd}Create table of orthogonalized impulse-response functions and FEVDs
    for models {cmd:order1} and {cmd:order2}{p_end}
{phang2}{cmd:. bayesirf ctable (order1 fedfunds ogap oirf fevd)}
          {cmd:(order2 fedfunds ogap oirf fevd)}{p_end}


{pstd}As above, but omit CrIs{p_end}
{phang2}{cmd:. bayesirf ctable (order1 fedfunds ogap oirf fevd)}
          {cmd:(order2 fedfunds ogap oirf fevd), noci}{p_end}

{pstd}As above, but create separate tables for models {cmd:order1} and
{cmd:order2}{p_end}
{phang2}{cmd:. bayesirf ctable (order1 fedfunds ogap oirf fevd)}
          {cmd:(order2 fedfunds ogap oirf fevd), noci individual}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2 }{p_end}
{phang2}{cmd:. bayesirf set myirf2}{p_end}
{phang2}{cmd:. bayes, saving(dsgemodel) prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}{p_end}

{pstd}Estimate IRFs and save under {cmd:model1} in {cmd:myirf2}{p_end}
{phang2}{cmd:. bayesirf create model1}{p_end}

{pstd}Graph the simple impulse-response function, using {cmd:z} as the
impulse{p_end}
{phang2}{cmd:. bayesirf ctable (model2 z z irf) (model2 z y irf)}{p_end}

{pstd}As above, but do not show CrIs and do show standard errors{p_end}
{phang2}{cmd:. bayesirf table (model2 z z irf) (model2 z y irf) nocri stderr}{p_end}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
For stored results, see {helpb irf ctable##results:{it:Stored results}}
in {manhelp irf_ctable TS:irf ctable}.
{p_end}
