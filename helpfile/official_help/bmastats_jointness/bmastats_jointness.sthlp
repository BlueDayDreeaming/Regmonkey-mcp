{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmastats jointness" "dialog bmastats_jointness"}{...}
{vieweralsosee "[BMA] bmastats jointness" "mansection BMA bmastatsjointness"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmastats" "help bmastats"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmastats_jointness##syntax"}{...}
{viewerjumpto "Menu" "bmastats_jointness##menu"}{...}
{viewerjumpto "Description" "bmastats_jointness##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmastats_jointness##linkspdf"}{...}
{viewerjumpto "Options" "bmastats_jointness##options"}{...}
{viewerjumpto "Examples" "bmastats_jointness##examples"}{...}
{viewerjumpto "Stored results" "bmastats_jointness##results"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[BMA] bmastats jointness} {hline 2}}Jointness measures for predictors after BMA regression{p_end}
{p2col:}({mansection BMA bmastatsjointness:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmastats} {opt joint:ness}
{varlist} [{cmd:,}
{help bmastats_jointness##jointopts:{it:jointopts}}
{opt freq:uency}]

{marker jointopts}{...}
{synoptset 15}
{synopthdr:jointopts}
{synoptline}
{synopt :{opt all}}all available jointness measures; default with two predictors{p_end}
{synopt :{opt dw:eeks}}Doppelhofer-Weeks measure; default with more than two predictors{p_end}
{synopt :{opt ls:teel1}}Ley-Steel type 1 measure{p_end}
{synopt :{opt lsteel2}}Ley-Steel type 2 measure{p_end}
{synopt :{opt yul:eq}}Yule's {it:Q} measure{p_end}
{synopt :{opt yuleqm}}modified Yule's {it:Q} measure; available only with sampling and requires option {opt frequency}{p_end}
{synopt :{opt ls1}}synonym for {opt lsteel1}{p_end}
{synopt :{opt ls2}}synonym for {opt lsteel2}{p_end}
{synopt :{opt yq}}synonym for {opt yuleq}{p_end}
{synopt :{opt yqm}}synonym for {opt yuleqm}{p_end}
{synoptline}
{p 4 6 2}
{opt collect} is allowed; see {help prefix}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Jointness measures}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmastats jointness} reports various jointness measures between pairs of
predictors after the {helpb bmaregress} command.  These jointness measures
assess the degree of inclusion dependency between two predictors across the
models visited by {cmd:bmaregress}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmastatsjointnessQuickstart:Quick start}

        {mansection BMA bmastatsjointnessRemarksandexamples:Remarks and examples}

        {mansection BMA bmastatsjointnessMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt all} computes and reports all available jointness measures.  This is the
default for two predictors.  If more than two predictors are specified,
one table for each measure is reported.

{phang}
{opt dweeks} computes and reports the Doppelhofer-Weeks measure.  This is the
default when more than two predictors are specified.  {cmd:dw} is a synonym
for {opt dweeks}.

{phang}
{opt lsteel1} computes and reports the Ley-Steel type 1 measure.  {cmd:ls1} is
a synonym for {opt lsteel1}.

{phang}
{opt lsteel2} computes and reports the Ley-Steel type 2 measure.  {cmd:ls2} is
a synonym for {opt lsteel2}.

{phang}
{opt yuleq} computes and reports Yule's {it:Q} measure.  {cmd:yq} is a synonym
for {cmd:yuleq}.

{phang}
{cmd:yuleqm} computes and reports the modified Yule's {it:Q} measure.
{cmd:yqm} is a synonym for {cmd:yuleqm}.  This measure is available only with
sampling and requires that you also specify option {cmd:frequency}.

{phang}
{cmd:frequency} specifies that frequency estimates of posterior model
probabilities (PMPs) based on Markov chain Monte Carlo be
used in computations.  These estimates are available only with sampling
methods, when MCMC sample is available.  That is, they are not available
with model enumeration.  With a {help bma_glossary##fixedg:fixed {it:g}},
analytical PMPs are used in computations by default.  With a
{help bma_glossary##randomg:random {it:g}}, analytical PMPs are not available,
and thus frequency PMPs are used (option {cmd:frequency} is implied).


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse econgrowth}{p_end}
{phang2}{cmd:. bmaregress gdpgrowth abslat-lifeexp, rseed(18)}

{pstd}Compute all available jointness measures for predictors {cmd:gdp60} and {cmd:confucian}{p_end}
{phang2}{cmd:. bmastats jointness gdp60 confucian}

{pstd}Compute Ley–Steel type 2 pairwise jointness measure for predictors
{cmd:gdp60}, {cmd:confucian}, and {cmd:lifeexp}{p_end}
{phang2}{cmd:. bmastats jointness gdp60 confucian lifeexp, lsteel2}

{pstd}Use frequency PMPs and compute all jointness measures, including
modified Yule's Q{p_end}
{phang2}{cmd:. bmastats jointness gdp60 confucian lifeexp, frequency all}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bmastats jointness} stores the following in {cmd:r()} with two predictors:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(dw)}}Doppelhofer-Weeks measure{p_end}
{synopt :{cmd:r(ls1)}}Ley-Steel type 1 measure{p_end}
{synopt :{cmd:r(ls2)}}Ley-Steel type 2 measure{p_end}
{synopt :{cmd:r(yq)}}Yule's {it:Q} measure{p_end}
{synopt :{cmd:r(yqm)}}modified Yule's {it:Q} measure (when available){p_end}
{synopt :{cmd:r(p00)}}posterior probability of excluding both predictors{p_end}
{synopt :{cmd:r(p01)}}posterior probability of including only the second predictor{p_end}
{synopt :{cmd:r(p10)}}posterior probability of including only the first predictor{p_end}
{synopt :{cmd:r(p11)}}posterior probability of including both predictors{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(varnames)}}names of specified variables{p_end}
{synopt :{cmd:r(pmptype)}}{cmd:analytical} or {cmd:frequency}{p_end}


{pstd}
{cmd:bmastats jointness} stores the following in {cmd:r()} with more than two
predictors:

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(varnames)}}names of specified variables{p_end}
{synopt :{cmd:r(pmptype)}}{cmd:analytical} or {cmd:frequency}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(dwmat)}}Doppelhofer-Weeks measures{p_end}
{synopt :{cmd:r(ls1mat)}}Ley-Steel type 1 measures{p_end}
{synopt :{cmd:r(ls2mat)}}Ley-Steep type 2 measures{p_end}
{synopt :{cmd:r(yqmat)}}Yule's {it:Q} measures{p_end}
{synopt :{cmd:r(yqmmat)}}modified Yule's {it:Q} measures (when available){p_end}
{p2colreset}{...}
