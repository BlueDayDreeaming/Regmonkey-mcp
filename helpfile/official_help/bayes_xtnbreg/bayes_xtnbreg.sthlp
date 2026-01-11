{smcl}
{* *! version 1.0.0  29mar2021}{...}
{viewerdialog "bayes: xtnbreg" "dialog bayes_xtnbreg"}{...}
{vieweralsosee "[BAYES] bayes: xtnbreg" "mansection BAYES bayesxtnbreg"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[XT] xtnbreg" "help xtnbreg"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_xtnbreg##syntax"}{...}
{viewerjumpto "Menu" "bayes_xtnbreg##menu"}{...}
{viewerjumpto "Description" "bayes_xtnbreg##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_xtnbreg##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_xtnbreg##examples"}{...}
{viewerjumpto "Stored results" "bayes_xtnbreg##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[BAYES] bayes: xtnbreg} {hline 2}}Bayesian random-effects negative
binomial model{p_end}
{p2col:}({mansection BAYES bayesxtnbreg:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes} [{cmd:,} {it:bayesopts}] {cmd::} {opt xtnbreg}
{depvar} [{indepvars}]
{ifin}
[{cmd:,} {it:options}]

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opt nocons:tant}}suppress constant term{p_end}
{synopt :{opth exp:osure(varname:varname_e)}}include ln({it:varname_e}) in
model with coefficient constrained to 1{p_end}
{synopt :{opth off:set(varname:varname_o)}}include {it:varname_o} in model
with coefficient constrained to 1{p_end}

{syntab:Reporting}
{synopt :{opt ir:r}}report incidence-rate ratios{p_end}
{synopt :{it:{help xtnbreg##display_options:display_options}}}control
INCLUDE help shortdes-displayoptbayes

{synopt :{opt l:evel(#)}}set credible level; default is {cmd:level(95)}{p_end}
{synoptline}
{p 4 6 2}
A panel variable must be specified; see {manhelp xtset XT}.{p_end}
INCLUDE help fvvarlist
{p 4 6 2}
{it:depvar}, {it:indepvars}, {it:varname_e}, and {it:varname_o} may contain
time-series operators; see {help tsvarlist}.{p_end}
{p 4 6 2}
{cmd:bayes:} {cmd:xtnbreg,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:xtnbreg}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help xtnbreg##options_re:{it:Options for RE/FE models}} in
{manhelp xtnbreg XT}.{p_end}

{marker bayesopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:bayesopts}
{synoptline}
{marker options_priors}{...}
{syntab:{help bayes##priors_options:Priors}}
{p2coldent:* {opt normalpr:ior(#)}}specify standard deviation of default normal
priors for regression coefficients; default is {cmd:normalprior(100)}{p_end}
{* INCLUDE help bayesecmd_opts*}{...}
INCLUDE help bayesmh_prioropts

{marker options_simulation}{...}
  {syntab:{help bayes##simulation_options:Simulation}}
INCLUDE help bayesmh_simopts

{marker options_blocking}{...}
  {syntab:{help bayes##blocking_options:Blocking}}
INCLUDE help bayesmh_blockopts

{marker options_initialization}{...}
  {syntab:{help bayes##initialization_options:Initialization}}
INCLUDE help bayesmh_initopts
{p2coldent:* {opt noi:sily}}display output from the estimation command during initialization{p_end}

{marker options_adaptation}{...}
  {syntab:{help bayes##adaptation_options:Adaptation}}
INCLUDE help bayesmh_adaptopts

{marker options_reporting}{...}
  {syntab:{help bayes##reporting_options:Reporting}}
INCLUDE help bayes_clevel_hpd_short
{p2coldent:* {opt ir:r}}report incidence-rate ratios{p_end}
INCLUDE help bayescmdre_reportopts

{marker options_advanced}{...}
  {syntab:{help bayes##advanced_options:Advanced}}
INCLUDE help bayesmh_advancedopts
{synoptline}
{p 4 6 2}* Starred options are specific to the {cmd:bayes} prefix; other
options are common between {cmd:bayes} and {helpb bayesmh}.{p_end}
{p 4 6 2}Options {cmd:prior()} and {cmd:block()} may be repeated.{p_end}
{p 4 6 2}{helpb bayesmh##priorspec:{it:priorspec}} and
{helpb bayesmh##paramref:{it:paramref}} are defined in {manhelp bayesmh BAYES}.
{p_end}
{p 4 6 2}{it:paramref} may contain factor variables; see {help fvvarlist}.
{p_end}
{p 4 6 2}{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}See {manhelp bayesian_postestimation BAYES:Bayesian postestimation} for
features available after estimation.{p_end}
{p2colreset}{...}
{p 4 6 2}Model parameters are regression coefficients
{cmd:{c -(}}{it:depvar}{cmd::}{it:indepvars}{cmd:{c )-}},
random effects {cmd:{c -(}U[}{it:panelvar}{cmd:]{c )-}} or simply
{cmd:{c -(}U{c )-}}, and shape parameters {cmd:{c -(}r{c )-}} and
{cmd:{c -(}s{c )-}} for the beta prior of {cmd:{c -(}U{c )-}};
also see {mansection BAYES bayesxtpoissonMethodsandformulas:{it:Methods and formulas}}.
Use the {cmd:dryrun} option to see the definitions
of model parameters prior to estimation.{p_end}
{p 4 6 2}For a detailed description of {it:bayesopts}, see
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Longitudinal/panel data > Bayesian regression > Negative binomial regression}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: xtnbreg} fits a Bayesian panel-data random-effects negative
binomial model to a nonnegative count outcome;
see {manhelp bayes BAYES} and {manhelp xtnbreg XT:xtnbreg} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesxtnbregQuickstart:Quick start}

        {mansection BAYES bayesxtnbregRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesxtnbregMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:. webuse airacc}{p_end}
{phang2}{cmd:. xtset airline}

{pstd}
Bayesian random-effects Poisson model with {cmd:airline} as panel variable,
using a smaller MCMC sample size of 5,000 and a random-number seed for
reproducibility{p_end}
{phang2}{cmd:. bayes, mcmcsize(5000) rseed(17): xtnbreg i_cnt inprog}

{pstd}
Report posterior estimates of incidence-rate ratios{p_end}
{phang2}{cmd:. bayes, irr}

{pstd}
Use {cmd:pmiles} as exposure variable and an exponential prior with scale of 1
for the shape hyperparameters of the beta prior for the random effects{p_end}
{phang2}{cmd:. bayes, prior({r s}, exp(1)) mcmcsize(5000) rseed(17):}
        {cmd:xtnbreg i_cnt inprog, exposure(pmiles)}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
In addition, {cmd:bayes: xtnbreg} also stores the following results:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:e(ivar)}}variable denoting groups{p_end}
{synopt:{cmd:e(redistrib)}}distribution of random effects{p_end}
{p2colreset}{...}
