{smcl}
{* *! version 1.1.0  23mar2023}{...}
{viewerdialog didregress "dialog didregress"}{...}
{viewerdialog xtdidregress "dialog xtdidregress"}{...}
{vieweralsosee "[CAUSAL] didregress" "mansection CAUSAL didregress"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] didregress postestimation" "help didregress postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] DID intro" "mansection CAUSAL DIDintro"}{...}
{vieweralsosee "[CAUSAL] hdidregress" "help hdidregress"}{...}
{vieweralsosee "[CAUSAL] teffects intro" "mansection CAUSAL teffectsintro"}{...}
{vieweralsosee "[CAUSAL] teffects intro advanced" "mansection CAUSAL teffectsintroadvanced"}{...}
{vieweralsosee "[CAUSAL] xthdidregress" "help xthdidregress"}{...}
{viewerjumpto "Syntax" "didregress##syntax"}{...}
{viewerjumpto "Menu" "didregress##menu"}{...}
{viewerjumpto "Description" "didregress##description"}{...}
{viewerjumpto "Links to PDF documentation" "didregress##linkspdf"}{...}
{viewerjumpto "Options" "didregress##options"}{...}
{viewerjumpto "Examples" "didregress##examples"}{...}
{viewerjumpto "Stored results" "didregress##results"}{...}
{viewerjumpto "References" "didregress##references"}{...}
{p2colset 1 24 26 2}{...}
{p2col:{bf:[CAUSAL] didregress} {hline 2}}Difference-in-differences
estimation{p_end}
{p2col:}({mansection CAUSAL didregress:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
DID for repeated cross-sectional data

{p 8 16 2}
{cmd:didregress} {cmd:(}{help varlist:{it:ovar}}
                         {help varlist:{it:omvarlist}}{cmd:)}
{cmd:(}{help varlist:{it:tvar}}[{cmd:, continuous}]{cmd:)}
{ifin}
[{help didregress##weight:{it:weight}}]{cmd:,}
{opth g:roup(varlist:groupvars)}
[{opth t:ime(varlist:timevar)}
{help didregress##option_table:{it:options}}]


{pstd}
DID for panel data

{p 8 16 2}
{cmd:xtdidregress} {cmd:(}{help varlist:{it:ovar}}
                           {help varlist:{it:omvarlist}}{cmd:)}
{cmd:(}{help varlist:{it:tvar}}[{cmd:, continuous}]{cmd:)}
{ifin}
[{help didregress##weight:{it:weight}}]{cmd:,}
{opth g:roup(varlist:groupvars)}
[{opth t:ime(varlist:timevar)}
{help didregress##option_table:{it:options}}]


{p 4 6 2}
{it:ovar} is the outcome of interest.{p_end}
{p 4 6 2}
{it:omvarlist} specifies the covariates in the outcome model and may contain
factor variables; see {help fvvarlist}.{p_end}
{p 4 6 2}
{it:tvar} must be a binary variable indicating observations subject to
treatment or a continuous variable measuring treatment intensity.{p_end}
{p 4 6 2}
{it:groupvars} are categorical variables that indicate the group level at
which the treatment occurs.  At least one group variable must be specified.
If {it:timevar} is specified, at most two group variables may be specified.
If {it:timevar} is not specified, at most three group variables may be
specified.{p_end}
{p 4 6 2}
{it:timevar} is a time variable. It must be specified if {it:groupvar} has
only one variable.


{marker option_table}{...}
{synoptset 28 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{p2coldent :* {opth g:roup(varlist:groupvars)}}specify group variables{p_end}
{p2coldent :# {opth t:ime(varlist:timevar)}}specify time variable{p_end}
{synopt :{opt nointer:act}}exclude {cmd:group()} and {cmd:time()} interactions{p_end}
{synopt :{opt nogteffects}}do not include group and time effects in the model{p_end}
{synopt :{opth aggreg:ate(didregress##aggmethod:aggmethod)}}aggregate to the levels defined by interacting {it:groupvars} and {it:timevar}{p_end}
{synopt :{cmdab:wildboot:strap}[{cmd:(}{help didregress##wildopts:{it:wildopts}}{cmd:)}]}compute confidence intervals and {it:p}-values with the wild bootstrap{p_end}

{syntab:SE/Robust}
{synopt :{opth vce:(didregress##vcetype:vcetype)}}{it:vcetype} may be
	{opt cl:uster} {it:clustvar}, 
        {opt r:obust}, 
	{opt hc2}, or {opt boot:strap}

{syntab:Reporting}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{opt aeq:uations}}display auxiliary-equation results{p_end}
{synopt :{it:{help didregress##display_options:display_options}}}control
INCLUDE help shortdes-displayoptall

INCLUDE help shortdes-coeflegend
{synoptline}
{p 4 6 2}
* {opt group(groupvars)} is required.{p_end}
{p 4 6 2}
# {opt time(timevar)} is required when only one group is specified.{p_end}
{p 4 6 2}
For {cmd:xtdidregress}, a panel variable must be specified using {cmd:xtset};
see {manhelp xtset XT}.{p_end}
{p 4 6 2}
{opt by}, {opt collect}, and {opt statsby} are allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:aweight}s, and {cmd:pweight}s are allowed; see {help weight}.{p_end}
{p 4 6 2}
{cmd:coeflegend} does not appear in the dialog box.{p_end}
{p 4 6 2}
See {manhelp didregress_postestimation CAUSAL:didregress postestimation} for
features available after estimation.{p_end}

{marker aggmethod}{...}
{synoptset 28}{...}
{synopthdr:aggmethod}
{synoptline}
{synopt :{cmd:standard}}aggregate data and fit model {p_end}
{synopt :{cmd:dlang}[{cmd:,} {help didregress##dlopt:{it:dlopt}}]}aggregate data and fit model using Donald and Lang method{p_end}
{synoptline}

{marker wildopts}{...}
{synopthdr:wildopts}
{synoptline}
{synopt :{opth errorweight:(didregress##edtype:edtype)}}specify the error weight type {it:edtype}; default is {cmd:errorweight(rademacher)}{p_end}
{synopt :{opt reps(#)}}perform {it:#} wild bootstrap replications; default 
is {cmd:reps(1000)}{p_end}
{synopt :{opt rseed(#)}}set random-number seed to {it:#}{p_end}
{synopt :{opt blocksize(#)}}perform wild bootstrap in blocks of {it:#} replications{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{pstd}
{bf:didregress}

{phang2}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes > Difference in differences (DID) > DID}

{pstd}
{bf:xtdidregress}

{phang2}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes > Difference in differences (DID) > Panel-data DID (FE)}


{marker description}{...}
{title:Description}

{pstd}
{cmd:didregress} estimates the average treatment effect on the treated 
(ATET) from observational data by difference-in-differences (DID) or
difference-in-difference-in-differences (DDD).  The ATET of a 
binary or continuous treatment on a continuous outcome is estimated by 
fitting a linear model with time and group fixed effects.  The DID
and DDD estimation performed by {cmd:didregress} can be applied to 
data comprising repeated cross-sections in which different groups 
of individuals are observed at each time period.

{pstd}
{opt xtdidregress} estimates the ATET from observational data by 
DID or DDD for panel data.  The ATET of a binary or continuous 
treatment on a continuous outcome is estimated by fitting a linear 
model with time and panel fixed effects.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL didregressQuickstart:Quick start}

        {mansection CAUSAL didregressRemarksandexamples:Remarks and examples}

        {mansection CAUSAL didregressMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{phang} 
{opth group:(varlist:groupvars)} specifies group variables.  It indicates the
group level at which the treatment occurs.  {it:groupvars} may be, for
example, states, counties, or hospitals.  {it:groupvars} define the group
levels for which group effects are included in the model used to perform DID
estimation and for which group interactions are included in the model used to
perform DDD estimation.  {cmd:group()} also defines the level clustering for
the default cluster-robust standard errors.  {cmd:group()} is required.

{pmore} 
You may specify at most two group variables if you also specify a time
variable in the {cmd:time()} option or at most three group variables if no
time variable is specified.

{phang}
{opth time:(varlist:timevar)} specifies the time variable.  You may specify
{cmd:time()} when one or two group variables are specified in the
{cmd:group()} option.  {cmd:time()} is required when only one group variable
is specified in the {cmd:group()} option.

{phang} 
{cmd:nointeract} excludes {it:groupvars} and {it:timevar} interactions from
being included in the model.  By default, {cmd:didregress} and
{cmd:xtdidregress} include group and time interactions for your specification
if there is more than one group variable.

{phang} 
{opt nogteffects} specifies to not include group and time effects.  By
default, {opt didregress} adds group and time dummies to the regression
specification.  By default, {opt xtdidregress} adds time dummies to the
fixed-effects specification.

{phang} 
{opt aggregate(aggmethod)} fits the model by aggregating data at the 
{it:groupvars} and {it:timevar} levels.  {it:aggmethod} may be either 
{cmd:standard} or {cmd:dlang}[{cmd:,} {it:dlopt}].

{phang2}
{cmd:standard} specifies that aggregation is performed using the standard
aggregation method.  In this case, a regression model is fit of the original
outcome on covariates that vary within levels of the {it:groupvars} and
{it:timevar} interaction.  The estimates of the group-time level effects from
this regression are used to construct a new dependent variable.  These effects
along with the remaining covariates are then aggregated to the level of the of
the {it:groupvars} and {it:timevar} interaction.  The final results are
obtained by regressing the estimated group-time level effects  on the
remaining covariates with this aggregated dataset and estimating group-level
cluster-robust standard errors.

{phang2}
{opt dlang}[{cmd:,} {it:dlopt}]  aggregates data using methods proposed by
{help didregress##donaldlang2007:Donald and Lang (2007)}.  {it:dlopt} may be
either {cmd:constant} or {cmd:varying}.

{marker dlopt}{...}
{phang3}
{cmd:constant} requests that standard errors be estimated using the standard
ordinary least-squares method, as suggested by
{help didregress##donaldlang2007:Donald and Lang (2007)}.  With this method,
as with the {cmd:standard} aggregation method, a single regression model is
fit in the first step, so the coefficient estimates are constant across levels
of the {it:groupvars} and {it:timevar} interaction.

{phang3}
{cmd:varying} specifies that the aggregation method allow for varying
coefficients on the covariates.  Specifically, in this case, separate
regression models of the original outcome on covariates that vary within
levels of {it:groupvars} and {it:timevar} are fit for each level of the
{it:groupvars} and {it:timevar} interaction.  Thus, this method allows the
coefficients on these variables to vary.  The constant from each of these
regressions forms the new dependent variable.  The final regression and
standard error computations are equivalent to those used by the {cmd:constant}
method.

{phang}
{cmd:wildbootstrap}[{cmd:(}{help didregress##wildopts:{it:wildopts}}{cmd:)}]
computes confidence intervals and {it:p}-values with the wild bootstrap.  The
wild bootstrap is constructed imposing the null hypothesis that the ATET is 0;
that is, it is a restricted wild bootstrap.  Confidence intervals are computed
separately from the {it:p}-values.  The bounds of the confidence interval are
computed using a bisection optimization algorithm described in
{mansection CAUSAL didregressMethodsandformulas:{it:Methods and formulas}} in
{bf:[CAUSAL] didregress}.  {it:wildopts} are {opt errorweight(edtype)},
{opt reps(#)}, {opt rseed(#)}, and {opt blocksize(#)}.

{marker edtype}{...}
{phang2}
{opt errorweight(edtype)} defines the error weight used to draw residuals from
the wild bootstrap.  {it:edtype} is one of {cmd:rademacher} (the default),
{cmd:mammen}, {cmd:webb}, {cmd:normal}, or {cmd:gamma}.

{phang3}
{opt rademacher} multiplies the residuals at each bootstrap replication with
a randomly generated variable that takes the value of 1 with probability 0.5
and the value of -1 with probability 0.5.  {cmd:errorweight(rademacher)} is
the default.

{phang3}
{opt mammen} multiplies the residuals at each bootstrap replication with a
randomly generated variable that takes the value of 1 - phi with probability
phi/sqrt{5} and phi otherwise, where phi = (1+sqrt{5})/2.

{phang3}
{opt webb} multiplies the residuals at each bootstrap replication with a
randomly generated variable that takes the values -sqrt{3/2}, -sqrt{2/2},
-sqrt{1/2}, sqrt{1/2}, sqrt{2/2}, and sqrt{3/2}, each with probability 1/6.

{phang3}
{opt normal} multiplies the residuals at each bootstrap replication with a
randomly generated normal distribution variable with the first four moments
given by 0, 1, 0, and 3.

{phang3}
{opt gamma} multiplies the residuals at each bootstrap replication with a
randomly generated gamma distribution variable with shape parameter 4 and scale
parameter 1/2.

{phang2}
{opt reps(#)} performs {it:#} wild bootstrap replications.  The default is
{cmd:reps(1000)}.

{phang2}
{opt rseed(#)} sets the random-number seed to {it:#}.

{phang2}
{opt blocksize(#)} specifies that the wild bootstrap be performed in blocks,
with {it:#} replications per block.  The wild bootstrap computation requires a
matrix with dimensions ({it:#} groups) x ({it:#} replications).  If this is
too large, you can reduce the matrix to ({it:#} groups) x ({it:#} block size)
and loop ({it:#} replications)/({it:#} block size) times.  When the same
random seed is set, using a different block size does not change the numerical
results; it only modifies the computation method.  The block size must be less
than or equal to the number of bootstrap replications.

{dlgtab:SE/Robust}

{marker vcetype}{...}
{phang}
{opt vce(vcetype)} specifies the type of standard error reported, which
includes types that allow for intragroup correlation ({cmd:cluster}
{it:clustvar}), that are robust to some kinds of misspecification
({cmd:robust}), that are bias-corrected cluster robust using the
degrees-of-freedom adjustment proposed by
{help didregress##bellmccaffrey2002:Bell and McCaffrey (2002)} ({cmd:hc2}),
and that use bootstrap sampling done at the group level ({cmd:bootstrap}); see
{helpb vce_option:[R] {it:vce_option}}.

{pmore}
{cmd:vce(cluster} {it:clustvar}{cmd:)}, the default, uses the first 
variable specified in the {opt group(groupvars)} option.

{pmore}
{cmd:vce(hc2)} specifies bias-corrected cluster-robust standard errors with
the degrees-of-freedom adjustment proposed by
{help didregress##bellmccaffrey2002:Bell and McCaffrey (2002)}.  As with
{cmd:vce(hc2)} in {manhelp regress R}, the residuals are rescaled by the
projection matrix to improve the small-sample properties of the variance
estimates.  For more details, see
{mansection CAUSAL didregressMethodsandformulas:{it:Methods and formulas}}.

{pmore}
Specifying {cmd:vce(robust)} is equivalent to specifying
{cmd:vce(cluster} {it:clustvar}{cmd:)}, where {it:clustvar} is the 
first variable specified in the {opt group(groupvars)} option.

{dlgtab:Reporting}

{phang}
{opt level(#)}; see
{helpb estimation options:[R] Estimation options}.

{phang}
{opt aequations} specifies that the results for the outcome-model 
parameters be displayed.  By default, the results for these
auxiliary parameters are not displayed.

{marker display_options}{...}
INCLUDE help displayopts_list

{pstd}
The following option is available with {cmd:didregress} and {cmd:xtdidregress}
but is not shown in the dialog box:

{phang}
{opt coeflegend}; see
{helpb estimation options:[R] Estimation options}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}
{cmd:. webuse hospdd}

{pstd}Estimate the average treatment effect of a new admissions procedure on
the satisfaction of patients subject to the new procedure{p_end}
{phang2}
{cmd:. didregress (satis)(procedure), group(hospital) time(month)}

{pstd}Estimate the standard errors for the estimates of the previous 
model using bias-corrected cluster robust standard with 
Bell and McCaffrey degrees of freedom adjustment{p_end}
{phang2}
{cmd:. didregress (satis)(procedure), group(hospital) time(month) vce(hc2)}

{pstd}Use the {cmd:wildbootstrap()} option to obtain confidence intervals and
{it:p}-values{p_end}
{phang2}
{cmd:. didregress (satis)(procedure), group(hospital) time(month) wildbootstrap(rseed(111))}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse hospdd}{p_end}
{phang2}{cmd:. xtset hospital}

{pstd}
Estimate the average treatment effect of a new admissions procedure on the
satisfaction of patients subject to the new procedure{p_end}
{phang2}
{cmd:. xtdidregress (satis)(procedure), group(hospital) time(month)}

{pstd}Estimate the standard errors for the estimates of the previous model
using bias-corrected cluster robust standard with Bell and McCaffrey degrees
of freedom adjustment{p_end}
{phang2}
{cmd:. xtdidregress (satis)(procedure), group(hospital) time(month) vce(hc2)}

{pstd}Use the {cmd:wildbootstrap()} option to obtain confidence intervals and
{it:p}-values{p_end}
{phang2}
{cmd:. xtdidregress (satis)(procedure), group(hospital) time(month) wildbootstrap(rseed(111))}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:didregress} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(N)}}number of observations{p_end}
{synopt :{cmd:e(N_clust)}}number of clusters{p_end}
{synopt :{cmd:e(tmin)}}minimum of first observed treatment time across groups{p_end}
{synopt :{cmd:e(tmax)}}maximum  of first observed treatment time across groups{p_end}
{synopt :{cmd:e(N_reps)}}number of bootstrap replications{p_end}
{synopt :{cmd:e(df_r)}}residual degrees of freedom{p_end}
{synopt :{cmd:e(blocksize)}}block size used in wild bootstrap computations{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmd)}}{cmd:didregress}{p_end}
{synopt :{cmd:e(cmdline)}}command as typed{p_end}
{synopt :{cmd:e(depvar)}}name of outcome variable{p_end}
{synopt :{cmd:e(treatment)}}indicator for treated observations{p_end}
{synopt :{cmd:e(treatment_type)}}{cmd:binary} or {cmd:continuous}{p_end}
{synopt :{cmd:e(wtype)}}weight type{p_end}
{synopt :{cmd:e(wexp)}}weight expression{p_end}
{synopt :{cmd:e(wb_weight)}}wild bootstrap error weight{p_end}
{synopt :{cmd:e(datatype)}}data type{p_end}
{synopt :{cmd:e(groupvars)}}group variables{p_end}
{synopt :{cmd:e(clustvar)}}name of cluster variable{p_end}
{synopt :{cmd:e(timevar)}}time variable{p_end}
{synopt :{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt :{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt :{cmd:e(properties)}}{cmd:b V}{p_end}
{synopt :{cmd:e(estat_cmd)}}program used to implement {cmd:estat}{p_end}
{synopt :{cmd:e(predict)}}program used to implement {cmd:predict}{p_end}
{synopt :{cmd:e(marginsnotok)}}predictions disallowed by {cmd:margins}{p_end}
{synopt :{cmd:e(_contrast_not_ok)}}predictions disallowed by {cmd:contrast}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:e(b)}}coefficient vector{p_end}
{synopt :{cmd:e(V)}}variance-covariance matrix of the estimators{p_end}
{synopt :{cmd:e(group_count)}}matrix with number of groups and treatment time{p_end}
{synopt :{cmd:e(fwboot)}}wild bootstrap estimates{p_end}
{synopt :{cmd:e(wboot)}}wild bootstrap statistics and constraint{p_end}
{synopt :{cmd:e(aggmethod)}}aggregation method{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt :{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}

INCLUDE help rtable


{pstd}
{cmd:xtdidregress} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(N)}}number of observations{p_end}
{synopt :{cmd:e(N_clust)}}number of clusters{p_end}
{synopt :{cmd:e(tmin)}}minimum of first observed treatment time across groups{p_end}
{synopt :{cmd:e(tmax)}}maximum  of first observed treatment time across groups{p_end}
{synopt :{cmd:e(N_reps)}}number of bootstrap replications{p_end}
{synopt :{cmd:e(df_r)}}residual degrees of freedom{p_end}
{synopt :{cmd:e(blocksize)}}block size used in wild bootstrap computations{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmd)}}{cmd:xtdidregress}{p_end}
{synopt :{cmd:e(cmdline)}}command as typed{p_end}
{synopt :{cmd:e(depvar)}}name of outcome variable{p_end}
{synopt :{cmd:e(treatment)}}indicator for treated observations{p_end}
{synopt :{cmd:e(treatment_type)}}{cmd:binary} or {cmd:continuous}{p_end}
{synopt :{cmd:e(wtype)}}weight type{p_end}
{synopt :{cmd:e(wexp)}}weight expression{p_end}
{synopt :{cmd:e(wb_weight)}}wild bootstrap error weight{p_end}
{synopt :{cmd:e(datatype)}}data type{p_end}
{synopt :{cmd:e(groupvars)}}group variables{p_end}
{synopt :{cmd:e(clustvar)}}name of cluster variable{p_end}
{synopt :{cmd:e(panelvar)}}panel variable{p_end}
{synopt :{cmd:e(timevar)}}time variable{p_end}
{synopt :{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt :{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt :{cmd:e(properties)}}{cmd:b V}{p_end}
{synopt :{cmd:e(estat_cmd)}}program used to implement {cmd:estat}{p_end}
{synopt :{cmd:e(predict)}}program used to implement {cmd:predict}{p_end}
{synopt :{cmd:e(marginsnotok)}}predictions disallowed by {cmd:margins}{p_end}
{synopt :{cmd:e(_contrast_not_ok)}}predictions disallowed by {cmd:contrast}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:e(b)}}coefficient vector{p_end}
{synopt :{cmd:e(V)}}variance-covariance matrix of the estimators{p_end}
{synopt :{cmd:e(group_count)}}matrix with number of groups and treatment time{p_end}
{synopt :{cmd:e(fwboot)}}wild bootstrap estimates{p_end}
{synopt :{cmd:e(wboot)}}wild bootstrap statistics and constraint{p_end}
{synopt :{cmd:e(aggmethod)}}aggregation method{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt :{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}

INCLUDE help rtable


{marker references}{...}
{title:References}

{marker bellmccaffrey2002}{...}
{phang}
Bell, R. M., and D. F. McCaffrey. 2002. Bias reduction in standard errors
for linear regression with multi-stage
samples. {it:Survey Methodology} 28: 169-181.

{marker donaldlang2007}{...}
{phang}
Donald, S. G., and K. Lang. 2007. Inference with difference-in-differences and
other panel data. {it:Review of Economics and Statistics} 89: 221-233.
{browse "https://doi.org/10.1162/rest.89.2.221"}.
{p_end}
