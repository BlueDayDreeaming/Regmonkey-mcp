{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmastats models" "dialog bmastats_models"}{...}
{vieweralsosee "[BMA] bmastats models" "mansection BMA bmastatsmodels"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmagraph pmp" "help bmagraph pmp"}{...}
{vieweralsosee "[BMA] bmagraph varmap" "help bmagraph varmap"}{...}
{vieweralsosee "[BMA] bmastats" "help bmastats"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmastats_models##syntax"}{...}
{viewerjumpto "Menu" "bmastats_models##menu"}{...}
{viewerjumpto "Description" "bmastats_models##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmastats_models##linkspdf"}{...}
{viewerjumpto "Options" "bmastats_models##options"}{...}
{viewerjumpto "Examples" "bmastats_models##examples"}{...}
{viewerjumpto "Stored results" "bmastats_models##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[BMA] bmastats models} {hline 2}}Model and variable-inclusion summaries after BMA regression{p_end}
{p2col:}({mansection BMA bmastatsmodels:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmastats} {opt mod:els}
[{cmd:,} {help bmastats_models##modelopts:{it:modelopts}}
         {help bmastats_models##varinclopts:{it:varinclopts}}
         {help bmastats_models##optstbl:{it:options}}]

{marker modelopts}{...}
{synoptset 20 tabbed}{...}
{synopthdr:modelopts}
{synoptline}
{syntab:Main}
{synopt :{opt top(#)}}show top {it:#} models with highest PMPs; default is {cmd:top(5)}{p_end}
{synopt :{opth ranks(numlist)}}show models ranked by highest PMPs with ranks in {it:numlist}{p_end}
{synopt :{opt hpm}}show highest probability model (HPM) with the highest posterior probability{p_end}
{synopt :{opt mpm}}show MPM having predictors with posterior inclusion probability (PIP) {ul:>} 0.5{p_end}
{synopt :{opth include(varlist)}}show models that include {it:varlist}{p_end}
{synopt :{opt cumul:ative}}display CPMPs instead of PMPs for the specified models{p_end}
{synopt :{opt cumul:ative(#)}}display models such that the last model has CPMP of at least {it:#} (if no other options specified){p_end}
{synopt :{opt pmpcut:off(#)}}do not show models with PMP less than {it:#}; default is {it:#} = 0{p_end}
{synopt :{opth format(%fmt)}}use numerical format {cmd:%}{it:fmt} for PMP and CPMP values{p_end}
{synopt :[{ul:{cmd:no}}]{opt pmptab:le}}display or suppress model-summary table; default is {opt pmptable}{p_end}

{synopt :{opt all}}show all models{p_end}
{synoptline}
{p 4 6 2}
{it:varlist} may contain factor variables; see {help fvvarlist}.{p_end}
{p 4 6 2}
{cmd:all} does not appear in the dialog box.

{marker varinclopts}{...}
{synopthdr:varinclopts}
{synoptline}
{syntab:Main}
{synopt:{opt pipcut:off(#)}}do not show predictors with PIP less than {it:#}; default is {cmd:pipcutoff(.01)}{p_end}
{synopt:{cmdab:di:splay(x)}}indicate included predictors with an {cmd:x}; the default{p_end}
{synopt:{cmdab:di:splay(u)}}same as {cmd:display(x)}, except predictors not included indicated with a {cmd:u}{p_end}
{synopt:{cmd:sort(none)}}order of predictors as originally specified; the default{p_end}
{synopt:{cmd:sort(names)}}order by the names of the variables{p_end}
{synopt:{opt noleg:end}}suppress table legend{p_end}
{synopt:{opt nofvlab:el}}display factor-variable level values rather than value labels{p_end}
{synopt:{opt nolstretch}}do not stretch the width of the table to accommodate long variable names{p_end}
{synopt:[{ul:{cmd:no}}]{opt vartab:le}}display or suppress the variable-inclusion table; default varies{p_end}
{synoptline}

{marker optstbl}{...}
{synopthdr:options}
{synoptline}
{syntab:Main}
{synopt :{opt maxmod:els(#)}}display results for the first {it:#} models; default is {cmd:maxmodels(50)}{p_end}
{synopt :{opt freq:uency}}use frequency PMP estimates for model ranking; default is analytical PMPs (if available){p_end}

{synopt :[{ul:{cmd:no}}]{opt tab:le}}display or suppress all tables; default varies{p_end}
{synoptline}
{p 4 6 2}
{cmd:table} and {cmd:notable} do not appear in the dialog box.


{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Model and variable-inclusion summaries}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmastats models} provides summary information for the models visited by
the {helpb bmaregress} command, including their posterior model probabilities
(PMPs), cumulative PMPs (CPMPs), ranks by PMP, and more.  The
variable-inclusion patterns for these models are also reported.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmastatsmodelsQuickstart:Quick start}

        {mansection BMA bmastatsmodelsRemarksandexamples:Remarks and examples}

        {mansection BMA bmastatsmodelsMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt top(#)} specifies that the top {it:#} models with highest PMPs
be shown.  By default,  the top five are shown.  {opt top(#)} is equivalent to
{cmd:ranks(1/}{it:#}{cmd:)}.

{phang}
{opth ranks(numlist)} specifies that models with ranks in {it:numlist}
be included.  Models are ranked by highest PMPs.

{phang}
{opt hpm} specifies that the model with the highest PMP be shown.  It is
known as the HPM.

{phang}
{opt mpm} specifies that the MPM be shown.
MPM is the model in which all predictors have PIPs greater or equal to
0.5.  The MPM may not always exist.

{phang}
{opth include(varlist)} specifies that models that include all of
{it:varlist} be shown.  {it:varlist} may contain factor variables; see
{help fvvarlist}.

{pstd}
Options {opt top()}, {opt ranks()}, {opt hpm}, {opt mpm}, and {opt include()},
when specified together, provide results for all models that meet any of the 
specified criteria, that is, for the union of the models.

{phang}
{opt cumulative} and {opt cumulative(#)} specify that CPMPs be reported
for the models instead of the default PMPs.  In the absence of other options
that identify models such as {cmd:ranks()} or {cmd:include()},
{opt cumulative(#)} displays all models for which CPMPs are less than or
equal to {it:#}.  If there is no model with CPMP exactly equal to {it:#},
the model with the next highest CPMP is reported as the last model.  If
{opt cumulative(#)} is specified with other options, the results are reported
for the intersection of the models provided by {opt cumulative()} and models
provided by other options, regardless of whether the specified CPMP cutoff
value is reached.

{phang}
{opt pmpcutoff(#)} specifies that models with PMP less than {it:#} not be
shown.  The default is {cmd:pmpcutoff(0)}.  This option is useful when there
are many models with small PMPs.

{phang}
{opth format(%fmt)} specifies how numeric PMP and CPMP values are to
be formatted.  The default is {cmd:format(%9.0g)}.

{phang}
{opt pmptable} and {opt nopmptable} specify whether to display the
model-summary table.  The default is {opt pmptable}, which displays the table
for the first 50 models.  You can change the maximum number of displayed
models by specifying the {opt maxmodels()} option.

{phang}
{opt pipcutoff(#)} specifies that predictors with PIPs
less than {it:#} not be shown in the variable-inclusion table.  The
default is {cmd:pipcutoff(0.01)}.  This option is useful when there are many
predictors with small PIPs.

{phang}
{opt display(displayspec)} specifies what to display in the variable-inclusion
table.  The default is {cmd:display(x)}.

{pmore}
Blank cells in the table indicate that the corresponding variable or predictor
was not included in the model.

{pmore}
For some predictors without estimated coefficients, a code that indicates the
reason for omission is reported in the table.

{pmore}
Empty levels of factors and interactions are coded with the letter {cmd:e}.

{pmore}
Base levels of factors and interactions are coded with the letter {cmd:b}.

{pmore}
Variables omitted because of collinearity are coded with the letter {cmd:o}.

{phang2}
{cmd:display(x)} displays an {cmd:x} in the table when the variable or
predictor has been included in the displayed model.

{phang2}
{cmd:display(u)}
is the same as {cmd:display(x)}, except that when a variable or predictor was
not included in the model, {cmd:u} (for unavailable) is displayed instead of a
blank cell.

{phang}
{opt sort(sortspec)}
specifies that the rows of the variable-inclusion table be ordered by
specification given by {it:sortspec}.

{phang2}
{cmd:sort(none)}
specifies that the rows of the table be ordered by the order the predictors
were specified in the model specification.  This is the default.

{phang2}
{cmd:sort(names)}
orders rows alphabetically by the variable names of the predictors.
For factor variables, main effects and nonfactor variables are 
displayed first in alphabetical order.  Then, all two-way interactions are 
displayed in alphabetical order, then, all three-way interactions, and so on.

{phang}
{cmd:nolegend}
specifies that the legend at the bottom of the variable-inclusion table not be
displayed.  By default, it is shown.

{phang}
{cmd:nofvlabel} displays factor-variable level numerical values rather than 
attached value labels.  This option overrides the {cmd:fvlabel} setting.  See
{manhelp set_showbaselevels R:set showbaselevels}.

{phang}
{cmd:nolstretch}
specifies that the width of the variable-inclusion table not be automatically
widened to accommodate long variable names.  When {cmd:nolstretch} is
specified, names are abbreviated to make the table width no more than 79
characters.  The default, {cmd:lstretch}, is to automatically widen the table
up to the width of the Results window.  To change the default, use
{helpb set lstretch:set lstretch off}.

{phang}
{opt vartable} and {opt novartable} specify whether to display the
variable-inclusion table.  By default, the table is displayed when the number
of the reported models does not exceed 12.  You can specify {opt vartable} to
display models beyond 12.  The maximum number of models that will be displayed
is 50, but you can change this by specifying the {opt maxmodels()} option.

{phang}
{opt maxmodels(#)} specifies the maximum number of models to be displayed
in model-summary and variable-inclusion tables.  The default is to
display the first 50 models.

{phang}
{opt frequency} specifies that frequency estimates of PMPs based on a Markov
chain Monte Carlo (MCMC) sample be used for model ranking when sampling is
used by {cmd:bmaregress}.  By default, analytical PMPs are used whenever they
are available.  Option {cmd:frequency} is not relevant with model enumeration,
because frequency PMPs are not available.  This option, however, is implied in
the case of a {help bma_glossary##randomg:random {it:g}} parameter of
Zellner's {it:g}-prior for regression coefficients, because analytical PMPs
are not available in that case.  See
{mansection BMA bmastatsmodelsRemarksandexamplesbmastmoexpmps:example 2}
in {bf:[BMA] bmastats models} for details.

{pstd}
The following options are available with {cmd:bmastats models} but are not
shown in the dialog box:

{phang}
{opt all} specifies that all models, up to {cmd:maxmodels()}, be displayed.
This option may be useful when the number of visited models is small.

{phang}
{opt table} and {opt notable} display or suppress both the model-summary table
and the variance-inclusion table.  {cmd:table} implies {cmd:pmptable} and
{cmd:vartable}.  And {cmd:notable} implies {cmd:nopmptable} and
{cmd:novartable}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance}

{pstd}Show summary statistics for the top 5 visited models ordered by PMP{p_end}
{phang2}{cmd:. bmastats models}

{pstd}As above, but list top 8 visited models by PMP{p_end}
{phang2}{cmd:. bmastats models, top(8)}

{pstd}As above, but list cumulative PMP{p_end}
{phang2}{cmd:. bmastats models, top(8) cumulative}

{pstd}List models with cumulative PMPs up to at least 0.9{p_end}
{phang2}{cmd:. bmastats models, cumulative(0.9)}

{pstd}List models ranked from 3 to 8 by PMP and the median probability model 
(MPM){p_end}
{phang2}{cmd:. bmastats models, ranks(3/8) mpm}
	
{pstd}Show summary statistics for models that include the two predictors 
{cmd:advance} and {cmd:critical}{p_end}
{phang2}{cmd:. bmastats models, include(advance critical)}

{pstd}As above, but show the variable-inclusion table, which is suppressed by 
default when the number of reported models is greater than 12{p_end}
{phang2}{cmd:. bmastats models, include(advance critical) vartable}

{pstd}List models with PMPs of 0.01 or above and show predictors with PIPs of 
0.11 or above{p_end}
{phang2}{cmd:. bmastats models, pmpcutoff(0.01) pipcutoff(0.11)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bmastats models} stores the following in {cmd:r()}: 

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(k_models)}}number of models{p_end}
{synopt :{cmd:r(k_models_rpt)}}number of reported models{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(pmptype)}}{cmd:analytical} or {cmd:frequency}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(summary)}}model summary matrix{p_end}
{synopt :{cmd:r(rank)}}model ranks{p_end}
{synopt :{cmd:r(varinclmat)}}variable-inclusion matrix{p_end}
{p2colreset}{...}
