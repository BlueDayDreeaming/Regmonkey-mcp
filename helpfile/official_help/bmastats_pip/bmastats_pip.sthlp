{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmastats pip" "dialog bmastats_pip"}{...}
{vieweralsosee "[BMA] bmastats pip" "mansection BMA bmastatspip"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmagraph varmap" "help bmagraph varmap"}{...}
{vieweralsosee "[BMA] bmastats" "help bmastats"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmastats_pip##syntax"}{...}
{viewerjumpto "Menu" "bmastats_pip##menu"}{...}
{viewerjumpto "Description" "bmastats_pip##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmastats_pip##linkspdf"}{...}
{viewerjumpto "Options" "bmastats_pip##options"}{...}
{viewerjumpto "Examples" "bmastats_pip##examples"}{...}
{viewerjumpto "Stored results" "bmastats_pip##results"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[BMA] bmastats pip} {hline 2}}Posterior inclusion probabilities for predictors after BMA regression{p_end}
{p2col:}({mansection BMA bmastatspip:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmastats} {cmd:pip}
[{varlist}] [{cmd:,} {help bmastats_pip##pipopts:{it:options}}]

{marker pipopts}{...}
{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt inputord:er}}display results in a variable input order; default is descending order of PIP{p_end}
{synopt :{opt cut:off(#)}}suppress predictors with PIP less than {it:#}; default is {it:#} = 0.01{p_end}
{synopt :{help bmastats_pip##display_options:{it:display_options}}}control spacing, line width, and base and empty cells{p_end}

{synopt :{opt all}}show PIP for all predictors{p_end}
{synopt :[{ul:{cmd:no}}]{opt tab:le}}display or suppress table output{p_end}
{synoptline}
{p 4 6 2}
{it:varlist} may contain factor variables; see {help fvvarlist}.{p_end}
{p 4 6 2}
{opt collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}
{opt all}, {opt table}, and {opt notable} do not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Posterior inclusion probabilities}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmastats pip} reports posterior inclusion probabilities (PIPs) and
grouping information for predictors specified with the {helpb bmaregress}
command.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmastatspipQuickstart:Quick start}

        {mansection BMA bmastatspipRemarksandexamples:Remarks and examples}

        {mansection BMA bmastatspipMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:inputorder} specifies that the results be displayed in the same order the
predictors are specified in {varlist} or, if {it:varlist} is not specified,
with {cmd:bmaregress}.  By default, the results are displayed in the descending
order of PIP of predictors.

{phang}
{opt cutoff(#)} specifies that predictors with PIP less than
{it:#} not be shown.  The default is {cmd:cutoff(0.01)}.  This option is
useful when there are many predictors with small PIPs.

INCLUDE help bayesmh_displayoptsdes

{pstd}
The following options are available with {cmd:bmastats pip} but are not shown
in the dialog box:

{phang}
{cmd:all} shows PIPs and grouping information for all predictors or for
all predictors in {varlist} if specified with {cmd:bmastats pip}.  {cmd:all}
is equivalent to {cmd:cutoff(0)}.

{phang}
{cmd:table} and {cmd:notable} display or suppress the table output.  The table
is shown by default.  This option is useful with many predictors when you wish
to see only the number of reported predictors in the header.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. bmaregress price i.foreign##i.rep78 headroom-gear_ratio, rseed(18)}

{pstd}Show predictors with PIP of 0.01 or above, ordered by highest to lowest 
PIP{p_end}
{phang2}{cmd:. bmastats pip}

{pstd}Show predictors with PIP of 0.2 or above{p_end}
{phang2}{cmd:. bmastats pip, cutoff(0.2)}

{pstd}Show PIPs for predictors {cmd:i.rep78} and {cmd:weight}{p_end}
{phang2}{cmd:. bmastats pip i.rep78 weight}
	

{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bmastats pip} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(N)}}number of observations{p_end}
{synopt :{cmd:r(p)}}number of predictors{p_end}
{synopt :{cmd:r(p_groups)}}number of groups of predictors{p_end}
{synopt :{cmd:r(p_always)}}number of predictors always in the model{p_end}
{synopt :{cmd:r(p_rpt)}}number of reported predictors{p_end}
{synopt :{cmd:r(k_models)}}number of models{p_end}
{synopt :{cmd:r(msize_mean)}}posterior mean model size{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(varnames)}}specified variables{p_end}
{synopt :{cmd:r(pmptype)}}{cmd:analytical} or {cmd:frequency}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(summary)}}PIP and group summary{p_end}
{p2colreset}{...}
