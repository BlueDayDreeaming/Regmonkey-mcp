{smcl}
{* *! version 1.1.0  16mar2023}{...}
{vieweralsosee "[CAUSAL] Intro" "mansection CAUSAL Intro"}{...}
{vieweralsosee "[CAUSAL] Causal inference commands" "mansection CAUSAL Causalinferencecommands"}{...}
{viewerjumpto "Description" "causal_inference##description"}{...}
{viewerjumpto "Resources" "causal_inference##resources"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[CAUSAL] Causal inference} {hline 2}}Introduction to causal inference{p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Many research questions focus on causality.  For instance, does receiving
a treatment cure an illness?  We wish to draw causal inferences when we ask
questions such as this one that explore how an outcome of interest changes
because of a change to another variable, often called a treatment.  Under
proper assumptions, many of Stata's estimation commands can be used for causal
inference; see {manlink CAUSAL Intro} for more information.  Below, we list
all commands specifically designed for estimating treatment effects when
causal inference is the research goal.


{marker resources}{...}
{title:Resources}

{synoptset 25}{...}
    {title:teffects}

{pstd}
The {cmd:teffects} suite of commands estimates potential-outcome means
(POMs), average treatment effects (ATEs), and average treatment effects on the
treated (ATETs) from cross-sectional data.  The outcomes can be continuous,
binary, count, fractional, or nonnegative.  The treatment can be binary or
multivalued.{p_end}

{synoptline}
{synopt :{helpb teffects ra}}Regression adjustment{p_end}
{synopt :{helpb teffects ipw}}Inverse-probability weighting{p_end}
{synopt :{helpb teffects ipwra}}Inverse-probability-weighted regression adjustment{p_end}
{synopt :{helpb teffects aipw}}Augmented inverse-probability weighting{p_end}
{synopt :{helpb teffects nnmatch}}Nearest-neighbor matching{p_end}
{synopt :{helpb teffects psmatch}}Propensity-score matching{p_end}
{synopt :{helpb teffects multivalued}}Multivalued treatment effects{p_end}
{synoptline}


    {title:stteffects}

{pstd}
The {cmd:stteffects} suite of commands estimates POMs, ATEs, and ATETs from
survival-time data.  The treatment can be binary or multivalued.{p_end}

{synoptline}
{synopt :{helpb stteffects ra}}Survival-time regression adjustment{p_end}
{synopt :{helpb stteffects wra}}Survival-time weighted regression adjustment{p_end}
{synopt :{helpb stteffects ipw}}Survival-time inverse-probability weighting{p_end}
{synopt :{helpb stteffects ipwra}}Survival-time inverse-probability-weighted regression adjustment{p_end}
{synoptline}


    {title:telasso}

{pstd}
The {cmd:telasso} command estimates POMs, ATEs, and ATETs from
cross-sectional data and uses lasso to select from among many potential
control variables to be included in the model.  The outcomes can be continuous,
binary, count, or nonnegative.{p_end}

{synoptline}
{synopt :{helpb telasso}}Treatment-effects estimation using lasso{p_end}
{synoptline}


    {title:Difference in differences}

{pstd}
The difference-in-differences (DID) suite of commands estimate ATETs from
repeated cross-sectional data and panel data in which some of the units are
observed both before and after a treatment and some units remain untreated.
{p_end}

{synoptline}
{synopt :{helpb didregress}}Difference in differences{p_end}
{synopt :{helpb xtdidregress}}Difference in differences for panel data{p_end}
{synopt :{helpb hdidregress}}Heterogeneous difference in differences{p_end}
{synopt :{helpb xthdidregress}}Heterogeneous difference in differences for panel data{p_end}
{synoptline}


    {title:Endogenous treatment}

{pstd}
The {cmd:et} commands estimate POMs, ATEs, and ATETs from cross-sectional data
and account for unconfoundedness that arises because the treatment assignment
is not independent of potential outcomes.

{synoptline}
{synopt :{helpb eteffects}}Endogenous treatment-effects estimation{p_end}
{synopt :{helpb etpoisson}}Poisson regression with endogenous treatment effects{p_end}
{synopt :{helpb etregress}}Linear regression with endogenous treatment effects{p_end}
{synoptline}


    {title:Causal mediation}

{pstd}
The {cmd:mediate} command estimates direct, indirect, and total effects from
cross-sectional data in cases where the treatment may affect an outcome both 
directly and indirectly.  Both outcome and mediator variables can be
continuous, binary, count, and nonnegative.  The treatment can be binary,
multivalued, or continuous.{p_end}

{synoptline}
{synopt :{helpb mediate}}Causal mediation analysis{p_end}
{synoptline}


    {title:Extended regression models}

{pstd}
The extended regression model (ERM) suite of commands is designed to account
for treatment, endogenous covariates, and nonrandom sample selection one at 
a time or in combination.  Commands are available for cross-sectional and
panel data.  After an ERM command, {helpb erm_estat_teffects:estat teffects}
estimates ATEs, ATETs, and POMs.{p_end}

{synoptline}
{synopt :{helpb eregress}}Extended linear regression{p_end}
{synopt :{helpb eintreg}}Extended interval regression{p_end}
{synopt :{helpb eprobit}}Extended probit regression{p_end}
{synopt :{helpb eoprobit}}Extended ordered probit regression{p_end}
{synopt :{helpb xteregress}}Extended linear regression for panel data{p_end}
{synopt :{helpb xteintreg}}Extended interval regression for panel data{p_end}
{synopt :{helpb xteprobit}}Extended probit regression for panel data{p_end}
{synopt :{helpb xteoprobit}}Extended ordered probit regression for panel data{p_end}
{synoptline}


    {title:Postestimation tools}

{pstd}
Postestimation tools are available for evaluating assumptions, 
performing tests, calculating predictions, and more.{p_end}

{synoptline}
{synopt :{helpb tebalance}}Check balance after teffects or stteffects
estimation{p_end}
{synopt :{helpb tebalance box}}Covariate balance box{p_end}
{synopt :{helpb tebalance density}}Covariate balance density{p_end}
{synopt :{helpb tebalance overid}}Test for covariate balance{p_end}
{synopt :{helpb tebalance summarize}}Covariate-balance summary
statistics{p_end}

{synopt :{helpb teoverlap}}Overlap plots{p_end}

{synopt :{helpb eteffects postestimation}}Postestimation tools for
eteffects{p_end}
{synopt :{helpb etpoisson postestimation}}Postestimation tools for
etpoisson{p_end}
{synopt :{helpb etregress postestimation}}Postestimation tools for
etregress{p_end}
{synopt :{helpb stteffects postestimation}}Postestimation tools for
stteffects{p_end}
{synopt :{helpb teffects postestimation}}Postestimation tools for
teffects{p_end}
{synopt :{helpb telasso postestimation}}Postestimation tools for
telasso{p_end}
{synopt :{helpb didregress postestimation}}Postestimation tools for
didregress and xtdidregress{p_end}
{synopt :{helpb hdidregress postestimation}}Postestimation tools for
hdidregress and xthdidregress{p_end}
{synopt :{helpb mediate postestimation}}Postestimation tools for
mediate{p_end}
{synoptline}
