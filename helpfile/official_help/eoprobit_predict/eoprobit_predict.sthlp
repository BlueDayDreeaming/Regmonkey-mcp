{smcl}
{* *! version 1.0.6  15mar2021}{...}
{viewerdialog "predict after eoprobit" "dialog eoprobit_p"}{...}
{viewerdialog "predict after xteoprobit" "dialog eoprobit_p"}{...}
{vieweralsosee "[ERM] eoprobit predict" "mansection ERM eoprobitpredict"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ERM] eoprobit" "help eoprobit"}{...}
{vieweralsosee "[ERM] eoprobit postestimation" "help eoprobit postestimation"}{...}
{viewerjumpto "Syntax" "eoprobit_predict##syntax"}{...}
{viewerjumpto "Description" "eoprobit_predict##description"}{...}
{viewerjumpto "Links to PDF documentation" "eoprobit_predict##linkspdf"}{...}
{viewerjumpto "Options for statistics" "eoprobit_predict##opts_stat"}{...}
{viewerjumpto "Options for asfmethod" "eoprobit_predict##opts_asf"}{...}
{viewerjumpto "Option for counterfactuals" "eoprobit_predict##opts_count"}{...}
{viewerjumpto "Example" "eoprobit_predict##example"}{...}
{p2colset 1 27 35 2}{...}
{p2col:{bf:[ERM] eoprobit predict} {hline 2}}predict after eoprobit and
xteoprobit{p_end}
{p2col:}({mansection ERM eoprobitpredict:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
You previously fit the model 

            {cmd:eoprobit y x1} ...{cmd:,} ...

{pstd}
The equation specified immediately after the {cmd:eoprobit} command
is called the main equation.  It is

            Pr(y_i=m) = Pr(c_{m-1} {ul:<} {bf:x}_i beta + e_i.{cmd:y} {ul:<} c_m)

{pstd}
Or perhaps you had panel data and you fit the model with {cmd:xteoprobit}
by typing

            {cmd:xteoprobit y x1} ...{cmd:,} ...

{pstd}
Then the main equation would be

{p 12 14 2}
            Pr(y_{ij}=m) = Pr(c_{m-1} {ul:<} {bf:x}_{ij}beta + u_{i}.{cmd:y} + v_{ij}.{cmd:y} {ul:<} c_m)

{pstd}
In either case, note that the equation produces a probability for each
ordered category recorded in {cmd:y}.  We will call the ordered categories
outcomes.  If there are M outcomes, a probability is produced for each
of m, m = 1 to M outcomes.  {cmd:predict} calculates predictions for the
probabilities in the main equation.  The other equations in the model are
called auxiliary equations or complications.  Our discussion follows the
cross-sectional case with a single error term, but it applies to the panel-data
case when we collapse the random effects and observation-level error terms,
e_{ij}.{cmd:y} = u_i.{cmd:y} + v_{ij}.{cmd:y}.

{pstd}
All predictions after {cmd:xteoprobit} assume the panel-level random effects
(u_i.{cmd:y}) are zero.  Put another way, predictions condition on
random effects being set to their mean.

{pstd}
The syntax of {cmd:predict} is

{p 8 16 2}
{cmd:predict} {dtype}
{c -(}{it:{help newvar}} {c |} {it:{help newvarlist##stub*:stub}}{cmd:*} {c |} {help varlist:{it:newvarlist}}{c )-} 
{ifin}
[{cmd:,}
{help eoprobit_predict##stdstatistics_options:{it:statistic}}
{help eoprobit_predict##asf_options:{it:asfmethod}}
{help eoprobit_predict##counterfactuals_options:{it:counterfactual}}]

{marker stdstatistics_options}{...}
{synoptset 25 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{syntab:Main}
{synopt :{opt pr}}probability of each outcome; the default{p_end}
{synopt :{opt xb}}linear prediction excluding all complications{p_end}
{synopt :{opt outlevel(#)}}calculate probability for m = {it:#} only{p_end}
{synoptline}
{p 4 6 2}
You specify one or M new variables with {cmd:pr}, where m is the number of
outcomes.  If you specify one new variable and you do not specify
{cmd:outlevel()}, then {cmd:outlevel(#1)} is assumed.{p_end}
{p 4 6 2}
You specify one new variable with {cmd:xb}.

{marker asf_options}{...}
{synopthdr:asfmethod}
{synoptline}
{syntab:Main}
{synopt :{opt asf}}average structural function; the default{p_end}
{synopt :{opt fixedasf}}fixed average structural function{p_end}
{synopt :{opt noasf}}no average structural function adjustment{p_end}
{synoptline}

{marker counterfactuals_options}{...}
{synopthdr:counterfactual}
{synoptline}
{syntab:Main}
{synopt :{opth targ:et(eoprobit_predict##valspecs:valspecs)}}specify counterfactuals{p_end}
{synoptline}

{marker valspecs}{...}
{phang}
{it:valspecs} specify the values for variables at which 
       predictions are to be evaluated.  Each {it:valspec} is of the 
       form

	  {it:varname} {cmd:=} {it:#}

	  {it:varname} {cmd:=} {cmd:(}{it:exp}{cmd:)}

	  {it:varname} {cmd:=} {it:othervarname}

{pmore}
For instance, {opt target(valspecs)} could be {cmd:target(w1=0)} or
{cmd:target(w1=0 w2=1)}.

{pstd}
Notes:

{phang2}
(1) {cmd:predict} can also calculate treatment-effect statistics.
      See {helpb erm_predict_treatment:[ERM] predict treatment}.

{phang2}
(2) {cmd:predict} can also make predictions for the other 
      equations in addition to the main-equation predictions 
      discussed here.  It can also compute some rarely used statistics.
      See {helpb erm_predict_advanced:[ERM] predict advanced}.


{marker description}{...}
{title:Description}

{pstd}
In this entry, we show how to create new variables containing
observation-by-observation predictions after fitting a model with
{cmd:eoprobit} or {cmd:xteoprobit}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ERM eoprobitpredictRemarksandexamples:Remarks and examples}

        {mansection ERM eoprobitpredictMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker opts_stat}{...}
{title:Options for statistics}

{dlgtab:Main}

{phang}
{opt pr},
the default, calculates the predicted probability for all 
outcomes or for a specific outcome. To compute probabilities
for all outcomes, you specify M new variables, where M
is the number of categories of the dependent variable.
Alternatively, you can specify {it:stub}{cmd:*}, in
which case {cmd:pr} will store predicted probabilities in variables
{it:stub}{cmd:1}, {it:stub}{cmd:2}, ..., {it:stub}M.  To compute the
probability for a specific outcome, you specify one new variable and,
optionally, the outcome value in option {cmd:outlevel()}; if you omit
{cmd:outlevel()}, the first outcome value, {cmd:outlevel(#1)}, is assumed.

{pmore}
In each observation, the predictions are the probabilities
conditioned on the covariates.  Results depend on how
complications are handled, which is determined by the
{help eoprobit_predict##asf_options:{it:asfmethod}} and 
{help eoprobit_predict##counterfactuals_options:{it:counterfactual}} options.

{phang}
{cmd:xb} specifies that the linear prediction be calculated
ignoring all complications.

{phang}
{opt outlevel(#)} specifies to calculate only the probability for outcome
m={it:#} rather than calculating M probabilities, one for each ordered
category (outcome) recorded in the dependent variable.  If you do not specify
this option and y records three outcomes, you type 

{phang3}
{cmd:. predict p1 p2 p3}

{pmore}
 to obtain the probabilities for each outcome.  If you want 
 only the probability of the third outcome, you can type 

{phang3}
{cmd:. predict p3, outlevel(#3)}

{pmore}
 If the third outcome corresponded to {cmd:y==3}, you could 
 instead type 

{phang3}
{cmd:. predict p3, outlevel(3)}

{pmore}
 If the third outcome corresponded to {cmd:y==57}, you could 
 instead type 

{phang3}
{cmd:. predict p3, outlevel(57)}

{pmore}
 Most users number the outcomes 1, 2, and 3.  Some users number 
 them 0, 1, and 2.  You could even number them 3, 5, and 57.
 Stata does not care how they are numbered.


{marker opts_asf}{...}
{title:Options for asfmethod}

{dlgtab:Main}

{phang}
{cmd:asf}, {cmd:fixedasf}, and {cmd:noasf} determine whether and how the
average structural function (ASF) of the specified statistic is computed.
These options are not allowed with {cmd:xb}.

{phang2}
{cmd:asf}, the default, calculates the ASF of the statistic.  Thus, the
default when no {it:statistic} is specified is the ASF of the probability of
one or more ordered categories (outcomes) recorded in the dependent variable.

{pmore2}
{cmd:asf} computes the statistic conditional on the errors of the endogenous
variable equations.  Put another way, it is the statistic accounting for
the correlation of the endogenous covariates with the errors of
the outcome equation.  Derivatives and contrasts based on {cmd:asf} have
a structural interpretation.  See
{helpb eoprobit postestimation##margins:margins} for computing derivatives and
contrasts.

{phang2}
{cmd:fixedasf} calculates a fixed ASF.  It is the
specified statistic computed using only the coefficients and variables of
the outcome equation.  {cmd:fixedasf} does not condition on the errors of
the endogenous variable equations.  Contrasts between two fixed
counterfactuals averaged over the whole sample have a potential-outcome
interpretation.  Intuitively, it is as if the values of the covariates
were fixed at a value exogenously by fiat.  See
{helpb eoprobit postestimation##margins:margins} for computing derivatives and
contrasts.

{pmore}
To be clear, derivatives and contrasts between two fixed counterfactuals using
the default {cmd:asf} option also have a potential-outcome interpretation.
And, unlike {cmd:fixedasf}, they retain that interpretation when computed over
subpopulations for both linear and nonlinear models.

{phang2}
{cmd:noasf} calculates the statistic using the linear prediction with no
adjustment.  For extended regression models, this is computationally
equivalent to {cmd:fixedasf}.  So {cmd:fixedasf} and {cmd:noasf} are
synonyms.


{marker opts_count}{...}
{title:Option for counterfactuals}

{dlgtab:Main}

{phang}
{opth target:(eoprobit_predict##valspecs:valspecs)} specifies counterfactual
predictions.  You specify a list of variables from the main equation and
values for them.  Those values override the values of the variables
calculating beta_0 + beta_1{cmd:x1}_i + ....  Use of {cmd:target()} is
discussed in
{mansection ERM eregresspredictRemarksandexamples:{it:Remarks and examples}}
of {bf:[ERM] eregress predict}.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. webuse womenhlth}{p_end}
{phang2}
{cmd:. eoprobit health i.exercise grade, endogenous(insured = grade i.workschool, probit)}{p_end}

{pstd}
Predict the probability of having excellent health, accounting for endogeneity
of {cmd:insured}{p_end}
{phang2}
{cmd:. predict exhlth, outlevel(5)}{p_end}
