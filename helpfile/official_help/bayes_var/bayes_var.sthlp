{smcl}
{* *! version 1.0.7  15apr2021}{...}
{viewerdialog "bayes: var" "dialog bayes_var"}{...}
{vieweralsosee "[BAYES] bayes: var" "mansection BAYES bayesvar"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: var postestimation" "help bayes var postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes" "help bayes"}{...}
{vieweralsosee "[TS] var" "help var"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian_commands"}{...}
{vieweralsosee "[BAYES] Bayesian estimation" "help bayesian_estimation"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Syntax" "bayes_var##syntax"}{...}
{viewerjumpto "Menu" "bayes_var##menu"}{...}
{viewerjumpto "Description" "bayes_var##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_var##linkspdf"}{...}
{viewerjumpto "Options" "bayes_var##options"}{...}
{viewerjumpto "Examples" "bayes_var##examples"}{...}
{viewerjumpto "Stored results" "bayes_var##results"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[BAYES] bayes: var} {hline 2}}Bayesian vector autoregressive models{p_end}
{p2col:}({mansection BAYES bayesvar:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayes} [{cmd:,} {it:bayesopts}] {cmd::} {opt var}
{depvarlist}
{ifin}
[{cmd:,} {it:options}]

{synoptset 33 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opt nocons:tant}}suppress constant term{p_end}
{synopt :{opth lags(numlist)}}specify a list of lags for the VAR{p_end}
{synopt :{opth exog(varlist)}}specify exogenous variables{p_end}

{synopt :{opt l:evel(#)}}set credible level; default is {cmd:level(95)}{p_end}
{synoptline}
{p 4 6 2}
You must {cmd:tsset} your data before using {cmd:bayes: var}; see 
{helpb tsset:[TS] tsset}.{p_end}
{p 4 6 2}
{it:depvarlist} and {it:varlist} may contain time-series operators; see
{help tsvarlist}.{p_end}
{p 4 6 2}
{cmd:bayes:} {cmd:var,} {cmd:level()} is equivalent to 
{cmd:bayes,} {cmd:clevel():} {cmd:var}.{p_end}
{p 4 6 2}For a detailed description of {it:options}, see
{help var##options:{it:Options}} in {manhelp var TS}.{p_end}

{marker bayesopts}{...}
{synopthdr:bayesopts}
{synoptline}
{marker options_priors}{...}
{syntab:{help bayes##priors_options:Priors}}
{p2coldent:* {opt minnconj:prior}[{cmd:(}{help bayes_var##conjopts:{it:conjopts}}{cmd:)}]}conjugate Minnesota prior for VAR coefficients and error covariance; the default{p_end}
{p2coldent:* {opt minnfix:edcovprior}[{cmd:(}{help bayes_var##fixcovopts:{it:fixcovopts}}{cmd:)}]}original Minnesota prior with fixed error covariance{p_end}
{p2coldent:* {opt minniwish:prior}[{cmd:(}{help bayes var##iwishopts:{it:iwishopts}}{cmd:)}]}Minnesota prior with inverse-Wishart prior for error covariance{p_end}
{p2coldent:* {opt minnjeff:prior}[{cmd:(}{help bayes_var##jeffopts:{it:jeffopts}}{cmd:)}]}Minnesota prior with multivariate Jeffreys 
prior for error covariance{p_end}
{synopt :{opt dryrun}}show model summary without estimation{p_end}

{marker options_simulation}{...}
  {syntab:{help bayes##simulation_options:Simulation}}
INCLUDE help bayesmh_simopts

{marker options_blocking}{...}
  {syntab:{help bayes##blocking_options:Blocking}}
{synopt: {opt blocksumm:ary}}display block summary{p_end}

{marker options_initialization}{...}
  {syntab:{help bayes##initialization_options:Initialization}}
INCLUDE help bayesmh_initopts
{p2coldent:* {opt noi:sily}}display output from the estimation command during initialization{p_end}

{marker options_reporting}{...}
  {syntab:{help bayes##reporting_options:Reporting}}
INCLUDE help bayesecmd_reportopts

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
{p 4 6 2}
Model parameters are {it:K} x {it:p} outcome-specific regression
coefficients for lagged outcome (dependent) variables plus a constant term
unless {cmd:noconstant} is specified: 
{cmd:{c -(}}{it:depvar_k}{cmd::}{it:Ldepvar_1}
{it:Ldepvar_2} ... {it:Ldepvar_K} {cmd:_cons{c )-}}, where {it:Ldepvar_k}
denotes a list of lags for dependent variable {it:depvar_k} such as the
default {cmd:L1.}{it:depvar_k} {cmd:L2.}{it:depvar_k}.  If {opt exog(varlist)}
is specified, regression coefficients also include {it:K} x {it:m}
outcome-specific coefficients for exogenous variables:
{cmd:{c -(}}{it:depvar_k}{cmd::}{it:varlist}{cmd:{c )-}}.  Use the {cmd:dryrun}
option to see the definitions of model parameters prior to estimation.{p_end}
{p 4 6 2}
Only one of options {cmd:minnconjprior()}, {cmd:minnfixedcovprior()}, 
{cmd:minniwishprior()}, or {cmd:minnjeffprior()} may be specified.{p_end}
{p 4 6 2}For a detailed description of {it:bayesopts}, see
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.{p_end}

{synoptset 33}{...}
{marker conjopts}{...}
{synopthdr:conjopts}
{synoptline}
{synopt :{opth mean:(bayes_var##meanopts:...)}}mean vector for the MVN prior{p_end}
{synopt :{opt phi(matname)}}covariance product matrix Phi_0 for the MVN
prior; default is diagonal
{mansection BAYES bayesvarMethodsandformulasconjminn:autoregressive-structure} matrix{p_end}
{synopt :{opt df(#)}}degrees of freedom for the inverse-Wishart prior; default is K + 2{p_end}
{synopt :{opt scale(matname)}}scale matrix for the inverse-Wishart prior;
default is proportional to {mansection BAYES bayesvarMethodsandformulasarmodels:AR estimate} of error covariance{p_end}
{synopt :{help bayes_var##minnopts:{it:minnopts}}}Minnesota prior options{p_end}
{synoptline}

{marker fixcovopts}{...}
{synopthdr:fixcovopts}
{synoptline}
{synopt :{opth mean:(bayes_var##meanopts:...)}}mean vector for the MVN prior{p_end}
{synopt :{help bayes_var##minnopts:{it:minnopts}}}Minnesota prior options{p_end}
{synoptline}

{marker iwishopts}{...}
{synopthdr:iwishopts}
{synoptline}
{synopt :{opth mean:(bayes_var##meanopts:...)}}mean vector for the MVN prior{p_end}
{synopt :{opt cov(matname)}}covariance matrix for the MVN prior; default is
diagonal {mansection BAYES bayesvarMethodsandformulasorigminn:autoregressive-structure} matrix{p_end}
{synopt :{opt df(#)}}degrees of freedom for the inverse-Wishart prior; default is K + 2{p_end}
{synopt :{opt scale(matname)}}scale matrix for the inverse-Wishart prior; default is proportional to {mansection BAYES bayesvarMethodsandformulasarmodels:AR estimate} of error covariance{p_end}
{synopt :{help bayes_var##minnopts:{it:minnopts}}}Minnesota prior options{p_end}
{synoptline}

{marker jeffopts}{...}
{synopthdr:jeffopts}
{synoptline}
{synopt :{opth mean:(bayes_var##meanopts:...)}}mean vector for the MVN prior{p_end}
{synopt :{opt cov(matname)}}covariance matrix for the MVN prior; default is
diagonal {mansection BAYES bayesvarMethodsandformulasorigminn:autoregressive-structure} matrix{p_end}
{synopt :{help bayes_var##minnopts:{it:minnopts}}}Minnesota prior options{p_end}
{synoptline}

{marker meanopts}{...}
{synopthdr:meanopts}
{synoptline}
{synopt :{opt mean(matname)}}mean vector for the MVN prior for all
K(Kp+1+m) coefficients; default is to use 1s for K
{help bayes_glossary##selfvarcoef:self-variables first-lag coefficients}
 and 0s otherwise{p_end}
{synopt :{opt mean(m_1,...,m_K)}}mean values for the MVN prior for K
self-variables first-lag coefficients; all other means are assumed to be
zero{p_end}
{synoptline}

{marker minnopts}{...}
{synopthdr:minnopts}
{synoptline}
{synopt :{opt selft:ight(#)}}self-variables tightness parameter for the Minnesota prior; default is {cmd:selftight(0.1)}{p_end}
{synopt :{opt crosst:ight(#)}}cross-variables tightness parameter for the Minnesota priors; default is {cmd:crosstight(0.5)}; not used with conjugate Minnesota prior{p_end}
{synopt :{opt lagdec:ay(#)}}lag decay parameter for the Minnesota prior; default is {cmd:lagdecay(1)}{p_end}
{synopt :{opt exogt:ight(#)}}exogenous-variables tightness parameter for the Minnesota prior; default is {cmd:exogtight(100)}{p_end}
{synopt :{opt arcov}}use separate AR models to estimate error covariance{p_end}
{synopt :{opt varcov}}use VAR model to estimate error covariance{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Multivariate time series > Bayesian models > Vector autoregression (VAR)}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayes: var} fits a Bayesian vector autoregressive (VAR) model -- a
multivariate time-series regression of each dependent variable on lags of
itself and on lags of all the other dependent variables.  {cmd:bayes: var}
also fits a variant of Bayesian VAR models known as the Bayesian VARX model,
which also includes exogenous variables.  The command supports four classes of
priors, which are specific to VAR, including the original and the conjugate
Minnesota priors.
See {manhelp bayes BAYES} and {manhelp var TS:var} for details.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesvarQuickstart:Quick start}

        {mansection BAYES bayesvarRemarksandexamples:Remarks and examples}

        {mansection BAYES bayesvarMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{cmd:noconstant}, {opth lags(numlist)}, and {opth exog(varlist)}; see
{manhelp var TS}.

{dlgtab:Priors}

{phang}
{opt minnconjprior} and {opt minnconjprior(conjopts)} specify that a conjugate
Minnesota prior be used for VAR coefficients and error covariance.
{cmd:minnconjprior} is the default.  The prior for VAR coefficients is MVN with
mean and covariance based on the original Minnesota prior.  The prior for the
error covariance is an inverse-Wishart distribution.  See
{mansection BAYES bayesvarMethodsandformulasconjminn:{it:Conjugate Minnesota prior for VAR model with unknown error covariance}} in {bf:[BAYES] bayes: var}.

{marker meanspec}{...}
{pmore}
{it:conjopts} are
{opt mean(meanspec)}, {opt phi(matname)}, {opt df(#)},
{opt scale(matname)}, and {help bayes_var##minnoptsdes:{it:minnopts}}.
{it:meanspec} is one of {it:matname}_{K(Kp+1+m)}, or {it:matname}_K, or
m_1, ..., m_K.

{phang3}
{opt mean(matname)} specifies the mean vector (as a Stata matrix)
of the MVN prior distribution for all K(Kp+n1+m) VAR coefficients.
The default is to use ones for K
{help bayes_glossary##selfvarcoef:self-variables first-lag coefficients}
and zeros otherwise.

{phang3}
{opt mean(m_1,...,m_K | matname)} specifies K mean values
or mean vector {it:matname} of length K of prior means for the
self-variables first-lag coefficients.  The rest are set to zero.

{phang3}
{opt phi(matname)} specifies the covariance product matrix Phi_0 (as
a Stata matrix) of the MVN prior distribution for the VAR coefficients.
The default is the
{help bayes_glossary##minnesota_factor_covariance:Minnesota factor covariance},
a diagonal matrix that accounts for the
{mansection BAYES bayesvarMethodsandformulasconjminn:autoregressive structure}
of the VAR model; see
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang3}
{opt df(#)} specifies the degrees of freedom of the inverse-Wishart prior
distribution for the error covariance.  The default is K + 2, and this is
the minimum allowed value.

{phang3} 
{opt scale(matname)} specifies the scale matrix of the inverse-Wishart
prior distribution for the error covariance.  The default is proportional to
the diagonal matrix of K {mansection BAYES bayesvarMethodsandformulasarmodels:AR variance estimates}, one for each VAR equation; see
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang}
{opt minnfixedcovprior} and {opt minnfixedcovprior(fixcovopts)} specify that
the Minnesota prior with a fixed AR (or VAR if option {cmd:varcov} is
specified) covariance be used for VAR coefficients.  This is the original
Minnesota prior for Bayesian VAR models.  In this model formulation, the error
covariance is considered fixed, thus decreasing the number of parameters needed
to be simulated and speeding up computations.  See
{mansection BAYES bayesvarMethodsandformulasorigminn:{it:Original Minnesota prior with known (fixed) error covariance}} in
in {bf:[BAYES] bayes: var}.

{pmore}
{it:fixcovopts} are {opth mean:(bayes_var##meanspec:meanspec)} and
{help bayes_var##minnoptsdes:{it:minnopts}}.

{phang}
{opt minniwishprior} and {opt minniwishprior(iwishopts)} specify that
the MVN prior for VAR coefficients and an inverse-Wishart prior for
the error covariance be used.  The priors for VAR
coefficients and error covariance are independent.  The default MVN prior
for coefficients uses the Minnesota prior mean vector and covariance
matrix.
See {mansection BAYES bayesvarMethodsandformulasMVN-inverseWishartprior:{it:MVN-inverse Wishart prior}} in
in {bf:[BAYES] bayes: var}.

{pmore}
{it:iwishopts} are {opth mean:(bayes_var##meanspec:meanspec)}, {opt cov(matname)}, 
{opt df(#)}, {opt scale(matname)}, and
{help bayes_var##minnoptsdes:{it:minnopts}}.

{phang3}
{opt cov(matname)} specifies the covariance matrix Omega_0 (as
a Stata matrix) of the MVN prior distribution for the VAR coefficients.
The default is a diagonal matrix that accounts for the
{mansection BAYES bayesvarMethodsandformulasorigminn:autoregressive structure}
of the VAR model; see
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang3}
{opt df(#)} specifies the degrees of freedom of the inverse-Wishart prior
distribution for the error covariance.  The default is K + 2, and this is
the minimum allowed value.

{phang3}
{opt scale(matname)} specifies the scale matrix of the inverse-Wishart
prior distribution for the error covariance.  The default is proportional to
the diagonal matrix of K
{mansection BAYES bayesvarMethodsandformulasarmodels:AR variance estimates},
one for each VAR equation; see
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang}
{opt minnjeffprior} and {opt minnjeffprior(jeffopts)} specify that
the MVN prior for VAR coefficients and the Jeffreys prior for the error
covariance be used.  The priors for VAR
coefficients and error covariance are independent.  The default MVN prior
for coefficients uses the Minnesota prior mean vector and covariance
matrix.
See {mansection BAYES bayesvarMethodsandformulasjeffminn:{it:Multivariate normal-diffuse (normal-Jeffreys) prior}}
in {mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
of {bf:[BAYES] bayes: var}.

{pmore}
{it:jeffopts} are {opth mean:(bayes_var##meanspec:meanspec)}, {opt cov(matname)}, and
{help bayes_var##minnoptsdes:{it:minnopts}}.

{phang3}
{opt cov(matname)} specifies the covariance matrix Omega_0 (as
a Stata matrix) of the MVN prior distribution for the VAR coefficients.
The default is a diagonal matrix that accounts for the
{mansection BAYES bayesvarMethodsandformulasorigminn:autoregressive structure}
of the VAR model; see
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{marker minnoptsdes}{...}
{phang}
{it:minnopts} are {opt selftight(#)}, {opt crosstight(#)},
{opt lagdecay(#)}, {opt exogtight(#)}, {opt arcov}, and {opt varcov}.

{phang2}
{opt selftight(#)} specifies the
{help bayes_glossary##selftight:self-variables tightness parameter},
lambda_1, for the Minnesota prior.
The default is {cmd:selftight(0.1)}.  The smaller this value, the more
concentrated the prior distribution around the prior mean for self-variables
lag coefficients.  See
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang2}
{opt crosstight(#)} specifies the
{help bayes_glossary##crosstight:cross-variables tightness parameter},
lambda_2, for the Minnesota prior.  The default is {cmd:crosstight(0.5)}.  The
smaller this value, the more concentrated the prior distribution around the
prior mean for cross-variables lag coefficients.  {cmd:crosstight()} is not
used with the conjugate Minnesota prior.  See
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang2}
{opt lagdecay(#)} specifies the
{help bayes_glossary##lag_decay:lag-decay parameter}, lambda_3,
for the Minnesota prior.  This is a rate of lag-decay correction to the prior
standard deviation of all endogenous-variables lag coefficients.  See
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang2}
{opt exogtight(#)} specifies the
{help bayes_glossary##exogtight:exogenous-variables tightness parameter},
lambda_4, for the Minnesota prior.  This is a multiplicative factor to the
prior standard deviation of exogenous-variables coefficients.  See
{mansection BAYES bayesvarMethodsandformulas:{it:Methods and formulas}}
in {bf:[BAYES] bayes: var}.

{phang2}
{opt arcov}, the default, specifies that the diagonal AR matrix estimate be
used as an estimate of the error covariance matrix.  This AR matrix has, on the
diagonal, the estimates of error variances obtained from fitting a separate
AR(p) model to each dependent variable.  Only one of {cmd:arcov} or
{cmd:varcov} may be specified.

{phang2}
{opt varcov} specifies that the VAR matrix estimate be used as an estimate of
the error covariance matrix.  The VAR matrix is an estimate of the error
covariance obtained from fitting a VAR(p) model to the dependent variables.

{phang2}
{opt arcov} and {opt varcov} are used with all Minnesota priors.  For the
original prior with a fixed error covariance, these options specify which
estimate will be used for the error covariance matrix.  For other priors, these
options specify which estimate will be used for the prior scale matrix of an
inverse-Wishart prior for error covariance matrix.

{pstd}
See descriptions of other {it:bayesopts} in
{help bayes##options:{it:Options}} in {manhelp bayes BAYES}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}

{pstd}Bayesian vector autoregression model with 2 lags, using the default
conjugate Minnesota prior for VAR coefficients and error covariance matrix
{p_end}
{phang2}{cmd:. bayes: var dln_inv dln_inc dln_consump}

{pstd}Change the self-variables tightness parameter of the Minnesota prior
to 1{p_end}
{phang2}{cmd:. bayes, minnconjprior(selftight(1)): var dln_inv dln_inc dln_consump}

{pstd}Use the original Minnesota prior with fixed error covariance
matrix{p_end}
{phang2}{cmd:. bayes, minnfixedcovprior: var dln_inv dln_inc dln_consump}

{pstd}Use the original Minnesota prior with VAR estimate for covariance matrix
and cross-variable tightness of 0.1{p_end}
{phang2}{cmd:. bayes, minnfixedcovprior(crosstight(0.1) varcov): var dln_inv dln_inc dln_consump}

{pstd}Use MVN prior with zero means for VAR coefficients and an 
inverse-Wishart prior with 100 degrees of freedom for error covariance{p_end}
{phang2}{cmd:. matrix b0 = J(1,3,0)}{p_end}
{phang2}{cmd:. bayes, minniwishprior(df(100) mean(b0)): var dln_inv dln_inc dln_consump}

{pstd}Use identity matrix as a scale matrix for the inverse-Wishart
prior{p_end}
{phang2}{cmd:. matrix S0 = I(3)}{p_end}
{phang2}{cmd:. bayes, minniwishprior(df(100) mean(b0) scale(S0)): var dln_inv dln_inc dln_consump}

{pstd}Use MVN prior for VAR coefficients and Jeffreys prior for error
covariance{p_end}
{phang2}{cmd:. bayes, minnjeffprior: var dln_inv dln_inc dln_consump}

{pstd}Bayesian vector autoregression model of {cmd:dln_inv} and {cmd:dln_inc} 
with 2 lags and exogenous variable {cmd:dln_consump}, using the 
exogenous-variables tightness parameter of 1 for the conjugate Minnesota 
prior{p_end}
{phang2}{cmd:. bayes, minnconjprior(exogtight(1)): var dln_inv dln_inc, exog(ln_consump)}


{marker results}{...}
{title:Stored results}

{pstd}
See {help bayes##results:{it:Stored results}} in {manhelp bayes BAYES}.
In addition, {cmd:bayes: var} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(tmin)}}first time period in sample{p_end}
{synopt :{cmd:e(tmax)}}maximum time{p_end}
{synopt :{cmd:e(mlag)}}highest lag in VAR{p_end}
{synopt :{cmd:e(selftight)}}self-variables tightness parameter in Minnesota
priors{p_end}
{synopt :{cmd:e(crosstight)}}cross-variables tightness parameter in Minnesota
priors (not with conjugate Minnesota prior){p_end}
{synopt :{cmd:e(lagdecay)}}lag-decay parameter in Minnesota priors{p_end}
{synopt :{cmd:e(exogtight)}}exogenous-variables tightness parameter in
Minnesota priors{p_end}
{synopt :{cmd:e(dfcov)}}degrees of freedom of inverse-Wishart prior{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmdname)}}{cmd:var}{p_end}
{synopt :{cmd:e(prefix)}}{cmd:bayes}{p_end}
{synopt :{cmd:e(command)}}{cmd:var} command specification{p_end}
{synopt :{cmd:e(varprior)}}prior model for VAR coefficients and error
covariance{p_end}
{synopt :{cmd:e(endog)}}names of endogenous variables{p_end}
{synopt :{cmd:e(exog)}}names of exogenous variables, and their lags, if
specified{p_end}
{synopt :{cmd:e(exogvars)}}names of exogenous variables, if specified{p_end}
{synopt :{cmd:e(lags)}}lags in model{p_end}
{synopt :{cmd:e(exlags)}}lags of exogenous variables in model, if
specified{p_end}
{synopt :{cmd:e(timevar)}}time variable specified in {cmd:tsset}{p_end}
{synopt :{cmd:e(tsfmt)}}format for the current time variable{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:e(exlagsm)}}matrix mapping lags to exogenous variables
(with {cmd:exog()}){p_end}
{synopt :{cmd:e(phi)}}covariance product matrix Phi_0 for conjugate
Minnesota prior{p_end}
{synopt :{cmd:e(arcov)}}AR covariance matrix (with {cmd:arcov}){p_end}
{synopt :{cmd:e(varcov)}}VAR covariance matrix (with {cmd:varcov}){p_end}
{synopt :{cmd:e(mvnmean)}}mean vector of MVN prior{p_end}
{synopt :{cmd:e(mvncov)}}covariance matrix of MVN prior (with {cmd:mvniwishprior()} or {cmd:mvnjeffprior()}){p_end}
{synopt :{cmd:e(scalecov)}}scale matrix of inverse-Wishart prior{p_end}
{p2colreset}{...}
