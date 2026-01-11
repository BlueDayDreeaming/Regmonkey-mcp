{smcl}
{* *! version 1.0.0  08apr2021}{...}
{viewerdialog "bayes: dsge" "dialog bayes_dsge"}{...}
{vieweralsosee "[BAYES] bayes: dsge" "mansection BAYES bayesdsge"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: dsge postestimation" "help bayes dsge postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[DSGE] dsge" "help dsge"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_dsge##syntax"}{...}
{viewerjumpto "Menu" "bayes_dsge##menu"}{...}
{viewerjumpto "Description" "bayes_dsge##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_dsge##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_dsge##examples"}{...}
{viewerjumpto "Stored results" "bayes_dsge##results"}{...}
{p2colset 1 24 26 2}{...}
{p2col:{bf:[BAYES] bayes: dsge} {hline 2}}Bayesian linear dynamic stochastic
general equilibrium models{p_end}
{p2col:}({mansection BAYES bayesdsge:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes,}
{cmd:prior(}{it:{help bayesmh##priorspec:userparams}}{cmd:,}...{cmd:)}
[{it:bayesopts}] {cmd::} {opt dsge}
{it:{help dsge##eqlist:eqlist}}
{ifin}
[{cmd:,} {it:options}]

{synoptset 23 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Advanced}
{synopt :{opt lintolerance(#)}}set tolerance used for linearity check; seldom
used{p_end}

{synopt :{opt l:evel(#)}}set credible level; default is {cmd:level(95)}{p_end}
{synopt :{opt noid:encheck}}do not check for parameter identification;
implied{p_end}
{synopt :{opt solve}}return model solution at initial values; implied{p_end}
{synoptline}
{p 4 6 2}
{cmd:bayes:} {cmd:dsge,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:dsge}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help dsge##options:{it:Options}} in {manhelp dsge DSGE}.{p_end}
{p 4 6 2}
Options {cmd:level()}, {cmd:noidencheck}, and {cmd:stable} do not appear on
the dialog box.

{marker bayesopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:bayesopts}
{synoptline}
{marker options_priors}{...}
{syntab:{help bayes##priors_options:Priors}}
{p2coldent:* {opt igammapr:ior(# #)}}specify shape and scale of default
inverse-gamma prior for standard deviations of shocks; default is {cmd:igammaprior(0.01 0.01)}{p_end}
{* INCLUDE help bayesmh_prioropts*}
{synopt :{opth prior:(bayesmh##priorspec:priorspec)}}prior
for model parameters; this option may be repeated and is required
for all user-defined parameters {it:userparams}{p_end}
{synopt :{opt dryrun}}show model summary without estimation{p_end}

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

{marker options_reporting}{...}
  {syntab:{help bayes##reporting_options:Reporting}}
INCLUDE help bayesdsge_reportopts

{marker options_advanced}{...}
  {syntab:{help bayes##advanced_options:Advanced}}
INCLUDE help bayesmh_advancedopts
{synoptline}
{p 4 6 2}* Starred options are specific to the {cmd:bayes} prefix; other
options are common between {cmd:bayes} and {helpb bayesmh}.{p_end}
{p 4 6 2}{helpb bayesmh##priorspec:{it:priorspec}} and
{helpb bayesmh##paramref:{it:paramref}} are defined in {manhelp bayesmh BAYES}.
{p_end}
{p 4 6 2}{it:paramref} may contain factor variables; see {help fvvarlist}.
{p_end}
{p 4 6 2}{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}See {manhelp bayesian_postestimation BAYES:Bayesian postestimation} for
features available after estimation.{p_end}
{p2colreset}{...}
{p 4 6 2}Model parameters are user-defined parameters {it:userparams}
and standard deviations of shocks 
{cmd:{c -(}sd(e.}{it:exogstate}{cmd:){c )-}}.
Use the {cmd:dryrun} option to see the definitions
of model parameters prior to estimation.{p_end}
{p 4 6 2}For a detailed description of {it:bayesopts}, see
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.{p_end}
{p 4 6 2}{cmd:nomleinitial} is assumed.  Default parameter values are set to
means of priors.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Multivariate time series > Bayesian models > Linear DSGE models}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: dsge} fits a Bayesian linear dynamic stochastic general
equilibrium model to continuous multivariate time series;
see {manhelp bayes BAYES} and {manhelp dsge DSGE:dsge} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesdsgeQuickstart:Quick start}

        {mansection BAYES bayesdsgeRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesdsgeMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:. webuse usmacro2}

{pstd}
Fit a linear Bayesian DSGE model using a default inverse-gamma prior for
the shock standard deviation and a uniform on (0,1) prior for parameter
{cmd:{rho}}{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1)): dsge (y=z)}
         {cmd:(F.z={rho}*z, state)}

{pstd}
As above, but with a burn-in of 5,000 iterations and a sample size of
20,000 MCMC iterations{p_end}
{phang2}{cmd:. bayes, mcmcsize(20000) burnin(5000)}
        {cmd:prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}

{pstd}
As above, but saving the results to {cmd:dsgemodel.dta} and using a
random-number seed for reproducibility{p_end}
{phang2}{cmd:. bayes, saving(dsgemodel) rseed(17)}
        {cmd:prior({rho}, uniform(0,1)): dsge (y=z) (F.z={rho}*z, state)}

{pstd}
Fit a linear Bayesian DSGE model with two parameters {cmd:{rho}} and
{cmd:{sigma}}, and use a uniform prior for parameter {cmd:{rho}} and
a beta prior for parameter {cmd:{sigma}}{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1))}
       {cmd:prior({sigma}, beta(3,7)): dsge (c = f.c - {sigma}*r)}
       {cmd:(f.r = {rho}*r, state)}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
Also see {help dsge##results:{it:Stored results}} in {manhelp dsge DSGE}.
{p_end}
