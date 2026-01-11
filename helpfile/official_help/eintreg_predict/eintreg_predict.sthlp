{smcl}
{* *! version 1.0.6  15mar2021}{...}
{viewerdialog "predict after eintreg" "dialog eintreg_p"}{...}
{viewerdialog "predict after xteintreg" "dialog eintreg_p"}{...}
{vieweralsosee "[ERM] eintreg predict" "mansection ERM eintregpredict"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ERM] eintreg" "help eintreg"}{...}
{vieweralsosee "[ERM] eintreg postestimation" "help eintreg postestimation"}{...}
{viewerjumpto "Syntax" "eintreg_predict##syntax"}{...}
{viewerjumpto "Description" "eintreg_predict##description"}{...}
{viewerjumpto "Links to PDF documentation" "eintreg_predict##linkspdf"}{...}
{viewerjumpto "Options for statistics" "eintreg_predict##opts_stat"}{...}
{viewerjumpto "Options for asfmethod" "eintreg_predict##opts_asf"}{...}
{viewerjumpto "Option for counterfactuals" "eintreg_predict##opts_count"}{...}
{viewerjumpto "Example" "eintreg_predict##example"}{...}
{p2colset 1 26 35 2}{...}
{p2col:{bf:[ERM] eintreg predict} {hline 2}}predict after eintreg and
xteintreg{p_end}
{p2col:}({mansection ERM eintregpredict:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
You previously fit the model 

            {cmd:eintreg yl yu x1} ...{cmd:,} ...

{pstd}
The equation specified immediately after the {cmd:eintreg} command
is called the main equation.  It is

            {cmd:y}_i = beta_0 + beta_1{cmd:x1}_i + ... + e_i.{cmd:y}

{pstd}
where {cmd:yl}_i {ul:<} y_i {ul:<} {cmd:yu}_i.

{pstd}
Or perhaps you had panel data and you fit the model with {cmd:xteintreg}
by typing

            {cmd:xteintreg yl yu x1} ...{cmd:,} ...

{pstd}
Then the main equation would be

            {cmd:y}_{ij} = beta_0 + beta_1{cmd:x1}_{ij} + ... + u_i.{cmd:y} + v_{ij}.{cmd:y}

{pstd}
where {cmd:yl}_{ij} {ul:<} y_{ij} {ul:<} {cmd:yu}_{ij}.

{pstd}
In either case, {cmd:predict} calculates predictions for {cmd:y} in the main
equation.  The other equations in the model are called auxiliary equations or
complications.  Our discussion follows the cross-sectional case with a single
error term, but it applies to the panel-data case when we collapse the random
effects and observation-level error terms,
e_{ij}.{cmd:y} = u_i.{cmd:y} + v_{ij}.{cmd:y}.

{pstd}
All predictions after {cmd:xteintreg} assume the panel-level random effects
(u_i.{cmd:y}) are zero.  Put another way, predictions condition on
random effects being set to their mean.

{pstd}
The syntax of {cmd:predict} is

{p 8 16 2}
{cmd:predict} {dtype} {newvar}
{ifin}
[{cmd:,}
{help eintreg_predict##stdstatistics_options:{it:statistic}}
{help eintreg_predict##asf_options:{it:asfmethod}}
{help eintreg_predict##counterfactuals_options:{it:counterfactual}}]

{marker stdstatistics_options}{...}
{synoptset 25 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{syntab:Main}
{synopt :{opt m:ean}}linear prediction; the default{p_end}
{synopt :{opt xb}}linear prediction excluding all complications{p_end}
{synopt :{opt expm:ean}}expected value of exponential of the {cmd:mean};
E{c -(}exp({cmd:mean}){c )-}{p_end}
{synopt :{opt ys:tar(a,b)}}E(y*_j), y*_j = max{c -(}a, min(y_j, b){c )-}{p_end}
{synoptline}
{p 4 6 2}
{it:a} and {it:b} are numeric values, missing ({cmd:.}), or variable names.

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
{synopt :{opth targ:et(eintreg_predict##valspecs:valspecs)}}specify counterfactuals{p_end}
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
{cmd:eintreg} or {cmd:xteintreg}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ERM eintregpredictRemarksandexamples:Remarks and examples}

        {mansection ERM eintregpredictMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker opts_stat}{...}
{title:Options for statistics}

{dlgtab:Main}

{phang}
{opt mean}, the default,
specifies that the linear prediction be calculated.  In each
observation, the linear prediction is the expected value of the
dependent variable y conditioned on the covariates.
Results depend on how complications are handled, which is
determined by the
{help eintreg_predict##asf_options:{it:asfmethod}} and 
{help eintreg_predict##counterfactuals_options:{it:counterfactual}} options.

{phang}
{opt xb} specifies that the linear prediction be calculated 
ignoring all complications.  This prediction corresponds to 
what would be observed in data in which all the covariates in 
the main equation were exogenous.

{phang}
{opt expmean} calculates the expected value of the exponential of the mean.
This is particularly useful when the dependent variable is estimated
in the log metric but you want to express results in the natural
metric of the dependent variable.  {opt expmean} accounts for integrating
over the error when forming the expected value of the exponential of
the mean.  That expectation is not zero.

{pmore}
As with the nonexponentiated mean, results depend on how complications
are handled, which is determined by the
{help eintreg_predict##asf_options:{it:asfmethod}} and
{help eintreg_predict##counterfactuals_options:{it:counterfactual}} options.
So, by default, the exponential mean has a structural interpretation because
the default {cmd:asf} option has computed the average structural function of
the exponential mean.

{phang}
{opt ystar(a,b)}
specifies that the linear prediction be censored between 
{it:a} and {it:b}.  If {it:a} is missing ({cmd:.}), then 
{cmd:a} is treated as -infty.  If {it:b} is missing ({cmd:.}), then 
{it:b} is treated as +infty.  {it:a} and {it:b} can be 
specified as numeric values, missing ({cmd:.}), or variable names.

{pmore}
{opt ystar(a,b)} is often useful when calculating predictions or using
{helpb eintreg_postestimation##margins:margins} to form inferences because it
gives you predictions from the censored distribution rather than treating the
censoring as a nuisance and calculating predictions from the uncensored
distribution.

{pmore}
To obtain predictions using the censored distribution from your data,
you can use the same censoring limits you used when fitting the model.
For example, if you typed

            {cmd:. eintreg yl yu} ...

{pmore}
you can then type

            {cmd:. predict ystar, ystar(yl, yu)}

{pmore}
to obtain predictions based on the censored distribution corresponding with
your observed data.


{marker opts_asf}{...}
{title:Options for asfmethod}

{dlgtab:Main}

{phang}
{cmd:asf}, {cmd:fixedasf}, and {cmd:noasf} determine whether and how the
average structural function (ASF) of the specified statistic is computed.
These options are not allowed with {cmd:xb}.

{phang2}
{cmd:asf}, the default, calculates the ASF of the statistic.  Thus, the
default when no {it:statistic} is specified is the ASF of the linear
prediction.

{pmore2}
{cmd:asf} computes the statistic conditional on the errors of the endogenous
variable equations.  Put another way, it is the statistic accounting for
the correlation of the endogenous covariates with the errors of
the outcome equation.  Derivatives and contrasts based on {cmd:asf} have
a structural interpretation.  See
{helpb eintreg_postestimation##margins:margins} for computing derivatives and
contrasts.

{phang2}
{cmd:fixedasf} calculates a fixed ASF.  It is the specified statistic computed
using only the coefficients and variables of the outcome equation.
{cmd:fixedasf} does not condition on the errors of the endogenous variable
equations.  Contrasts between two fixed counterfactuals averaged over the
whole sample have a potential-outcome interpretation.  Intuitively, it is as
if the values of the covariates were fixed at a value exogenously by fiat.
See {helpb eintreg_postestimation##margins:margins} for computing derivatives
and contrasts.

{pmore}
To be clear, derivatives and contrasts between two fixed counterfactuals using
the default {cmd:asf} option also have a potential-outcome interpretation.
And, unlike {cmd:fixedasf}, they retain that interpretation when computed over
subpopulations for both linear and nonlinear models.

{phang2}
{cmd:noasf} calculates the statistic using the linear prediction with no
adjustment.  For extended regression models, this is computationally
equivalent to {cmd:fixedasf}.  So {cmd:fixedasf} and {cmd:noasf} are synonyms.


{marker opts_count}{...}
{title:Option for counterfactuals}

{dlgtab:Main}

{phang}
{opth target:(eintreg_predict##valspecs:valspecs)} specifies counterfactual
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
{cmd:. webuse class10}{p_end}
{phang2}
{cmd:. eintreg gpal gpau income, endogenous(hsgpa = income i.hscomp)}{p_end}

{pstd}
Predict college GPA, accounting for endogeneity of {cmd:hsgpa}{p_end}
{phang2}
{cmd:. predict gpahat}{p_end}
