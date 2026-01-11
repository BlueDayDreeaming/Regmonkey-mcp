{smcl}
{* *! version 1.0.0  15apr2023}{...}
{vieweralsosee "[BMA] BMA commands" "mansection BMA BMAcommands"}{...}
{vieweralsosee "[BMA] Intro" "mansection BMA Intro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian commands" "help bayesian commands"}{...}
{viewerjumpto "Description" "bma_commands##description"}{...}
{viewerjumpto "Links to PDF documentation" "bma_commands##linkspdf"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[BMA] BMA commands} {hline 2}}Introduction to commands for Bayesian model averaging{p_end}
{p2col:}({mansection BMA BMAcommands:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
This entry describes a suite of commands to perform Bayesian model averaging
(BMA).  BMA is a statistical procedure that performs inference and computes
predictions by combining results from multiple models according to Bayesian
principles.  It accounts for model uncertainty and thus can provide more
reliable inference and prediction than traditional methods that choose one
model.  See
{mansection BMA IntroRemarksandexamplesBriefmotivation:{it:Brief motivation}}
in {bf:[BMA] Intro} for a quick overview of BMA.

{p2colset 9 33 35 2}{...}
{pstd}
{bf:Setup}

{p2col :{helpb splitsample}}split data into random samples for training, validation, and prediction{p_end}
{p2col :{helpb vl}}manage large variable lists conveniently{p_end}


{pstd}
{bf:Estimation}

{p2col :{helpb bmaregress}}BMA linear regression{p_end}
{p2col :{helpb bmacoefsample}}Posterior samples of regression coefficients{p_end}


{pstd}
{bf:Graphical commands}

{p2col :{helpb bmagraph}}Graphical summaries{p_end}
{p2col :{helpb bmagraph pmp}}Model-probability plots{p_end}
{p2col :{helpb bmagraph varmap}}Variable-inclusion maps{p_end}
{p2col :{helpb bmagraph msize}}Model-size distribution plots{p_end}
{p2col :{helpb bmagraph coefdensity}}Coefficient density plots{p_end}


{pstd}
{bf:Postestimation statistics}

{p2col :{helpb bmastats}}Posterior summaries{p_end}
{p2col :{helpb bmastats msize}}Model-size summary{p_end}
{p2col :{helpb bmastats models}}Posterior model and variable-inclusion summaries{p_end}
{p2col :{helpb bmastats pip}}Posterior inclusion probabilities for predictors{p_end}
{p2col :{helpb bmastats jointness}}Jointness measures for predictors{p_end}
{p2col :{helpb bmastats lps}}Log predictive-score{p_end}


{pstd}
{bf:Predictions}

{p2col :{helpb bmapredict}}BMA predictions{p_end}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA BMAcommandsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.
{p_end}
