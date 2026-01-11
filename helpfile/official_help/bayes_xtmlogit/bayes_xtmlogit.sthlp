{smcl}
{* *! version 1.0.0  14apr2021}{...}
{viewerdialog "bayes: xtmlogit" "dialog bayes_xtmlogit"}{...}
{vieweralsosee "[BAYES] bayes: xtmlogit" "mansection BAYES bayesxtmlogit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[XT] xtmlogit" "help xtmlogit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_xtmlogit##syntax"}{...}
{viewerjumpto "Menu" "bayes_xtmlogit##menu"}{...}
{viewerjumpto "Description" "bayes_xtmlogit##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_xtmlogit##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_xtmlogit##examples"}{...}
{viewerjumpto "Stored results" "bayes_xtmlogit##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayes: xtmlogit} {hline 2}}Bayesian random-effects multinomial logit model{p_end}
{p2col:}({mansection BAYES bayesxtmlogit:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes} [{cmd:,} {it:bayesopts}] {cmd::} {opt xtmlogit}
{depvar} [{indepvars}]
{ifin}
[{it:{help bayes_xtmlogit##weight:weight}}]
[{cmd:,} {it:options}]

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opt nocons:tant}}suppress constant term{p_end}
{synopt :{opt b:aseoutcome(#)}}value of {it:depvar} that will be the base outcome; default is the last outcome level{p_end}
{synopt :{opth cov:ariance(xtmlogit##vartype:vartype)}}variance-covariance structure of the random effects; default is {cmd:covariance(independent)}{p_end}

{syntab:Reporting}
{synopt :{opt rr:r}}report relative-risk ratios{p_end}
{synopt :{it:{help xtmlogit##display_options:display_options}}}control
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
{cmd:bayes:} {cmd:xtmlogit,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:xtmlogit}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help xtmlogit##options_re:{it:Options}} in {manhelp xtmlogit XT}.{p_end}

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
{p2coldent:* {cmdab:iwishartpr:ior(}{help bayes##iwishartpriorspec:{it:#} [...]}{cmd:)}}specify degrees of freedom and, optionally, scale matrix of
default inverse-Wishart prior for unstructured random-effects
covariance{p_end}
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
{p2coldent:* {cmd:rrr}}report relative-risk ratios{p_end}
INCLUDE help bayescmdre_reportopts

{marker options_advanced}{...}
  {syntab:{help bayes##advanced_options:Advanced}}
INCLUDE help bayesmh_advancedopts
{synoptline}
{p 4 6 2}* Starred options are specific to the {cmd:bayes} prefix; other
options are common between {cmd:bayes} and {helpb bayesmh}.{p_end}
{p 4 6 2}The full specification of {cmd:iwishartprior()} is
{cmdab:iwishartpr:ior(}{help bayes##iwishartpriorspec:{it:#} [{it:matname}] [{bf:,} {bf:{ul:relev}el(}{it:levelvar}{bf:)}]}{cmd:)}.
{p_end}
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
{cmd:{c -(}}{it:outcome1}{cmd::}{it:indepvars}{cmd:{c )-}},
{cmd:{c -(}}{it:outcome2}{cmd::}{it:indepvars}{cmd:{c )-}}, and so on,
where {it:outcome#}'s are the values of the dependent variable or the value
labels of the dependent variable if they exist,
random effects {cmd:{c -(}U}{it:#}{cmd:[}{it:panelvar}{cmd:]{c )-}} or simply
{cmd:{c -(}U}{it:#}{cmd:{c )-}}, and random-effects variance
{cmd:{c -(}var_U}{it:#}{cmd:{c )-}} or, if random effects are correlated,
covariance {cmd:{c -(}U:Sigma,m{c )-}}; see
{mansection BAYES bayesxtmlogitMethodsandformulas:{it:Methods and formulas}}
for a full list of parameters.
Use the {cmd:dryrun} option to see the definitions
of model parameters prior to estimation.{p_end}
{p 4 6 2}For a detailed description of {it:bayesopts}, see
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Longitudinal/panel data > Categorical outcomes > Bayesian regression > Multinomial logistic regression}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: xtmlogit} fits a Bayesian panel-data random-effects multinomial
logit model to categorical outcomes;
see {manhelp bayes BAYES} and {manhelp xtmlogit XT:xtmlogit} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesxtmlogitQuickstart:Quick start}

        {mansection BAYES bayesxtmlogitRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesxtmlogitMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:. webuse estatus}{p_end}
{phang2}{cmd:. xtset id}

{pstd}
Bayesian random-effects multinomial logit model with {cmd:id} as panel
variable, using a smaller MCMC sample size of 2,500 and a random-number seed
for reproducibility{p_end}
{phang2}{cmd:. bayes, mcmcsize(2500) rseed(17): xtmlogit estatus age i.hhsigno}

{pstd}
Report posterior estimates of relative-risk ratios{p_end}
{phang2}{cmd:. bayes, rrr}

{pstd}
Use the first level of {bf:estatus} as base outcome and assume an
unstructured covariance for the random effects{p_end}
{phang2}{cmd:. bayes, mcmcsize(2500) rseed(17): xtmlogit estatus age}
       {cmd:i.hhsigno, baseoutcome(1) covariance(unstructured)}

{pstd}
Use an inverse-Wishart prior with 100 degrees of freedom
for the covariance matrix of the random effects{p_end}
{phang2}{cmd:. bayes, iwishartprior(100) mcmcsize(2500) rseed(17):}
        {cmd:xtmlogit estatus age i.hhsigno, baseoutcome(1)}
	{cmd:covariance(unstructured)}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
In addition, {cmd:bayes: xtmlogit} also stores the following results:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:e(ivar)}}variable denoting groups{p_end}
{synopt:{cmd:e(baseoutcome)}}base outcome{p_end}
{synopt:{cmd:e(redistrib)}}distribution of random effects{p_end}
{synopt:{cmd:e(covariance)}}random-effects covariance structure{p_end}
{p2colreset}{...}
