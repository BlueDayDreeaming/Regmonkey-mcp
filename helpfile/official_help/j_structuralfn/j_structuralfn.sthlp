{smcl}
{* *! version 1.0.0  14apr2021}{...}
{vieweralsosee "[ERM] eintreg predict" "help eintreg predict"}{...}
{vieweralsosee "[ERM] eintreg postestimation" "help eintreg postestimation"}{...}
{vieweralsosee "[ERM] eoprobit predict" "help eoprobit predict"}{...}
{vieweralsosee "[ERM] eoprobit postestimation" "help eoprobit postestimation"}{...}
{vieweralsosee "[ERM] eprobit predict" "help eprobit predict"}{...}
{vieweralsosee "[ERM] eprobit postestimation" "help eprobit postestimation"}{...}
{vieweralsosee "[ERM] eregress predict" "help eregress predict"}{...}
{vieweralsosee "[ERM] eregress postestimation" "help eregress postestimation"}{...}
{title:Structural function interpretation}

{pstd}
For derivatives and contrasts to have an average structural function
interpretation, they must be computed conditioning on the value of the
residuals.  For this to be true, all instrumental variables and endogenous
variables must be set to their original values for the residual computation
using the {cmd:base()} or {cmd:target()} option.

{pstd}
For derivatives and contrasts to have a fixed average structural function
interpretation, the correlations that give rise to endogeneity must be fixed
to zero.  You may do this using the {cmd:fix()} or {cmd:target()} option.

{pstd}
If your specification satisfies either of the conditions above, the results
from {cmd:margins} have a structural function interpretation.  Otherwise, they
do not.  You may use the default {cmd:asf} prediction to get an average
structural function interpretation or {cmd:fixedasf} for a fixed average
structural function interpretation.

{pstd}
For a more detailed discussion about structural functions and their 
interpretation, see
{it:{mansection ERM Intro7Remarksandexamples:Remarks and examples}}
in {bf:[ERM] Intro 7}.
{p_end}
