{smcl}
{* *! version 1.0.2  12apr2021}{...}
{viewerdialog "bayes: ziologit" "dialog bayes_ziologit"}{...}
{vieweralsosee "[BAYES] bayes: ziologit" "mansection BAYES bayesziologit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[R] ziologit" "help ziologit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_ziologit##syntax"}{...}
{viewerjumpto "Menu" "bayes_ziologit##menu"}{...}
{viewerjumpto "Description" "bayes_ziologit##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_ziologit##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_ziologit##examples"}{...}
{viewerjumpto "Stored results" "bayes_ziologit##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[BAYES] bayes: ziologit} {hline 2}}Bayesian zero-inflated
ordered logit regression{p_end}
{p2col:}({mansection BAYES bayesziologit:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes} [{cmd:,} {it:bayesopts}] {cmd::} {opt ziologit}
{depvar} [{indepvars}]
{ifin}
[{it:{help bayes_ziologit##weight:weight}}]{cmd:,}
{opt inf:late}{cmd:(}{varlist}[{cmd:,} {opt nocons:tant} {opth off:set(varname)}]|{cmd:_cons)}
[{it:options}]

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{p2coldent :* {opt inf:late()}}inflation equation that determines excess zero values{p_end}
{synopt :{opth off:set(varname)}}include {it:varname} in model with coefficient constrained to 1{p_end}

{syntab:Reporting}
{synopt :{opt or}}report odds ratios{p_end}
{synopt :{it:{help ziologit##display_options:display_options}}}control
INCLUDE help shortdes-displayoptbayes

{synopt :{opt l:evel(#)}}set credible level; default is {cmd:level(95)}{p_end}
{synoptline}
{p 4 6 2}
* {opt inf:late}{cmd:(}{it:varlist}[{cmd:,} {opt nocons:tant} {opt off:set(varname)}]|{cmd:_cons)}
is required.{p_end}
INCLUDE help fvvarlist2
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s are allowed; see {help weight}.{p_end}
{p 4 6 2}
{cmd:bayes:} {cmd:ziologit,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:ziologit}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help ziologit##options:{it:Options}} in {manhelp ziologit R}.{p_end}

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
{p2coldent:* {opt blocksize(#)}}maximum block size; default is {cmd:blocksize(50)}{p_end}
INCLUDE help bayesmh_blockopts
{p2coldent:* {opt noblock:ing}}do not block parameters by default{p_end}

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
INCLUDE help bayesecmd_reportopts_special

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
INCLUDE help com_prefix
{p 4 6 2}See {manhelp bayesian_postestimation BAYES:Bayesian postestimation} for
features available after estimation.{p_end}
{p2colreset}{...}
{p 4 6 2}Model parameters are regression coefficients
{cmd:{c -(}}{it:depvar}{cmd::}{it:indepvars}{cmd:{c )-}}
for the main regression and
{cmd:{c -(}inflate:}{it:varlist}{cmd:{c )-}}
for the inflation equation and cutpoints
{cmd:{c -(}cut1{c )-}},
{cmd:{c -(}cut2{c )-}}, and so on.
Use the {cmd:dryrun} option to see the definitions
of model parameters prior to estimation.{p_end}
{p 4 6 2}Flat priors, {cmd:flat}, are used by default for cutpoints.{p_end}
{p 4 6 2}For a detailed description of {it:bayesopts}, see
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Ordinal outcomes > Bayesian regression > Zero-inflated ordered logit regression}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: ziologit} fits a Bayesian zero-inflated ordered logit regression
to an ordinal outcome with a high fraction of zeros;
see {manhelp bayes BAYES} and {manhelp ziologit R:ziologit} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesziologitQuickstart:Quick start}

        {mansection BAYES bayesziologitRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesziologitMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:. webuse tobacco}{p_end}
{phang2}{cmd:. set seed 12345}{p_end}
{phang2}{cmd:. sample 10}{p_end}

{pstd}
Fit Bayesian zero-inflated ordered logit regression using default priors{p_end}
{phang2}{cmd:. bayes: ziologit tobacco educ, inflate(educ parent)}

{pstd}
Check efficiencies of all model parameters{p_end}
{phang2}{cmd:. bayesstats ess}

{pstd}
Increase the burn-in period to 5,000 from the default of 2,500 and use 
informative normal prior, with zero mean and variance of 10, for 
cutpoints{p_end}
{phang2}{cmd:. bayes, burnin(5000) prior({cut1 cut2 cut3}, normal(0,10)): ziologit tobacco educ, inflate(educ parent)}

{pstd}
Same as above, but also specify random-number seed for reproducibility{p_end}
{phang2}{cmd:. bayes, burnin(5000) prior({cut1 cut2 cut3}, normal(0,10)) rseed(123): ziologit tobacco educ, inflate(educ parent)}

{pstd}
Fit Bayesian ordered logit regression using uniform priors for the regression 
coefficients in the inflation equation and normal priors for cutpoints{p_end}
{phang2}{cmd:. bayes, prior({inflate:educ parent  _cons}, uniform(-5,5))}{p_end}
            {cmd:prior({cut1 cut2 cut3}, normal(0,10)):}
            {cmd:ziologit tobacco educ, inflate(educ parent)}

{pstd}
Same as above, but use a shortcut notation to refer to the regression 
coefficients in the inflation equation. Odds-ratio are reported.{p_end}
{phang2}{cmd:. bayes, prior({inflate:}, uniform(-5,5))}{p_end}
            {cmd:prior({cut1 cut2 cut3}, normal(0,10)):}
            {cmd:ziologit tobacco educ, inflate(educ parent) or}

{pstd}
As above, but also use the same uniform prior for the regression coefficient
in the main equation{p_end}
{phang2}{cmd:. bayes, prior({inflate:}, uniform(-5,5))}{p_end}
            {cmd:prior({tobacco:}, uniform(-5,5))}
            {cmd:prior({cut1 cut2 cut3}, normal(0,10)):}
            {cmd:ziologit tobacco educ, inflate(educ parent)}

{pstd}
Report odds ratios{p_end}
{phang2}{cmd:. bayes, or}

{pstd}
Save MCMC results on replay{p_end}
{phang2}{cmd:. bayes, saving(mymcmc)}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
{p_end}
