{smcl}
{* *! version 1.0.0  14apr2023}{...}
{vieweralsosee "[BMA] BMA postestimation" "mansection BMA BMApostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] bmacoefsample" "help bmacoefsample"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] Intro" "mansection BMA Intro"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian postestimation"}{...}
{viewerjumpto "Description" "bma postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "bma postestimation##linkspdf"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[BMA] BMA postestimation} {hline 2}}Postestimation tools for Bayesian model averaging{p_end}
{p2col:}({mansection BMA BMApostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
The following Bayesian model averaging (BMA) postestimation commands are
available after {helpb bmaregress}:

{synoptset 24 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb bmacoefsample}}posterior samples of regression
coefficients{p_end}

{synopt :{helpb bmagraph}}graphical summaries{p_end}
{synopt :{helpb bmagraph pmp}}model-probability plots{p_end}
{synopt :{helpb bmagraph msize}}model-size distribution plots{p_end}
{synopt :{helpb bmagraph varmap}}variable-inclusion maps{p_end}
{synopt :{helpb bmagraph coefdensity}}coefficient posterior density
plots{p_end}

{synopt :{helpb bmastats}}summaries for models and predictors{p_end}
{synopt :{helpb bmastats models}}posterior model and variable-inclusion
summaries{p_end}
{synopt :{helpb bmastats msize}}model-size summary{p_end}
{synopt :{helpb bmastats pip}}posterior inclusion probabilities (PIPs) for
predictors{p_end}
{synopt :{helpb bmastats jointness}}jointness measures for predictors{p_end}
{synopt :{helpb bmastats lps}}log predictive-score{p_end}

{synopt :{helpb bmapredict}}BMA predictions{p_end}
{p2coldent:* {helpb estimates}}cataloging estimation results{p_end}
{synoptline}
{p 4 6 2}
* {cmd:estimates table}, {cmd:estimates stats}, 
and {cmd:estimates selected} are not appropriate with {cmd:bmaregress}
estimation results.

{pstd}
The following standard Bayesian postestimation commands are of particular
interest after {cmd:bmaregress} followed by {cmd:bmacoefsample} (see
{manhelp bmacoefsample BMA}):

{synoptset 24 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb bayesgraph}}graphical summaries and convergence diagnostics{p_end}
{synopt :{helpb bayesstats summary}}Bayesian summary statistics for model parameters and their functions{p_end}
{synopt :{helpb bayesstats ess}}effective sample sizes and related statistics{p_end}
{synopt :{helpb bayesstats ppvalues}}Bayesian predictive {it:p}-values{p_end}
{synopt :{helpb bayespredict}}Bayesian predictions{p_end}
{p2coldent:* {helpb estimates}}cataloging estimation results{p_end}
{synoptline}
{p 4 6 2}
* {cmd:estimates table}, {cmd:estimates stats}, 
and {cmd:estimates selected} are not appropriate with {cmd:bmacoefsample}
estimation results.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA BMApostestimationRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.
{p_end}
