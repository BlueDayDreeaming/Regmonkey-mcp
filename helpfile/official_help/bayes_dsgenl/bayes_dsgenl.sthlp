{smcl}
{* *! version 1.0.0  08apr2021}{...}
{viewerdialog "bayes: dsgenl" "dialog bayes_dsgenl"}{...}
{vieweralsosee "[BAYES] bayes: dsgenl" "mansection BAYES bayesdsgenl"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: dsge postestimation" "help bayes dsge postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[DSGE] dsgenl" "help dsgenl"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_dsgenl##syntax"}{...}
{viewerjumpto "Menu" "bayes_dsgenl##menu"}{...}
{viewerjumpto "Description" "bayes_dsgenl##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_dsgenl##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_dsgenl##examples"}{...}
{viewerjumpto "Stored results" "bayes_dsgenl##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[BAYES] bayes: dsgenl} {hline 2}}Bayesian nonlinear dynamic
stochastic general equilibrium models{p_end}
{p2col:}({mansection BAYES bayesdsgenl:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes,}
{cmd:prior(}{it:{help bayesmh##priorspec:userparams}}{cmd:,}...{cmd:)}
[{it:bayesopts}] {cmd::} {opt dsgenl}
{cmd:(}{it:{help dsgenl##syntax:eqn_list}}{cmd:)}
{ifin}
[{cmd:,} {it:options}]

{synoptset 23 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{p2coldent :* {opt observed(string)}}list observed control variables{p_end}
{synopt :{opt unobserved(string)}}list unobserved control variables{p_end}
{p2coldent :* {opt exostate(string)}}list exogenous state variables{p_end}
{synopt :{opt endostate(string)}}list endogenous state variables{p_end}
{synopt :{opt linearapprox}}take a linear, rather than log-linear,
approximation{p_end}

{synopt :{opt l:evel(#)}}set credible level; default is {cmd:level(95)}{p_end}
{synopt :{opt noid:encheck}}do not check for parameter identification;
implied{p_end}
{synopt :{opt solve}}return model solution at initial values; implied{p_end}
{synoptline}
{p 4 6 2}* {cmd:observed()} and {cmd:exostate()} are required.{p_end}
{p 4 6 2}
{cmd:bayes:} {cmd:dsgenl,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:dsgenl}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help dsgenl##options:{it:Options}} in {manhelp dsgenl DSGE}.{p_end}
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
{bf:Statistics > Multivariate time series > Bayesian models > Nonlinear DSGE models}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: dsgenl} fits a Bayesian nonlinear dynamic stochastic general
equilibrium (DSGE) model to continuous multivariate time series;
see {manhelp bayes BAYES} and {manhelp dsgenl DSGE:dsgenl} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesdsgenlQuickstart:Quick start}

        {mansection BAYES bayesdsgenlRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesdsgenlMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro2}

{pstd}Fit a nonlinear Bayesian DSGE model using a default inverse-gamma prior 
for the standard deviation of shocks, a uniform on (0,1) prior for
parameter {cmd:{rho}}, and beta prior with shape and scale of 10 for
parameter {cmd:{alpha}}{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1))}
   {cmd:prior({alpha}, beta(10,10)): dsgenl (y=z^({alpha}))}
   {cmd:(ln(f.z)={rho}*ln(z)), exostate(z) observed(y)}

{pstd}As above, but with a burn-in period of 5,000 iterations, an
MCMC sample size of 20,000 iterations, a random-number seed for
reproducibility, and showing dots{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1)) prior({alpha}, beta(10,10))}
   {cmd:mcmcsize(20000) burnin(5000) rseed(17) dots: dsgenl (y=z^({alpha}))}
   {cmd:(ln(f.z)={rho}*ln(z)), exostate(z) observed(y)}

{pstd}Save MCMC simulation results{p_end}
{phang2}{cmd:. bayes, saving(mcmcdsge)}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
Also see {help dsgenl##results:{it:Stored results}} in {manhelp dsgenl DSGE}.
{p_end}
