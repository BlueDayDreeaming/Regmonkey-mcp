{smcl}
{* *! version 1.0.7  15mar2021}{...}
{viewerdialog "predict after eprobit" "dialog eprobit_p"}{...}
{viewerdialog "predict after xteprobit" "dialog eprobit_p"}{...}
{vieweralsosee "[ERM] eprobit predict" "mansection ERM eprobitpredict"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ERM] eprobit" "help eprobit"}{...}
{vieweralsosee "[ERM] eprobit postestimation" "help eprobit postestimation"}{...}
{viewerjumpto "Syntax" "eprobit_predict##syntax"}{...}
{viewerjumpto "Description" "eprobit_predict##description"}{...}
{viewerjumpto "Links to PDF documentation" "eprobit_predict##linkspdf"}{...}
{viewerjumpto "Options for statistics" "eprobit_predict##opts_stat"}{...}
{viewerjumpto "Options for asfmethod" "eprobit_predict##opts_asf"}{...}
{viewerjumpto "Option for counterfactuals" "eprobit_predict##opts_count"}{...}
{viewerjumpto "Example" "eprobit_predict##example"}{...}
{p2colset 1 26 35 2}{...}
{p2col:{bf:[ERM] eprobit predict} {hline 2}}predict after eprobit and xteprobit{p_end}
{p2col:}({mansection ERM eprobitpredict:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
You previously fit the model 

            {cmd:eprobit y x1} ...{cmd:,} ...

{pstd}
The equation specified immediately after the {cmd:eprobit} command
is called the main equation.  It is

            Pr(y_i) = Pr(beta_0 + beta_1{cmd:x1}_i + ... + e_i.{cmd:y} > 0)

{pstd}
Or perhaps you had panel data and you fit the model with {cmd:xteprobit}
by typing

            {cmd:xteprobit y x1} ...{cmd:,} ... 

{pstd}
Then the main equation would be

{p 12 14 2}
            Pr(y_{ij}) = Pr(beta_0 + beta_1 {cmd:x1}_{ij}
                  + ... + u_i.{cmd:y} + v_{ij}.{cmd:y} > 0)

{pstd}
In either case, {cmd:predict} calculates predictions for Pr({cmd:y})
in the main equation.  The other equations in the model are called auxiliary
equations or complications.  Our discussion follows the cross-sectional case
with a single error term, but it applies to the panel-data case when we
collapse the random effects and observation-level error terms,
e_{ij}.{cmd:y} = u_i.{cmd:y} + v_{ij}.{cmd:y}.

{pstd}
All predictions after {cmd:xteprobit} assume the panel-level random effects
(u_i.{cmd:y}) are zero.  Put another way, predictions condition on
random effects being set to their mean.

{pstd}
The syntax of {cmd:predict} is

{p 8 16 2}
{cmd:predict} {dtype} {newvar}
{ifin}
[{cmd:,}
{help eprobit_predict##stdstatistics_options:{it:statistic}}
{help eprobit_predict##asf_options:{it:asfmethod}}
{help eprobit_predict##counterfactuals_options:{it:counterfactual}}]

{marker stdstatistics_options}{...}
{synoptset 25 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{syntab:Main}
{synopt :{opt pr}}probability of a positive outcome; the default{p_end}
{synopt :{opt xb}}linear prediction excluding all complications{p_end}
{synoptline}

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
{synopt :{opth targ:et(eprobit_predict##valspecs:valspecs)}}specify counterfactuals{p_end}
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
(1) {opt predict} can also calculate treatment-effect statistics.
      See {helpb erm_predict_treatment:[ERM] predict treatment}.

{phang2}
(2) {opt predict} can also make predictions for the other 
      equations in addition to the main-equation predictions 
      discussed here.  It can also compute some rarely used statistics.
      See {helpb erm_predict_advanced:[ERM] predict advanced}.


{marker description}{...}
{title:Description}

{pstd}
In this entry, we show how to create new variables containing
observation-by-observation predictions after fitting a model with
{cmd:eprobit} and {cmd:xteprobit}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ERM eprobitpredictRemarksandexamples:Remarks and examples}

        {mansection ERM eprobitpredictMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker opts_stat}{...}
{title:Options for statistics}

{dlgtab:Main}

{phang}
{opt pr}, the default,
calculates the predicted probability of a positive outcome.  In each
observation, the prediction is the probability conditioned on the
covariates.  Results depend on how complications are handled, which is
determined by the
{help eprobit_predict##asf_options:{it:asfmethod}} and 
{help eprobit_predict##counterfactuals_options:{it:counterfactual}} options.

{phang}
{opt xb} specifies that the linear prediction be calculated 
ignoring all complications.


{marker opts_asf}{...}
{title:Options for asfmethod}

{dlgtab:Main}

{phang}
{cmd:asf}, {cmd:fixedasf}, and {cmd:noasf} determine whether and how the
average structural function (ASF) of the specified statistic is computed.
These options are not allowed with {cmd:xb}.

{phang2}
{cmd:asf}, the default, calculates the ASF of the statistic.  Thus, the
default when no {it:statistic} is specified is the ASF of the probability of a
positive outcome.

{pmore2}
{cmd:asf} computes the statistic conditional on the errors of the endogenous
variable equations.  Put another way, it is the statistic accounting for
the correlation of the endogenous covariates with the errors of
the outcome equation.  Derivatives and contrasts based on {cmd:asf} have
a structural interpretation.  See
{helpb eprobit_postestimation##margins:margins} for
computing derivatives and contrasts.

{phang2}
{cmd:fixedasf} calculates a fixed ASF.  It is the specified statistic computed
using only the coefficients and variables of the outcome equation.
{cmd:fixedasf} does not condition on the errors of the endogenous variable
equations.  Contrasts between two fixed counterfactuals averaged over the
whole sample have a potential-outcome interpretation.  Intuitively, it is as
if the values of the covariates were fixed at a value exogenously by fiat.
See {helpb eprobit_postestimation##margins:margins} for computing derivatives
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
{opth target:(eprobit_predict##valspecs:valspecs)} specifies counterfactual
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
{cmd:. eprobit graduate income i.roommate, endogenous(hsgpa = income i.hscomp)}{p_end}

{pstd}
Predict the probability of graduating, accounting for endogeneity of {cmd:hsgpa}{p_end}
{phang2}
{cmd:. predict gpahat}{p_end}
