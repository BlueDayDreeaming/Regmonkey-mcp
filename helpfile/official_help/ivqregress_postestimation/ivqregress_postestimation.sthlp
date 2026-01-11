{smcl}
{* *! version 1.0.0  22mar2023}{...}
{viewerdialog predict "dialog ivqregress_p"}{...}
{viewerdialog estat "dialog ivqregress_estat"}{...}
{vieweralsosee "[R] ivqregress postestimation" "mansection R ivqregresspostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] ivqregress" "help ivqregress"}{...}
{viewerjumpto "Postestimation commands" "ivqregress postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "ivqregress_postestimation##linkspdf"}{...}
{viewerjumpto "predict" "ivqregress postestimation##syntax_predict"}{...}
{viewerjumpto "margins" "ivqregress postestimation##syntax_margins"}{...}
{viewerjumpto "estat" "ivqregress postestimation##syntax_estat"}{...}
{viewerjumpto "Examples" "ivqregress postestimation##examples"}{...}
{viewerjumpto "Stored results" "ivqregress postestimation##results"}{...}
{viewerjumpto "References" "ivqregress postestimation##references"}{...}
{p2colset 1 34 36 2}{...}
{p2col:{bf:[R] ivqregress postestimation} {hline 2}}Postestimation tools for ivqregress{p_end}
{p2col:}({mansection R ivqregresspostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation commands are of special interest after
{cmd:ivqregress}:

{synoptset 20 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb ivqregress_postestimation##syntax_estat:estat coefplot}}plot coefficients and their confidence intervals at different quantiles{p_end}
{synopt :{helpb ivqregress_postestimation##syntax_estat:estat endogeffects}}perform tests of endogeneity{p_end}
{p2coldent:* {helpb ivqregress_postestimation##syntax_estat:estat dualci}}report dual confidence intervals for endogenous variable{p_end}
{p2coldent:* {helpb ivqregress_postestimation##syntax_estat:estat waldplot}}plot Wald statistics corresponding to each grid point{p_end}
{synoptline}
{p 4 6 2}
* {cmd:estat dualci} and {cmd:estat waldplot} work only after
{cmd:ivqregress iqr}.

{pstd}
The following postestimation commands are also available:

{synoptset 20}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_contrast
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_estimates
INCLUDE help post_etable
INCLUDE help post_forecast
INCLUDE help post_lincom
{synopt:{helpb ivqregress_postestimation##margins:margins}}marginal
        means, predictive margins, marginal effects, and average marginal
        effects{p_end}
INCLUDE help post_marginsplot
INCLUDE help post_nlcom
{synopt:{helpb ivqregress_postestimation##predict:predict}}{findalias p_ivqregress}{p_end}
INCLUDE help post_predictnl
INCLUDE help post_pwcompare
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R ivqregresspostestimationRemarksandexamples:Remarks and examples}

        {mansection R ivqregresspostestimationMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker syntax_predict}{...}
{marker predict}{...}
{title:Syntax for predict}

{p 8 16 2}
{cmd:predict}
{dtype}
{newvar}
{ifin}
[{cmd:,} {it:statistic}
{opt eq:uation}{cmd:(}[{it:eqno}]{cmd:)}]

{synoptset 17 tabbed}{...}
{synopthdr :statistic}
{synoptline}
{syntab :Main}
{synopt :{opt xb}}linear predictor; the default{p_end}
{synopt :{opt r:esiduals}}residuals{p_end}
{synoptline}
{p 4 6 2}
These statistics are available both in and out of sample; type {cmd:predict}
... {cmd:if} {cmd:e(sample)} ... if wanted only for the estimation sample.


INCLUDE help menu_predict


{marker des_predict}{...}
{title:Description for predict}

{pstd}
{cmd:predict} creates a new variable containing predictions such as
linear predictors and residuals.


{marker options_predict}{...}
{title:Options for predict}

{dlgtab:Main}

{phang}
{cmd:xb}, the default, calculates the linear predictor.

{phang}
{cmd:residuals} calculates the residuals, that is, y - xb.

{phang}
{cmd:equation(}[{it:eqno}]{cmd:)} specifies the equation to which you are
making the calculation.

{pmore}
{cmd:equation()} is filled in with one {it:eqno}.  {cmd:equation(#1)} would
mean that the calculation is to be made for the first equation,
{cmd:equation(#2)} would mean the second, and so on.  You could also refer to
the equations by their names.  {cmd:equation(p50)} would refer to the
equation named {cmd:p50} and {cmd:equation(p90)} to the equation named
{cmd:p90}.

{pmore}
If you do not specify {cmd:equation()}, results are the same as if you had
specified {cmd:equation(#1)}.


INCLUDE help syntax_margins

{synoptset 17}{...}
{synopthdr :statistic}
{synoptline}
{synopt :{opt xb}}linear predictor; the default{p_end}
{synopt :{opt r:esiduals}}not allowed with {cmd:margins}{p_end}
{synoptline}

INCLUDE help notes_margins


INCLUDE help menu_margins


{marker des_margins}{...}
{title:Description for margins}

{pstd}
{cmd:margins} estimates margins of response for linear predictors.


{marker syntax_estat}{...}
{title:Syntax for estat}

{pstd}Plot coefficients and their CIs at different quantiles

{p 8 16 2}
{opt estat} {opt coefplot}
[{help ivqregress_postestimation##varname:{it:varname}}]
[{cmd:,} {help ivqregress_postestimation##coefplotopts:{it:coefplot_options}}]


{pstd}Perform tests of endogeneity

{p 8 16 2}
{opt estat} {opt endogef:fects}
[{help ivqregress_postestimation##varlist:{it:varlist}}]
[{cmd:,} {help ivqregress_postestimation##endogeffectsopts:{it:endogeffects_options}}]


{pstd}Report dual CIs for endogenous variable

{p 8 16 2}
{opt estat} {opt dualci}
[{cmd:,} {opt level(#)} {it:display_options}]


{pstd}Plot Wald statistics corresponding to each grid point

{p 8 16 2}
{opt estat} {opt waldplot}
[{cmd:,} {help ivqregress_postestimation##waldplotopts:{it:waldplot_options}}]


{marker varname}{...}
{phang}
{varname} is one of the endogenous regressors or exogenous variables specified
when fitting {cmd:ivqregress}.  By default, {it:varname} is the endogenous
variable specified with {cmd:ivqregress iqr} or the first endogenous variable
specified with {cmd:ivqregress smooth}.

{marker varlist}{...}
{phang}
{varlist} contains one or more of the endogenous variables specified when
fitting a model with {cmd:ivqregress}; the default is the first endogenous
variable.

{marker coefplotopts}{...}
{synoptset 25 tabbed}{...}
{synopthdr :coefplot_options}
{synoptline}
{synopt :{opt noci}}do not plot the CIs{p_end}
{synopt :{opt no2sls}}do not plot the 2SLS estimates{p_end}

{syntab:Plot}
{synopt :{help connect_options:{it:connect_options}}}change look of lines or connecting method{p_end}
{synopt :{help marker_options:{it:marker_options}}}change look of markers (color, size, etc.){p_end}

{syntab:CI plot}
{synopt :{opth ciopts:(area_options:area_options)}}affect rendition of the pointwise CIs{p_end}

{syntab:Line options}
{synopt :{opth lineop:ts(cline_options:cline_options)}}affect rendition of reference line identifying the 2SLS estimates{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in
{manhelpi twoway_options G-3}{p_end}
{synoptline}

{marker endogeffectsopts}{...}
{synoptset 25}{...}
{synopthdr :endogeffects_options}
{synoptline}
{synopt :{opt all}}test four hypotheses; the default{p_end}
{synopt :{opt noef:fect}}test of no effect{p_end}
{synopt :{opt cons:tant}}test of constant effect{p_end}
{synopt :{opt dom:inance}}test of stochastic dominance{p_end}
{synopt :{opt exog:eneity}}test of exogeneity{p_end}
{synopt :{opt l:evel(#)}}confidence level of a test; default is {cmd:level(95)}{p_end}
{synopt :{opt rseed(#)}}set random-number seed to {it:#}{p_end}
{synopt :{opt reps(#)}}perform {it:#} bootstrap replications; default is {cmd:reps(100)}{p_end}
{synoptline}

{marker waldplotopts}{...}
{synoptset 25 tabbed}{...}
{synopthdr:waldplot_options}
{synoptline}
{synopt :{opt q:uantile(#)}}plot Wald statistics for the {it:#}th quantile estimation{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}

{syntab:Plot}
{synopt :{help connect_options:{it:connect_options}}}change look of lines or connecting method{p_end}
{synopt :{help marker_options:{it:marker_options}}}change look of markers (color, size, etc.){p_end}

{syntab:CI plot}
{synopt :{opth ciopts:(area_options:area_options)}}affect rendition of the dual CI plot{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in
{manhelpi twoway_options G-3}{p_end}
{synoptline}


INCLUDE help menu_estat


{marker des_estat}{...}
{title:Description for estat}

{pstd} 
{cmd:estat coefplot} plots the estimated coefficients and their confidence
intervals (CIs) after {cmd:ivqregress}.

{pstd}
{cmd:estat endogeffects} tests four hypotheses for the coefficients on the
endogenous variables; see
{help ivqregress_postestimation##chernozhukovhansen2006:Chernozhukov and Hansen (2006)}.
In particular, {cmd:estat endogeffects} provides tests for the following
null hypotheses:

{p 8 11 2}
1. No effect: the endogenous variables do not affect the
  outcome variable.

{p 8 11 2}
2. Constant effect: the effects of the endogenous variables do not vary across
  estimated quantiles.
 
{p 8 11 2}
3. Dominance: the effects of the endogenous variables are greater than 0 
  across estimated quantiles.

{p 8 11 2}
4. Exogeneity: the variables are exogenous instead of endogenous.

{pstd}
{cmd:estat dualci} computes the dual CIs for the coefficients on
the endogenous variable (one for each quantile) after {cmd:ivqregress iqr}; see
{help ivqregress_postestimation##chernozhukovhansen2008:Chernozhukov and Hansen (2008)}.
The dual CI is robust to the weak instruments, and it is
usually wider than the traditional CI.

{pstd}
{cmd:estat waldplot} plots the Wald statistic corresponding to each grid point
after {cmd:ivqregress iqr}.


{title:Options for estat}

{pstd}
Options for {cmd:estat} are presented under the following headings:

        {help ivqregress postestimation##options_estat_coefplot:Options for estat coefplot}
        {help ivqregress postestimation##options_estat_endogeffects:Options for estat endogeffects}
        {help ivqregress postestimation##options_estat_dualci:Options for estat dualci}
        {help ivqregress postestimation##options_estat_waldplot:Options for estat waldplot}


{marker options_estat_coefplot}{...}
    {title:Options for estat coefplot}

{phang}
{opt noci} removes plots of the pointwise CIs.  The default is to plot the CIs.

{phang}
{opt no2sls} removes the plot of the 2SLS estimates.  The default is to plot
the 2SLS reference line.

{dlgtab:Plot}

{phang}
{it:connect_options} specify how points on a graph are to be connected;
{manhelpi connect_options G-3}.

{phang}
{it:marker_options} affect the rendition of markers drawn at the plotted
points, including their shape, size, color, and outline; see
{manhelpi marker_options G-3}.

{dlgtab:CI plot}

{phang}
{opt ciopts(area_options)} affects rendition of the pointwise
CIs; see {manhelpi area_options G-3}.

{dlgtab:Line options}

{phang}
{opt lineopts(cline_options)} affects rendition of reference line
identifying the 2SLS estimates; see {manhelpi cline_options G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {opt by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).


{marker options_estat_endogeffects}{...}
    {title:Options for estat endogeffects}

{phang}
{opt all} provides tests for all the four hypotheses, which is the default.
If this option is specified with one of the options {cmd:noeffect},
{cmd:constant}, {cmd:dominance}, or {cmd:exogeneity}, then tests for all four
hypotheses will be performed.

{phang}
{opt noeffect} provides a test for the null hypothesis of no effect, that is,
a test that the specified endogenous variables do not affect the outcome
variable.

{phang}
{opt constant} provides a test for the null hypothesis of constant effect, 
that is, a test that the effects of the specified endogenous variables do not
vary across estimated quantiles.

{phang}
{opt dominance} provides a test for the null hypothesis of dominance, that is,
a test that the effects of the specified endogenous variables are greater than
0 across estimated quantiles.

{phang}
{opt exogeneity} provides a test for the null hypothesis of exogeneity, 
that is, a test that the specified variables are exogenous instead of
endogenous.

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for
CIs.  The default is {cmd:level(95)} or as set by {helpb set level}.

{phang}
{opt rseed(#)} sets the random-number seed.  Specifying this option makes the
results reproducible because the critical values are drawn from a bootstrap
sample.

{phang}
{opt reps(#)} specifies the number of bootstrap replications to get the
critical values of the test.  The default is {cmd:reps(100)}.


{marker options_estat_dualci}{...}
    {title:Options for estat dualci}

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for
the dual CIs.  The default is {cmd:level(95)} or as set by {helpb set level}.

INCLUDE help displayopts_list


{marker options_estat_waldplot}{...}
    {title:Options for estat waldplot}

{phang}
{opt quantile(#)} specifies to plot the Wald statistics for each grid points
in the {it:#}th quantile estimation; the default is the first equation.

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for
the dual CIs.  The default is {cmd:level(95)} or as set by {helpb set level}.

{dlgtab:Plot}

{phang}
{it:connect_options} specify how points on a graph are to be connected;
{manhelpi connect_options G-3}.

{phang}
{it:marker_options} affect the rendition of markers drawn at the plotted
points, including their shape, size, color, and outline; see
{manhelpi marker_options G-3}.

{dlgtab:CI plot}

{phang}
{opt ciopts(area_options)} affects rendition of the pointwise dual
CI plot; see {manhelpi area_options G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse assets2}{p_end}

{pstd}Use the IQR estimator to fit the median IVQR model and store the
results as {cmd:est_iqr}{p_end}
{phang2}{cmd:. ivqregress iqr assets (i.p401k = i.e401k) income age}
        {cmd:familysize i.married i.ira i.pension i.ownhome educ}{p_end}
{phang2}{cmd:. estimates store est_iqr}

{pstd}Obtain the dual CI that is robust to weak instruments for the 
coefficient on the endogenous variable{p_end}
{phang2}{cmd:. estat dualci}

{pstd}Use the SEE estimator to fit the IVQR model and store the
results as {cmd:est_smooth}{p_end}
{phang2}{cmd:. ivqregress smooth assets (i.p401k = i.e401k) income age}
        {cmd:familysize i.married i.ira i.pension i.ownhome educ}{p_end}
{phang2}{cmd:. estimates store est_smooth}

{pstd}Compare the coefficient on {cmd:p401k} between the SEE estimator
and the IQR estimator{p_end}
{phang2}{cmd:. estimates table est_iqr est_smooth, keep(i.p401k) se}

{pstd}Fit the IVQR model at multiple quantiles{p_end}
{phang2}{cmd:. ivqregress iqr assets (i.p401k = i.e401k) income age}
        {cmd:familysize i.married i.ira i.pension i.ownhome educ,}
	{cmd:quantile(10(10)90)}{p_end}

{pstd}Plot the trend of {cmd:p401k}'s treatment effect across quantiles{p_end}
{phang2}{cmd:. estat coefplot}

{pstd}Obtain the Kolmogorov–Smirnov statistic and the 95% critical value
for hypothesis regarding endogenous effects, specifying the {cmd:rseed()}
option for reproducibility
{p_end}
{phang2}{cmd:. estat endogeffects, rseed(12345671)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat endogeffects} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(chi2)}}chi-squared test statistic{p_end}
{synopt:{cmd:r(N_reps)}}number of replications{p_end}
{synopt:{cmd:r(level)}}confidence level{p_end}

{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:r(endog)}}tested endogenous regressors{p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(table)}}matrix containing test statistics and critical values{p_end}

{pstd}
{cmd:estat dualci} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{synopt:{cmd:r(level)}}confidence level for the dual CI{p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(table)}}matrix containing test statistics, {it:p}-values, and confidence errors, test statistics, {it:p}-values, and confidence intervals{p_end}
{p2colreset}{...}


{marker references}{...}
{title:References}

{marker chernozhukovhansen2006}{...}
{phang}
Chernozhukov, V., and C. B. Hansen. 2006. Instrumental quantile regression
inference for structural and treatment effect models.
{it:Journal of Econometrics} 132: 491–525.
{browse "https://doi.org/10.1016/j.jeconom.2005.02.009"}.

{marker chernozhukovhansen2008}{...}
{phang}
––––––. 2008. Instrumental variable quantile regression: A robust inference
approach. {it:Journal of Econometrics} 142: 379–398.
{browse "https://doi.org/10.1016/j.jeconom.2007.06.005"}.
{p_end}
