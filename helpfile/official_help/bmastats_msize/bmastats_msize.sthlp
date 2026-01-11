{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmastats msize" "dialog bmastats_msize"}{...}
{vieweralsosee "[BMA] bmastats msize" "mansection BMA bmastatsmsize"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmagraph msize" "help bmagraph msize"}{...}
{vieweralsosee "[BMA] bmastats" "help bmastats"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmastats_msize##syntax"}{...}
{viewerjumpto "Menu" "bmastats_msize##menu"}{...}
{viewerjumpto "Description" "bmastats_msize##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmastats_msize##linkspdf"}{...}
{viewerjumpto "Option" "bmastats_msize##option"}{...}
{viewerjumpto "Example" "bmastats_msize##example"}{...}
{viewerjumpto "Stored results" "bmastats_msize##results"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[BMA] bmastats msize} {hline 2}}Model-size summary after BMA regression{p_end}
{p2col:}({mansection BMA bmastatsmsize:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmastats} {cmd:msize}
[{cmd:,} {opt cons:tant}]

{phang}
{opt collect} is allowed; see {help prefix}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Model-size summary}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmastats msize} provides a model-size summary after the 
{helpb bmaregress} command.  {cmd:bmastats msize} is useful to assess the
overall complexity of the models in Bayesian model averaging (BMA) weighted
by their prior and posterior model probabilities.  By comparing the overall
posterior model sizes with the prior model sizes, we can also assess the impact
of the data on the BMA analysis.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmastatsmsizeQuickstart:Quick start}

        {mansection BMA bmastatsmsizeRemarksandexamples:Remarks and examples}

        {mansection BMA bmastatsmsizeMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{dlgtab:Main}

{phang}
{opt constant} specifies that the constant term be included in model-size
computations.  By default, the constant term is not included.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance, sampling rseed(18)}

{pstd}Model-size analysis after BMA regression using MC3 sampling{p_end}
{phang2}{cmd:. bmastats msize}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bmastats msize} stores the following in {cmd:r()}: 

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(k_models)}}number of models{p_end}
{synopt :{cmd:r(msize_mean_prior)}}prior mean model size{p_end}
{synopt :{cmd:r(msize_mean_a)}}analytical posterior mean model size (not available with random {it:g}){p_end}
{synopt :{cmd:r(msize_mean_f)}} frequency posterior mean model size (not available with model enumeration){p_end}
{synopt :{cmd:r(constant)}}{cmd:1} if {cmd:constant} is specified; {cmd:0} otherwise{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(modelsize)}}model-size summary{p_end}
{p2colreset}{...}
