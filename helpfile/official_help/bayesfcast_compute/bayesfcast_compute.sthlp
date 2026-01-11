{smcl}
{* *! version 1.0.0  08apr2021}{...}
{viewerdialog "bayesfcast compute" "dialog bayesfcast_compute"}{...}
{vieweralsosee "[BAYES] bayesfcast compute" "mansection BAYES bayesfcastcompute"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] fcast compute" "help fcast compute"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayesfcast graph" "help bayesfcast graph"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: var" "help bayes var"}{...}
{viewerjumpto "Syntax" "bayesfcast_compute##syntax"}{...}
{viewerjumpto "Menu" "bayesfcast_compute##menu"}{...}
{viewerjumpto "Description" "bayesfcast_compute##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesfcast_compute##linkspdf"}{...}
{viewerjumpto "Options" "bayesfcast_compute##options"}{...}
{viewerjumpto "Examples" "bayesfcast_compute##examples"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[BAYES] bayesfcast compute} {hline 2}}Compute Bayesian dynamic
forecasts{p_end}
{p2col:}({mansection BAYES bayesfcastcompute:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayesfcast} 
{opt c:ompute}
{it:prefix}
[{cmd:,} {it:options}]

{phang}
{it:prefix} is the prefix appended to the names of the dependent variables to
create the names of the variables holding the dynamic forecasts.

{marker opt_table}{...}
{synoptset 31}{...}
{synopthdr}
{synoptline}
{synopt :{opt st:ep(#)}}set {it:#} periods to forecast; default is {cmd:step(1)}{p_end}
{synopt :{opt d:ynamic(time_constant)}}begin dynamic forecasts at {it:time_constant}{p_end}
{synopt :{opt est:imate(estname)}}use previously stored results {it:estname}; default is to use active results{p_end}
{synopt :{opt replace}}replace existing forecast variables that have the same prefix{p_end}
{synopt :{opt cl:evel(#)}}set credible interval level; default is {cmd:clevel(95)}{p_end}
{synopt :{opt hpd}}save HPD credible intervals instead of the default equal-tailed credible intervals{p_end}
{synopt :{opt median}}save posterior medians instead of default posterior means and standard deviations{p_end}
{synopt :{opt mcmcsav:ing}{cmd:(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save simulation results to {it:filename}{cmd:.dta}{p_end}
{synopt :{opt mcmcsav:ing}}save simulation results to {it:prefix}{cmd:_mcmc.dta}{p_end}
{synopt :{opt rseed(#)}}random-number seed{p_end}
{synoptline}
{p 4 6 2}
{cmd:bayesfcast} {cmd:compute} can be used only after {cmd:bayes: var}.{p_end}
{p 4 6 2}
You must {cmd:tsset} your data before using {cmd:bayesfcast} {cmd:compute}; see {helpb tsset:[TS] tsset}.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Multivariate time series > Bayesian models > VAR forecasts > Compute forecasts (required for graph)}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayesfcast compute} produces Bayesian dynamic forecasts of the
dependent variables in a model previously fit by {cmd:bayes: var}.  It
creates new variables for prediction results and, if necessary, extends
the time frame of the dataset to contain the prediction horizon.
Prediction results can be posterior means or medians, posterior standard
deviations, and credible intervals.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesfcastcomputeQuickstart:Quick start}

        {mansection BAYES bayesfcastcomputeRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesfcastcomputeMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt step(#)}, {opt dynamic(time_constant)}, {opt estimate(estname)},
and {opt replace}; see {manhelp fcast_compute TS:fcast compute}.

INCLUDE help bayesmh_credintoptsdes

{phang}
{opt median} calculates and saves posterior medians instead of the
posterior means and standard deviations.

{phang}
{cmd:mcmcsaving(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves simulation
results in {it:filename}{cmd:.dta}.  The {cmd:replace} option specifies
to overwrite {it:filename}{cmd:.dta} if it exists. If the {cmd:mcmcsaving()}
option is not specified, simulation results are not saved.

{marker simulation_dataset}{...}
{pmore}
The saved dataset has the following structure. Variable {cmd:_chain} records
chain identifiers. Variable {cmd:_index} records iteration numbers.
{cmd:bayesfcast} saves only states (sets of values) that are different from
one iteration to another and the frequency of each state in variable
{cmd:_frequency}.  As such, {cmd:_index} may not necessarily contain
consecutive integers. Remember to use {cmd:_frequency} as a frequency weight
if you need to obtain any summaries of this dataset.  Values for each
forecasted outcome are saved in a separate variable in the dataset.  The
variable corresponding to outcome {it:y} and time period {it:t} is named as
{cmd:y_t}.

{phang}
{cmd:mcmcsaving} saves the simulation results in {it:prefix}{cmd:_mcmc.dta}.

{phang}
{opt rseed(#)} sets the random-number seed.  This option can be used to
reproduce results.  With one chain, {opt rseed(#)} is equivalent to typing
{cmd:set seed} {it:#} prior to calling the {cmd:bayes} prefix; see
{manhelp set_seed R:set seed}.  With multiple
chains, you should use {cmd:rseed()} for reproducibility; see
{mansection BAYES bayesmhRemarksandexamplesReproducingresults:{it:Reproducing results}}
in {manhelp bayesmh BAYES}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}

{pstd}Fit a Bayesian VAR model to the specified time period{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var inflation ogap}
        {cmd:fedfunds if date<=tq(2005q1)}

{pstd}Compute the default one-step dynamic predictions, saving them with
{cmd:f_} prefix to current dataset{p_end}
{phang2}{cmd:. bayesfcast compute f_,}

{pstd}As above, but computing posterior medians instead of posterior means
and 80% equal-tailed  credible intervals{p_end}
{phang2}{cmd:. bayesfcast compute f_, median clevel(80)}

{pstd}Compute 12-step dynamic predictions and save
simulation results in {cmd:fcastmcmc} dataset{p_end}
{phang2}{cmd:. bayesfcast compute f_, step(12) mcmcsaving(fcastmcmc)}
{p_end}
