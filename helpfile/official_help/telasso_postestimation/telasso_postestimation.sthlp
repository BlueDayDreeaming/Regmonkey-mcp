{smcl}
{* *! version 1.0.3  04may2022}{...}
{viewerdialog predict "dialog telasso_p"}{...}
{vieweralsosee "[CAUSAL] telasso postestimation" "mansection CAUSAL telassopostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] telasso" "help telasso"}{...}
{viewerjumpto "Postestimation commands" "telasso_postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "telasso_postestimation##linkspdf"}{...}
{viewerjumpto "Predictions" "telasso postestimation##syntax_predict"}{...}
{viewerjumpto "Examples" "telasso postestimation##examples"}{...}
{p2colset 1 36 38 2}{...}
{p2col:{bf:[CAUSAL] telasso postestimation} {hline 2}}Postestimation tools for
telasso{p_end}
{p2col:}({mansection CAUSAL telassopostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation commands are of special interest after
{cmd:telasso}.

{synoptset 18 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb teoverlap}}overlap plots{p_end}
{synopt :{helpb tebalance}}check balance of covariates{p_end}
{synopt :{helpb bicplot}}plot Bayesian information criterion function{p_end}
{p2coldent :* {helpb coefpath}}plot path of coefficients{p_end}
{p2coldent :* {helpb cvplot}}plot cross-validation function{p_end}
{synopt :{helpb lassocoef}}display selected coefficients{p_end}
{synopt :{helpb lassoinfo}}information about lasso estimation results{p_end}
{synopt :{helpb lassoknots}}knot table of coefficient selection and measures
of fit{p_end}
{p2coldent :* {helpb lassoselect}}select alternative lambda*{p_end}
{synoptline}
{p 4 6 2}
* {cmd:coefpath}, {cmd:cvplot}, and {cmd:lassoselect}
require the selection method of the lasso to be {cmd:selection(cv)},
{cmd:selection(adaptive)}, or {cmd:selection(bic)}. 
See {manhelp lasso_options LASSO:lasso options}.

{pstd}
The following standard postestimation commands are also available:

{synoptset 18}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_estimates
INCLUDE help post_etable
INCLUDE help post_lincom
INCLUDE help post_nlcom
{synopt :{helpb telasso postestimation##predict:predict}}{findalias p_telasso}{p_end}
INCLUDE help post_predictnl
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL telassopostestimationRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker predict}{...}
{marker syntax_predict}{...}
{title:Syntax for predict}

{p 8 19 2}
{cmd:predict}
{dtype}
{c -(}{it:{help newvarlist##stub*:stub}}{cmd:*} | {newvar} | {it:{help newvarlist}}{c )-}
{ifin}
[{cmd:,}
{it:statistic} {opt tl:evel(treat_level)}]

{marker statistic}{...}
{synoptset 18 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{syntab:Main}
{synopt :{opt te}}treatment effect; the default{p_end}
{synopt :{opt cm:ean}}conditional mean at treatment level{p_end}
{synopt :{opt ps}}propensity score{p_end}
{synopt :{opt xb}}linear prediction{p_end}
{synopt :{opt psxb}}linear prediction for propensity score{p_end}
{synoptline}
{p 4 6 2}
Option {opt tlevel()} may not be combined with {opt te} or {opt psxb}.{p_end}
{p 4 6 2}
If you do not specify {opt tlevel()} and only specify one new variable, 
then {opt cmean}, {opt ps}, and {opt xb} assume {opt tlevel()}
specifies the control.{p_end}
{p 4 6 2}
You specify one or two new variables with {cmd:cmean}, {cmd:ps},
and {cmd:xb}.{p_end}
{p 4 6 2}
You specify one new variable with {cmd:te} and {cmd:psxb}.


INCLUDE help menu_predict


{marker des_predict}{...}
{title:Description for predict}

{pstd}
{cmd:predict} creates a new variable containing predictions such as
treatment effects, potential outcomes, conditional means, propensity scores,
and linear predictions.


{marker options_predict}{...}
{title:Options for predict}

{dlgtab:Main}

{phang}
{opt te}, the default, calculates the treatment effect for the noncontrol
treatment level.  You need to specify only one new variable.

{phang}
{opt cmean} calculates the conditional mean for each treatment level or the
treatment level specified in {opt tlevel()}.  If you specify the
{opt tlevel()} option, you need to specify only one new variable; otherwise,
you must specify two new variables corresponding to the control and noncontrol
treatment levels. 

{phang}
{opt ps} calculates the propensity score of each treatment level or the
treatment level specified in {opt tlevel()}.  If you specify the
{opt tlevel()} option, you need to specify only one new variable; otherwise,
you must specify two new variables corresponding to the control and 
noncontrol treatment levels.

{phang}
{opt xb} calculates the linear prediction at each treatment level or the
treatment level specified in {opt tlevel()}.  If you specify the
{opt tlevel()} option, you need to specify only one new variable; otherwise,
you must specify two new variables corresponding to the control and
noncontrol treatment levels.

{phang}
{opt psxb} calculates the linear prediction for the propensity score at the
noncontrol level of the treatment.  You need to specify only one new variable.

{phang}
{opt tlevel(treat_level)} specifies the treatment level for prediction.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lung}{p_end}
{phang2}{cmd:. vl set}{p_end}
{phang2}{cmd:. vl create cvars = vlcontinuous - (fev1p)}{p_end}
{phang2}{cmd:. vl create fvars = vlcategorical - (transtype)}{p_end}
{phang2}{cmd:. vl sub allvars = c.cvars i.fvars c.cvars#i.fvars}{p_end}
{phang2}{cmd:. telasso (fev1p $allvars) (transtype $allvars)}

{pstd}Summarize the model selection for the outcome and treatment models{p_end}
{phang2}{cmd:. lassoinfo}

{pstd}Predict the lung transplant type{p_end}
{phang2}{cmd:. predict transtypehat}

{pstd}Setup{p_end}
{phang2}{cmd:. telasso (fev1p $allvars) (transtype $allvars), selection(bic)}

{pstd}Plot the BIC function for the outcome {cmd:fev1p} when treatment
{cmd:transtype} is 1{p_end}
{phang2}{cmd:. bicplot, for(fev1p) tlevel(1)}{p_end}

{pstd}Show the selected and dropped variables for each lambda{p_end}
{phang2}{cmd:. lassoknots, for(fev1p) tlevel(1) display(nonzero var bic)}
{p_end}
