{smcl}
{* *! version 1.0.0  20feb2023}{...}
{viewerdialog predict "dialog ivfprobit_p"}{...}
{viewerdialog estat "dialog ivfprobit_estat"}{...}
{vieweralsosee "[R] ivfprobit postestimation" "mansection R ivfprobitpostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] ivfprobit" "help ivfprobit"}{...}
{viewerjumpto "Postestimation commands" "ivfprobit postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "ivfprobit_postestimation##linkspdf"}{...}
{viewerjumpto "predict" "ivfprobit postestimation##syntax_predict"}{...}
{viewerjumpto "margins" "ivfprobit postestimation##syntax_margins"}{...}
{viewerjumpto "estat" "ivfprobit postestimation##estat"}{...}
{viewerjumpto "Examples" "ivfprobit postestimation##examples"}{...}
{viewerjumpto "Stored results" "ivfprobit postestimation##results"}{...}
{p2colset 1 33 35 2}{...}
{p2col:{bf:[R] ivfprobit postestimation} {hline 2}}Postestimation tools for ivfprobit{p_end}
{p2col:}({mansection R ivfprobitpostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation commands are of special interest after
{cmd:ivfprobit}:

{synoptset 22}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb ivfprobit_postestimation##estat:estat correlation}}report the
correlation matrix of the errors of the dependent variable and the endogenous variables{p_end}
{synopt :{helpb ivfprobit_postestimation##estat:estat covariance}}report the
covariance matrix of the errors of the dependent variable and the endogenous variables{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
These commands are not appropriate after the {cmd:svy} prefix.{p_end}

{pstd}
The following standard postestimation commands are also available:

{synoptset 22 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_contrast
INCLUDE help post_estatic
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_svy_estat
INCLUDE help post_estimates
INCLUDE help post_etable
{p2col 5 29 31 2:* {bf:{help forecast}}}dynamic forecasts and simulations{p_end}
INCLUDE help post_lincom
{synopt:{helpb ivfprobit_postestimation##margins:margins}}marginal
	means, predictive margins, marginal effects, and average marginal
	effects{p_end}
INCLUDE help post_marginsplot
INCLUDE help post_nlcom
{synopt :{helpb ivfprobit postestimation##predict:predict}}{findalias p_ivfprobit}{p_end}
INCLUDE help post_predictnl
INCLUDE help post_pwcompare
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}
{p2colreset}{...}
{p 4 6 2}
* {cmd:forecast} is not appropriate with {cmd:svy} estimation results.{p_end}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R ivfprobitpostestimationRemarksandexamples:Remarks and examples}

        {mansection R ivfprobitpostestimationMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker syntax_predict}{...}
{marker predict}{...}
{title:Syntax for predict}

{p 8 16 2}
   {cmd:predict}
   [{it:type}]
   {newvar}
   {ifin}
   [{cmd:,}
{help ivfprobit postestimation##statistic:{it:statistic}}
{help ivfprobit postestimation##asf_options:{it:asfmethod}}]

{p 8 16 2}
{opt predict}
[{it:type}]
{c -(}{it:{help newvarlist##stub*:stub}}{cmd:*} |
{it:{help newvarlist}}{c )-}
{ifin}{cmd:,}
{opt sc:ores}


{marker statistic}{...}
{synoptset 17 tabbed}{...}
{synopthdr :statistic}
{synoptline}
{syntab :Main}
{synopt :{opt cm}}conditional mean; the default{p_end}
{synopt :{opt xb}}linear prediction{p_end}
{synopt :{opt stdp}}standard error of the linear prediction{p_end}
{synoptline}
{p 4 6 2}
These statistics are available both in and out of sample; type {cmd:predict}
... {cmd:if} {cmd:e(sample)} ... if wanted only for the estimation sample.

{marker asf_options}{...}
{synopthdr :asfmethod}
{synoptline}
{syntab :Main}
{synopt :{opt asf}}average structural function; the default{p_end}
{synopt :{opt fixedasf}}fixed average structural function{p_end}
{synoptline}
{p2colreset}{...}
 

INCLUDE help menu_predict


{marker des_predict}{...}
{title:Description for predict}

{pstd}
{cmd:predict} creates a new variable containing predictions such as
conditional means, linear predictions, and standard errors.


{marker options_predict}{...}
{title:Options for predict}

{dlgtab:Main}

{phang}
{opt cm}, the default, calculates the conditional mean.

{phang}
{opt xb} calculates the linear prediction.

{phang}
{opt stdp} calculates the standard error of the linear prediction.

{phang}
{opt asf} and {opt fixedasf} determine how the
average structural function (ASF) of the conditional mean is computed.
These options are not allowed with {opt xb} or {opt stdp}.

{phang2}
{opt asf} is the default estimator when the {opt cm}
statistic is specified.  {opt asf} computes the ASF of the conditional mean.
It is the prediction conditional on the errors of the endogenous variable 
equations.  Put another way, it is the conditional mean accounting for the 
correlation of the endogenous covariates with the errors of the main 
equation.  Derivatives and contrasts based on {cmd:asf} have a structural
interpretation.  See {helpb ivfprobit postestimation##margins:margins} below
for computing derivatives and contrasts.

{phang2}
{opt fixedasf} calculates a fixed ASF.  It is the prediction using only the
coefficients and variables of the outcome equation.  {cmd:fixedasf} does not
condition on the errors of the endogenous variable equations.  Contrasts
between two fixed counterfactuals averaged over the whole sample have a
potential-outcome interpretation.  Intuitively, it is as if the values of the
covariates were fixed at a value exogenously by fiat.  See
{helpb ivfprobit postestimation##margins:margins} below for computing
derivatives and contrasts.

{pmore}
To be clear, derivatives and contrasts between two fixed counterfactuals using
the default {cmd:asf} option also have a potential-outcome interpretation.
And, unlike {cmd:fixedasf}, they retain that interpretation when computed over
subpopulations for both linear and nonlinear models.

{phang}
{cmd:scores} calculates the equation-level score variables.

{pmore}
For models with one endogenous regressor, four new variables are created.

{pmore2}
The first new variable will contain the first derivative of the log
likelihood with respect to the probit equation.

{pmore2}
The second new variable will contain the first derivative of the log
likelihood with respect to the reduced-form equation for the endogenous
regressor.

{pmore2}
The third new variable will contain the first derivative of the log
likelihood with respect to atanh(rho).

{pmore2}
The fourth new variable will contain the first derivative of the log
likelihood with respect to ln(sigma).

{pmore}
For models with p endogenous regressors,
p + {c -(}(p + 1)(p + 2){c )-}/2
new variables are created.

{pmore2}
The first new variable will contain the first derivative of the log
likelihood with respect to the probit equation.

{pmore2}
The second through (p + 1)th new variables will contain the first
derivatives of the log likelihood with respect to the reduced-form
equations for the endogenous variables in the order they were specified
when {cmd:ivfprobit} was called.

{pmore2}
The remaining score variables will contain the partial derivatives of the
log likelihood with respect to s[2,1], s[3,1], ..., s[p+1,1], s[2,2],
..., s[p+1,2], ..., s[p+1,p+1], where s[m,n] denotes the (m,n) element
of the Cholesky decomposition of the error covariance matrix.


INCLUDE help syntax_margins

{synoptset 17 tabbed}{...}
{synopthdr :statistic}
{synoptline}
{syntab:Main}
{synopt :{opt cm}}conditional mean; the default{p_end}
{synopt :{opt xb}}linear prediction{p_end}
{synopt :{opt stdp}}not allowed with {opt margins}{p_end}
{synoptline}


INCLUDE help notes_margins


INCLUDE help menu_margins


{marker des_margins}{...}
{title:Description for margins}

{pstd}
{cmd:margins} estimates margins of response for linear predictions and
probabilities.


{marker estat}{...}
{title:Syntax for estat}

{pstd}
Correlation matrix

{p 8 26 2}
{cmd:estat} {opt cor:relation}
[{cmd:,}
   {opth bor:der(matlist##bspec:bspec)}
   {opt left(#)}
   {opth for:mat(%fmt)}]


{pstd}
Covariance matrix

{p 8 16 2}
{cmd:estat} {opt cov:ariance}
[{cmd:,}
   {opth bor:der(matlist##bspec:bspec)}
   {opt left(#)}
   {opth for:mat(%fmt)}]


{title:Description for estat}

{pstd}
{opt estat correlation} displays the correlation matrix of the errors of the
dependent variable and the endogenous variables.

{pstd}
{opt estat covariance} displays the covariance matrix of the errors of the
dependent variable and the endogenous variables.


INCLUDE help menu_estat


{title:Options for estat}

{dlgtab:Main}

{phang}
{opth border:(matlist##bspec:bspec)} sets the border style of the matrix
display.  The default is {cmd:border(all)}.

{phang}
{opt left(#)} sets the left indent of the matrix display.  The default
is {cmd:left(2)}.

{phang}
{opth format(%fmt)} specifies the format for displaying the individual
elements of the matrix.  The default is {cmd:format(%9.0g)}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse 401k}{p_end}
{phang2}{cmd:. ivfprobit prate c.ltotemp##c.ltotemp i.sole (mrate = c.age##c.age)}{p_end}

{pstd}Compute average marginal effect of {cmd:mrate}{p_end}
{phang2}{cmd:. margins, dydx(mrate) predict(cm)}{p_end}

{pstd}Display the correlation matrix of errors with a border at the top
and bottom of the matrix{p_end}
{phang2}{cmd:. estat correlation, border(rows)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat correlation} stores the following results in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Matrices}{p_end}
{synopt :{cmd:r(corr)}}correlation matrix of the errors{p_end}

{pstd}
{cmd:estat covariance} stores the following results in {cmd:r()}:

{p2col 5 20 24 2: Matrices}{p_end}
{synopt :{cmd:r(cov)}}covariance matrix of the errors{p_end}
{p2colreset}{...}
