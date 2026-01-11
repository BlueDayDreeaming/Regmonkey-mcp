{smcl}
{* *! version 1.0.0  08apr2021}{...}
{vieweralsosee "[BAYES] bayesfcast" "mansection BAYES bayesfcast"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: var" "help bayes var"}{...}
{viewerjumpto "Syntax" "bayesfcast##syntax"}{...}
{viewerjumpto "Description" "bayesfcast##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesfcast##linkspdf"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[BAYES] bayesfcast} {hline 2}}Bayesian dynamic forecasts{p_end}
{p2col:}({mansection BAYES bayesfcast:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayesfcast} {it:subcommand} ... [{cmd:,} ...]

{synoptset 10}{...}
{synopthdr:subcommand}
{synoptline}
{synopt :{helpb bayesfcast compute:compute}}obtain dynamic forecasts{p_end}
{synopt :{helpb bayesfcast graph:graph}}graph dynamic forecasts obtained from {cmd:bayesfcast compute}{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:bayesfcast} can be used after {cmd:bayes: var}; see
{manhelp bayes_var BAYES:bayes: var}.


{marker description}{...}
{title:Description}

{pstd}
{opt bayesfcast}  computes and graphs Bayesian dynamic forecasts of the
endogenous variables after {cmd:bayes: var}.  {cmd:bayesfcast} has two
subcommands.  {cmd:bayesfcast compute} computes the posterior means or medians
of dynamic forecasts, posterior standard deviations, and credible intervals.
{cmd:bayesfcast graph} graphs Bayesian predictions, credible intervals, and
observed values.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesfcastQuickstart:Quick start}

{pstd}
The above sections are not included in this help file.
{p_end}
