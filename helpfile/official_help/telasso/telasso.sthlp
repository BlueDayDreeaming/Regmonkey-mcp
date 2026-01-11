{smcl}
{* *! version 1.0.2  04may2022}{...}
{viewerdialog telasso "dialog telasso"}{...}
{vieweralsosee "[CAUSAL] telasso" "mansection CAUSAL telasso"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] telasso postestimation" "help telasso postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] teffects aipw" "help teffects aipw"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[LASSO] Lasso inference intro" "mansection LASSO Lasso inference intro"}{...}
{viewerjumpto "Syntax" "telasso##syntax"}{...}
{viewerjumpto "Menu" "telasso##menu"}{...}
{viewerjumpto "Description" "telasso##description"}{...}
{viewerjumpto "Links to PDF documentation" "telasso##linkspdf"}{...}
{viewerjumpto "Options" "telasso##options"}{...}
{viewerjumpto "Examples" "telasso##examples"}{...}
{viewerjumpto "Stored results" "telasso##results"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[CAUSAL] telasso} {hline 2}}Treatment-effects estimation using lasso{p_end}
{p2col:}({mansection CAUSAL telasso:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:telasso}
{cmd:(}{help varlist:{it:ovar}}
{help varlist:{it:omvarlist}}
    [{cmd:,} {help telasso##omodel:{it:omodel}}
     {help telasso##om_options:{it:om_options}}]{cmd:)}
{cmd:(}{help varlist:{it:tvar}} {help varlist:{it:tmvarlist}}
    [{cmd:,} {help telasso##tmodel:{it:tmodel}}
    {help telasso##tm_options:{it:tm_options}}]{cmd:)}
{ifin} 
[{help telasso##weight:{it:weight}}]
[{cmd:,}
{help telasso##stat:{it:stat}}
{help telasso##optstable:{it:options}}]

{phang}
{it:ovar} is a binary, count, continuous, or nonnegative outcome of interest.
{p_end}
{phang}
{it:omvarlist} specifies the covariates in the outcome model.
{p_end}
{phang}
{it:tvar} must contain a binary value representing the treatment levels.
{p_end}
{phang}
{it:tmvarlist} specifies the covariates in the treatment model.

{marker omodel}{...}
{synoptset 31 tabbed}{...}
{synopthdr:omodel}
{synoptline}
{syntab:Model}
{synopt :{opt linear}}linear outcome model; the default{p_end}
{synopt :{opt logit}}logistic outcome model{p_end}
{synopt :{opt probit}}probit outcome model{p_end}
{synopt :{opt poisson}}exponential-mean outcome model{p_end}
{synoptline}

{marker om_options}{...}
{synopthdr:om_options}
{synoptline}
{syntab:Model}
{synopt :{cmd:lasso(}[{it:#}{cmd:,}] {help telasso##lasso_options_om:{it:lasso_options}}{cmd:)}}specify options for the lassos for {it:ovar} at treatment level {it:#}; may be repeated{p_end}
{p2coldent :* {opt sqrtlasso}}use square-root lassos instead of lassos for {it:ovar}{p_end}
{p2coldent :* {cmd:sqrtlasso(}[{it:#}{cmd:,}] {help telasso##sqrtlasso_options_om:{it:lasso_options}}{cmd:)}}specify options for the square-root lassos for {it:ovar} at treatment level {it:#}; may be repeated{p_end}
{synopt :{opt nocons:tant}}suppress constant term{p_end}
{synopt :{opth ain:clude(varlist)}}specify variables that should always be included in the  outcome model{p_end}
{synopt :{opt nosel:ection}}suppress model selection for the outcome model{p_end}
{synoptline}
{p 4 6 2}
* {cmd:sqrtlasso()} may be specified only when {it:omodel} is {cmd:linear}.

{marker tmodel}{...}
{synopthdr:tmodel}
{synoptline}
{syntab:Model}
{synopt: {opt logit}}logistic treatment model; the default{p_end}
{synopt: {opt probit}}probit treatment model{p_end}
{synoptline}

{marker tm_options}{...}
{synopthdr:tm_options}
{synoptline}
{syntab:Model}
{synopt :{opth lasso:(telasso##lasso_options_tm:lasso_options)}}specify options for the lasso for {it:tvar}{p_end}
{synopt :{opt nocons:tant}}suppress constant term{p_end}
{synopt :{opth ain:clude(varlist)}}specify variables that should always be included in the treatment model{p_end}
{synopt :{opt nosel:ection}}suppress model selection for the treatment model{p_end}
{synoptline}

{marker stat}{...}
{synopthdr:stat}
{synoptline}
{syntab:Stat}
{synopt :{opt ate}}estimate average treatment effect in population; the default{p_end}
{synopt :{opt atet}}estimate average treatment effect on the treated{p_end}
{synopt :{opt pom:eans}}estimate potential-outcome means{p_end}
{synoptline}

{marker optstable}{...}
{synopthdr:options}
{synoptline}
{syntab:Selection}
{synopt :{cmdab:sel:ection(plugin)}}use a plugin iterative formula
to select an optimal value of the lasso penalty parameter lambda* for each
lasso; the default{p_end}
{synopt :{cmdab:sel:ection(cv)}}use CV to select an optimal value of the lasso
penalty parameter lambda* for each lasso{p_end}
{synopt :{cmdab:sel:ection(adaptive)}}use adaptive lasso to select an optimal
value of the lasso penalty parameter lambda* for each lasso{p_end}
{synopt :{cmdab:sel:ection(bic)}}use BIC to select an optimal value of the
lasso penalty parameter lambda* for each lasso{p_end}
{synopt :{opt xfolds}[{cmd:(}{it:#}{cmd:)}]}use {it:#} folds for
cross-fitting{p_end}
{synopt :{cmd:resample}[{cmd:(}{it:#}{cmd:)}]}repeat sample splitting {it:#}
times and average results{p_end}

{syntab:SE/Robust}
{synopt :{opth vce(vcetype)}}{it:vcetype} may be {opt r:obust}
	or {opt cl:uster} {it:clustvar}{p_end}

{syntab:Reporting}
{synopt :{opt l:evel(#)}}set confidence level; default is
{cmd:level(95)}{p_end}
{synopt :{help telasso##display_options:{it:display_options}}}control
INCLUDE help shortdes-displayoptall

{syntab:Optimization}
{synopt :{opt rseed(#)}}set random-number seed{p_end}
{synopt :{opt verbose}}display a verbose iteration log{p_end}
{synopt :[{cmd:no}]{cmd:log}}display or suppress an iteration log{p_end}

{syntab:Advanced}
{synopt :{opt pstol:erance(#)}}set tolerance for overlap assumption{p_end}
{synopt :{opth os:ample(newvar)}}{it:newvar} identifies observations that
violate the overlap assumption{p_end}
{synopt :{opt con:trol(# | label)}}specify the level of {it:tvar} that is the
control{p_end}

{synopt :{opt reestimate}}refit the model after using {helpb lassoselect} to select a different lambda*{p_end}
{synopt :{opt nohead:er}}do not display the header on the coefficient table{p_end}
INCLUDE help shortdes-coeflegend
{synoptline}

{p 4 6 2}
{it:omvarlist} and {it:tmvarlist} may contain
factor variables; see {help fvvarlist}.{p_end}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
Default weights are not allowed.  {cmd:iweight}s are allowed when
{cmd:selection(plugin)}, {cmd:selection(adaptive)}, {cmd:selection(cv)}, or
{cmd:selection(bic)} is specified.  {cmd:fweight}s are allowed when
{cmd:selection(plugin)} or {cmd:selection(bic)} is specified.
See {help weight}.{p_end}
{p 4 6 2}
{cmd:reestimate}, {cmd:noheader}, and {cmd:coeflegend} do not appear in the
dialog box.{p_end}
{p 4 6 2}
See {manhelp lasso_postestimation LASSO:lasso postestimation} for features
available after estimation.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes > AIPW with lasso covariate selection}

{phang}
{bf:Statistics > Causal inference/treatment effects > Binary outcomes > AIPW with lasso covariate selection}

{phang}
{bf:Statistics > Causal inference/treatment effects > Count outcomes > AIPW with lasso covariate selection}

{phang}
{bf:Statistics > Causal inference/treatment effects > Nonnegative outcomes > AIPW with lasso covariate selection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:telasso} estimates the average treatment effect (ATE), the average
treatment effect on the treated (ATET), and the potential-outcome means (POMs)
from observational data by augmented inverse-probability weighting (AIPW)
while using lasso methods to select from potential control variables to be
included in the model.  

{pstd}
AIPW estimators combine aspects of regression-adjustment and
inverse-probability-weighted methods.  AIPW estimators have the
double-robust property.  

{pstd}
{cmd:telasso} accepts a continuous, binary, count, or nonnegative outcome.

{pstd}
See
{bf:{mansection CAUSAL teffectsintro:[CAUSAL] teffects intro}} or
{bf:{mansection CAUSAL teffectsintroadvanced:[CAUSAL] teffects intro advanced}}
for more information about estimating treatment effects from observational
data.  See
{bf:{mansection LASSO Lassoinferenceintro:[LASSO] Lasso inference intro}}
for more information on estimating coefficients and standard errors for a
subset of variables while using lasso methods to select from a set of control
variables.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL telassoQuickstart:Quick start}

        {mansection CAUSAL telassoRemarksandexamples:Remarks and examples}

        {mansection CAUSAL telassoMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{pstd}
Options specific to the outcome model ({it:om_options}) are the following:

{marker lasso_options_om}{...}
{phang}
{cmd:lasso(}[{it:#}{cmd:,}] {it:lasso_options}{cmd:)}
lets you set different options for different lassos 
or set advanced options for all lassos for the outcome model.
Specify a {it:#} followed by the options to apply 
settings to the lasso of {it:ovar} at treatment level {it:#} only.
This option is repeatable as long as a different treatment level 
is given in each specification. If {it:#} is not specified, the lasso options 
apply to lassos of {it:ovar} at all treatment levels.
{it:lasso_options} are 
{cmd:selection()},
{cmd:grid()},
{cmd:stop()}, 
{cmd:cvtolerance()},
{cmd:bictolerance()}, 
{cmd:tolerance()}, and
{cmd:dtolerance()}; see {manhelp lasso_options LASSO:lasso options}.
When {cmd:lasso(}[{it:#}{cmd:,}] {cmd:selection())} is specified, it
overrides any global {cmd:selection()} option for the outcome variable at the
specified treatment level.

{phang}
{cmd:sqrtlasso} specifies that square-root lassos rather than lassos should be
used in selecting variables in models for the outcome at both treatment levels.
This option is not allowed if {it:omodel} is {cmd:logit}, {cmd:probit}, or 
{cmd:poisson}.

{marker sqrtlasso_options_om}{...}
{phang}
{cmd:sqrtlasso(}[{it:#}{cmd:,}] {it:lasso_options}{cmd:)}
works like the option {cmd:lasso()}, except square-root lassos for the outcome
variable are done rather than regular lassos. This option is not allowed if
{it:omodel} is {cmd:logit}, {cmd:probit}, or {cmd:poisson}.  Specify a
{it:#} followed by the options to apply settings to the lasso of {it:ovar}
at treatment level {it:#} only.  This option is repeatable as long as a
different treatment level is given in each specification.  If {it:#} is not
specified, the lasso options apply to lassos of {it:ovar} at all treatment
levels.  {it:lasso_options} are {cmd:selection()}, {cmd:grid()}, {cmd:stop()},
{cmd:cvtolerance()}, {cmd:bictolerance()}, {cmd:tolerance()}, and
{cmd:dtolerance()}; see {manhelp lasso_options LASSO:lasso options}.
When {cmd:sqrtlasso(}[{it:#}{cmd:,}] {cmd:selection())} is specified, it
overrides any global {cmd:selection()} option for the outcome variable at the
specified treatment level.

{phang}
{opt noconstant} suppresses the constant term in the outcome model.

{phang}
{opt ainclude(varlist)} specifies variables that are always included in the
outcome model.  Lassos will choose to include or exclude other variables in 
{it:omvarlist}.

{phang}
{opt noselection} specifies not to perform model selection in the outcome
model.

{pstd}
Options specific to the treatment model ({it:tm_options}) are the following:

{marker lasso_options_tm}{...}
{phang}
{opt lasso(lasso_options)}
lets you set advanced options for the lasso for the treatment model.
{it:lasso_options} are 
{opt selection()},
{opt grid()},
{opt stop()}, 
{opt cvtolerance()},
{opt bictolerance()}, 
{opt tolerance()}, and
{opt dtolerance()}; see {manhelp lasso_options LASSO:lasso options}.
When {cmd:lasso(selection())} is specified, it
overrides any global {opt selection()} option for the treatment variable.

{phang}
{opt noconstant} suppresses the constant term in the treatment model.

{phang}
{opt ainclude(varlist)} specifies variables that are always included in the
treatment model. Lassos will choose to include or exclude other variables in 
{it:tmvarlist}.

{phang}
{opt noselection} specifies not to perform model selection in the
treatment model.

{dlgtab:Selection}

{phang}
{cmd:selection(plugin} | {cmd:cv} | {cmd:adaptive} | {cmd:bic)} specifies the
selection method for choosing an optimal value of the lasso penalty parameter
lambda* for each lasso or square-root lasso estimation.  Separate lassos
are estimated for the outcome variable at each treatment level and for the
treatment variable. Specifying {cmd:selection()} changes the selection method
for all these lassos. You can specify different selection methods for different
lassos by using {cmd:lasso()} or {cmd:sqrtlasso()} in the outcome model
specification or the option {cmd:lasso()} in the treatment model specification.
When {cmd:lasso()} or {cmd:sqrtlasso()} is used to specify a different
selection method for the lassos of outcome or treatment variables, they
override the global setting made using {cmd:selection()} for the specified
model.

{phang2}
{cmd:selection(plugin)} is the default.  It selects lambda* based on a
"plugin" iterative formula dependent on the data.  See
{manhelp lasso_options LASSO:lasso options}.

{phang2}
{cmd:selection(cv)} 
selects the lambda* that gives the minimum of the CV function.
See {manhelp lasso_options LASSO:lasso options}.

{phang2}
{cmd:selection(adaptive)}
selects lambda* using the adaptive lasso selection method.  It cannot be
specified when {cmd:sqrtlasso()} is specified for the outcome model.
See {manhelp lasso_options LASSO:lasso options}.

{phang2}
{cmd:selection(bic)} 
selects the lambda* that gives the minimum of the BIC function.
See {manhelp lasso_options LASSO:lasso options}.

{phang}
{cmd:xfolds}[{cmd:(}{it:#}{cmd:)}] specifies the number of folds for
cross-fitting. Not specifying {cmd:xfolds} or {opt xfolds(#)} is equivalent to
specifying {cmd:xfolds(1)}.  In other words, by default no cross-fitting is
done. Specifying {cmd:xfolds} alone is equivalent to specifying
{cmd:xfolds(10)}; that is, cross-fitting is done by randomly dividing the
original data into 10 folds.

{phang}
{cmd:resample}[{cmd:(}{it:#}{cmd:)}] specifies that sample splitting be
repeated and results averaged. This reduces the effects of the randomness of
sample splitting on the estimated coefficients.  Not specifying {cmd:resample}
or {opt resample(#)} is equivalent to specifying {cmd:resample(1)}. In other
words, by default no resampling is done.  Specifying {cmd:resample} alone is
equivalent to specifying {cmd:resample(10)}; that is, sample splitting is
repeated 10 times.  For each sample split, lassos are computed.  So when this
option is not specified, lassos are repeated {opt xfolds(#)} times.
But when {opt resample(#)} is specified, lassos are repeated
{opt xfolds(#)} x {opt resample(#)} times.  Thus, while we recommend using
{cmd:resample} to get final results, note that it can be an extremely
time-consuming procedure.

{dlgtab:SE/Robust}

{marker robust}{...}
INCLUDE help vce_rc

{dlgtab:Reporting}

{phang}
{opt level(#)}; see
{helpb estimation options##level():[R] Estimation options}.

{marker display_options}{...}
INCLUDE help displayopts_list

{dlgtab:Optimization}

{phang}
{opt rseed(#)} sets the random-number seed.  This option can be used to
reproduce results.  {opt rseed(#)} is equivalent to typing {cmd:set} {cmd:seed}
{it:#} prior to running {cmd:telasso}.  Random numbers are used to
produce split samples for cross-fitting.  So for all {cmd:selection()} options,
if you want to reproduce your results, you must either use this option or use
{cmd:set} {cmd:seed}.  See {manhelp set_seed R:set seed}.

{phang}
{opt verbose}
displays a verbose log showing the iterations of each lasso estimation.  This
option is useful when doing {cmd:selection(cv)} or {cmd:selection(adaptive)}.
It allows monitoring the progress of the lasso estimations for these selection
methods, which can be time consuming when there are many variables specified in
{it:omvarlist} or {it:tmvarlist}.

{phang}
[{cmd:no}]{cmd:log}
displays or suppresses a log showing the progress of the estimation.  By
default, one-line messages indicating when each lasso estimation begins are
shown. Specify {cmd:verbose} to see a more detailed log.

{dlgtab:Advanced}

{phang}
{opt pstolerance(#)} specifies the tolerance used to check the overlap
assumption. The default value is {cmd:pstolerance(1e-5)}.  {cmd:telasso} will
exit with an error if an observation has an estimated propensity score smaller
than that specified by {cmd:pstolerance()}.

{phang}
{opth osample(newvar)} specifies that indicator variable {it:newvar} be
created to identify observations that violate the overlap assumption.

{phang}
{opt control(# | label)} specifies the level of
{it:tvar} that is the control. The default is the first treatment level.
You may specify the numeric level {it:#} (a nonnegative integer) or the
label associated with the numeric level.  {cmd:control()} may not be specified
with statistic {cmd:pomeans}.

{pstd}
The following options are available with {cmd:telasso} but are not shown in 
the dialog box:

{phang}
{opt reestimate} is an advanced option that refits the {cmd:telasso} model
based on changes made to the underlying lassos using {helpb lassoselect}.
After running {cmd:telasso}, you can select a different lambda* for one or more
of the lassos estimated by {cmd:telasso}. After selecting lambda*, you type
{cmd:telasso,} {cmd:reestimate} to refit the {cmd:telasso} model based on the
newly selected lambdas.

{pmore}
{cmd:reestimate} may be combined only with reporting options.

{phang}
{opt noheader} prevents the coefficient table header from being displayed.

{phang}
{opt coeflegend}; see
{helpb estimation options:[R] Estimation options}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lung, clear}{p_end}
{phang2}{cmd:. vl set}{p_end}
{phang2}{cmd:. vl create cvars = vlcontinuous - (fev1p)}{p_end}
{phang2}{cmd:. vl create fvars = vlcategorical - (transtype)}{p_end}
{phang2}{cmd:. vl sub allvars = c.cvars i.fvars c.cvars#i.fvars}{p_end}

{pstd}Estimate the ATEs{p_end}
{phang2}{cmd:. telasso (fev1p $allvars) (transtype $allvars)}

{pstd}Same as above, but select lambda by minimizing BIC{p_end}
{phang2}{cmd:. telasso (fev1p $allvars) (transtype $allvars), selection(bic)}

{pstd}Estimate the ATETs{p_end}
{phang2}{cmd:. telasso (fev1p $allvars) (transtype $allvars), atet}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:telasso} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:e(N)}}number of observations{p_end}
{synopt:{cmd:e(N0)}}number of observations for treatment level 0{p_end}
{synopt:{cmd:e(N1)}}number of observations for treatment level 1{p_end}
{synopt:{cmd:e(N_clust)}}number of clusters{p_end}
{synopt:{cmd:e(k_omvars)}}number of potential control variables in the outcome model{p_end}
{synopt:{cmd:e(k_omvars_sel)}}number of selected control variables in the outcome model{p_end}
{synopt:{cmd:e(k_tmvars)}}number of potential control variables in the treatment model{p_end}
{synopt:{cmd:e(k_tmvars_sel)}}number of selected control variables in the treatment model{p_end}
{synopt:{cmd:e(k_controls)}}number of potential control variables in the outcome and treatment models{p_end}
{synopt:{cmd:e(k_controls_sel)}}number of selected control variables in the outcome and treatment models{p_end}
{synopt:{cmd:e(k_levels)}}number of levels in treatment variable{p_end}
{synopt:{cmd:e(n_xfolds)}}number of folds for cross-fitting{p_end}
{synopt:{cmd:e(n_resample)}}number of resamples{p_end}
{synopt:{cmd:e(treated)}}level of treatment variable defined as treated{p_end}
{synopt:{cmd:e(control)}}level of treatment variable defined as control{p_end}
{synopt:{cmd:e(converged)}}{cmd:1} if converged, {cmd:0} otherwise{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:e(cmd)}}{cmd:telasso}{p_end}
{synopt:{cmd:e(cmdline)}}command as typed{p_end}
{synopt:{cmd:e(depvar)}}name of outcome variable{p_end}
{synopt:{cmd:e(tvar)}}name of treatment variable{p_end}
{synopt:{cmd:e(tmodel)}}{cmd:logit} or {cmd:probit}{p_end}
{synopt:{cmd:e(omodel)}}{cmd:linear}, {cmd:logit}, {cmd:probit}, or {cmd:poisson}
{p_end}
{synopt:{cmd:e(omvars)}}potential control variables in the outcome model{p_end}
{synopt:{cmd:e(omvars_sel)}}selected control variables in the outcome model{p_end}
{synopt:{cmd:e(tmvars)}}potential control variables in the treatment model{p_end}
{synopt:{cmd:e(tmvars_sel)}}selected control variables in the treatment model{p_end}
{synopt:{cmd:e(stat)}}statistic estimated: {cmd:ate}, {cmd:atet}, or {cmd:pomeans}{p_end}
{synopt:{cmd:e(wtype)}}weight type{p_end}
{synopt:{cmd:e(wexp)}}weight expression{p_end}
{synopt:{cmd:e(title)}}title in estimation output{p_end}
{synopt:{cmd:e(clustvar)}}name of cluster variable{p_end}
{synopt:{cmd:e(tlevels)}}levels of treatment variable{p_end}
{synopt:{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt:{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt:{cmd:e(rngstate)}}random-number state used{p_end}
{synopt:{cmd:e(properties)}}{cmd:b V}{p_end}
{synopt:{cmd:e(predict)}}program used to implement {cmd:predict}{p_end}
{synopt:{cmd:e(select_cmd)}}program used to implement {cmd:lassoselect}{p_end}
{synopt:{cmd:e(marginsnotok)}}predictions disallowed by {cmd:margins}{p_end}
{synopt:{cmd:e(asbalanced)}}factor variables {cmd:fvset} as {cmd:asbalanced}{p_end}
{synopt:{cmd:e(asobserved)}}factor variables {cmd:fvset} as {cmd:asobserved}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt:{cmd:e(b)}}coefficient vector{p_end}
{synopt:{cmd:e(V)}}variance-covariance matrix of the estimators{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt:{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}

INCLUDE help rtable
