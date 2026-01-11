{smcl}
{* *! version 1.0.0  29mar2021}{...}
{viewerdialog "bayes: xtologit" "dialog bayes_xtologit"}{...}
{vieweralsosee "[BAYES] bayes: xtologit" "mansection BAYES bayesxtologit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[XT] xtologit" "help xtologit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_xtologit##syntax"}{...}
{viewerjumpto "Menu" "bayes_xtologit##menu"}{...}
{viewerjumpto "Description" "bayes_xtologit##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_xtologit##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_xtologit##examples"}{...}
{viewerjumpto "Stored results" "bayes_xtologit##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayes: xtologit} {hline 2}}Bayesian random-effects ordered logistic model{p_end}
{p2col:}({mansection BAYES bayesxtologit:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes} [{cmd:,} {it:bayesopts}] {cmd::} {opt xtologit}
{depvar} [{indepvars}]
{ifin}
[{it:{help bayes_xtologit##weight:weight}}]
[{cmd:,} {it:options}]

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opth off:set(varname)}}include {it:varname} in model with coefficient
constrained to 1{p_end}

{syntab:Reporting}
{synopt :{opt or}}report odds ratios{p_end}
{synopt :{it:{help xtologit##display_options:display_options}}}control
INCLUDE help shortdes-displayoptbayes

{synopt :{opt l:evel(#)}}set credible level; default is {cmd:level(95)}{p_end}
{synoptline}
{p 4 6 2}
A panel variable must be specified; see {manhelp xtset XT}.{p_end}
INCLUDE help fvvarlist
{p 4 6 2}
{it:depvar} and {it:indepvars} may contain
time-series operators; see {help tsvarlist}.{p_end}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s are allowed; see {help weight}.{p_end}
{p 4 6 2}
{cmd:bayes:} {cmd:xtologit,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:xtologit}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help xtologit##options:{it:Options}} in {manhelp xtologit XT}.{p_end}

{marker bayesopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:bayesopts}
{synoptline}
{marker options_priors}{...}
{syntab:{help bayes##priors_options:Priors}}
{p2coldent:* {opt normalpr:ior(#)}}specify standard deviation of default normal
priors for regression coefficients; default is {cmd:normalprior(100)}{p_end}
{p2coldent:* {opt igammapr:ior(# #)}}specify shape and scale of default
inverse-gamma prior for variance components; default is {cmd:igammaprior(0.01 0.01)}{p_end}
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
{p2coldent:* {cmd:or}}report odds ratios{p_end}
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
cutpoints {cmd:{c -(}cut1{c )-}}, {cmd:{c -(}cut2{c )-}}, and so on,
random effects {cmd:{c -(}U[}{it:panelvar}{cmd:]{c )-}} or simply
{cmd:{c -(}U{c )-}}, and random-effects variance {cmd:{c -(}var_U{c )-}}.
Use the {cmd:dryrun} option to see the definitions
of model parameters prior to estimation.{p_end}
{p 4 6 2}Flat priors, {cmd:flat}, are used by default for cutpoints.{p_end}
{p 4 6 2}For a detailed description of {it:bayesopts}, see
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Longitudinal/panel data > Ordinal outcomes > Bayesian regression > Ordered logistic regression}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: xtologit} fits a Bayesian panel-data random-effects ordered
logistic model to an ordinal outcome;
see {manhelp bayes BAYES} and {manhelp xtologit XT:xtologit} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesxtologitQuickstart:Quick start}

        {mansection BAYES bayesxtologitRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesxtologitMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:. webuse tvsfpors}{p_end}
{phang2}{cmd:. xtset school}

{pstd}
Bayesian random-effects ordered logistic model, using a smaller MCMC sample
size of 1,000 and a random-number seed for reproducibility{p_end}
{phang2}{cmd:. bayes, mcmcsize(1000) rseed(17): xtologit thk prethk tv}

{pstd}
Use an exponential prior with scale of 1 for regression coefficients{p_end}
{phang2}{cmd:. bayes, prior({thk:}, exp(1)) mcmcsize(1000) rseed(17):}
        {cmd:xtologit thk prethk tv}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
In addition, {cmd:bayes: xtologit} also stores the following results:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:e(ivar)}}variable denoting groups{p_end}
{synopt:{cmd:e(redistrib)}}distribution of random effects{p_end}
{p2colreset}{...}
