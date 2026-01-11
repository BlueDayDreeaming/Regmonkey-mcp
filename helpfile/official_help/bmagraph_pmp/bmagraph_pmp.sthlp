{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmagraph pmp" "dialog bmagraph_pmp"}{...}
{vieweralsosee "[BMA] bmagraph pmp" "mansection BMA bmagraphpmp"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmastats models" "help bmastats models"}{...}
{vieweralsosee "[BMA] bmagraph" "help bmagraph"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmagraph_pmp##syntax"}{...}
{viewerjumpto "Menu" "bmagraph_pmp##menu"}{...}
{viewerjumpto "Description" "bmagraph_pmp##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmagraph_pmp##linkspdf"}{...}
{viewerjumpto "Options" "bmagraph_pmp##options"}{...}
{viewerjumpto "Examples" "bmagraph_pmp##examples"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[BMA] bmagraph pmp} {hline 2}}Model-probability plots after BMA regression{p_end}
{p2col:}({mansection BMA bmagraphpmp:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmagraph} {cmd:pmp} [{cmd:,} {it:options}]

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt top(#)}}show top {it:#} models with highest PMPs; default is 
{cmd:top(100)}{p_end}
{synopt :{opt cumul:ative}}display CPMPs instead of PMPs for plotted models{p_end}
{synopt :{opt pmpcut:off(#)}}do not show models with PMP less than {it:#}; default is {it:#} = 0{p_end}
{synopt :{opt maxmod:els(#)}}plot results for the first {it:#} models; default is {cmd:maxmodels(1000)}{p_end}
{synopt :{opth anlineopts:(cline_options:cline_options)}}affect rendition of analytical-PMP or harmonic-PMP line{p_end}
{synopt :[{cmd:no}]{cmd:freqline}}show or suppress frequency-PMP line{p_end}
{synopt :{opth freqlineopts:(cline_options:cline_options)}}affect rendition of frequency-PMP line{p_end}

{syntab:Line options}
{synopt :{it:{help cline_options}}}affect rendition of all plotted lines{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in {manhelpi twoway_options G-3}{p_end}

{synopt :{opt all}}plot all models{p_end}
{synoptline}
{p 4 6 2}
{cmd:all} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Model-probability plots}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmagraph pmp} provides graphical summary information for the models
visited by the {helpb bmaregress} command, including their posterior model
probabilities (PMPs) and cumulative PMPs (CPMPs).  This command is
useful for checking Markov chain Monte Carlo (MCMC) convergence of a
Bayesian model averaging (BMA) model.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmagraphpmpQuickstart:Quick start}

        {mansection BMA bmagraphpmpRemarksandexamples:Remarks and examples}

        {mansection BMA bmagraphpmpMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt top(#)} specifies that the top {it:#} models with highest PMPs
be shown.  By default, the top 100 are shown.  The maximum number of models
plotted is controlled by option {cmd:maxmodels()}.  Use {cmd:top()} in
combination with {cmd:maxmodels()}, if you need to plot more than 1,000
models.

{phang}
{opt cumulative} specifies that CPMPs be reported for the models instead of
the default PMPs.

{phang}
{opt pmpcutoff(#)} specifies that models with PMPs 
less than {it:#} should not be shown.  The default is {cmd:pmpcutoff(0)}.
This option is useful when there are many models with small PMPs.

{phang}
{opt maxmodels(#)} specifies the maximum number of models to be plotted.
The default is {cmd:maxmodels(1000)}.  When this option is specified
together with option {opt top(#1)}, the number of plotted models
is the minimum between {it:#} and {it:#1}.

{phang}
{opt anlineopts(cline_options)} affects the rendition of the
analytical-PMP line; see {manhelpi cline_options G-3}.  With a random {it:g},
this option affects the harmonic-PMP line, where the harmonic-mean
estimator is used to approximate the analytical PMPs.

{phang}
{opt freqline} and {opt nofreqline} show or suppress the frequency-PMP
line.  By default, the frequency-PMP line is shown when it is available.
Frequency-PMP line is not available with model enumeration, so
{cmd:nofreqline} is implied and {cmd:freqline} is ignored, if specified, in
that case.

{phang}
{opt freqlineopts(cline_options)} affects the rendition of the 
frequency-PMP line when it is available; see {manhelpi cline_options G-3}.
With model enumeration, this option is ignored if specified.

{dlgtab:Line options}

{phang}
{it:cline_options} affects the rendition of all plotted lines; see
{manhelpi cline_options G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).

{pstd}
The following option is available with {cmd:bmagraph pmp} but is not shown in
the dialog box:

{phang}
{opt all} specifies that all models, up to {cmd:maxmodels()}, be shown on the
plot.  This option may be useful when the number of visited models is small.
This option may not be specified together with {cmd:top()}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance, sampling rseed(18)}

{pstd}Compare analytical and frequency PMPs of the visited models{p_end}
{phang2}{cmd:. bmagraph pmp}
	
{pstd}Plot cumulative PMPs instead of PMPs{p_end}
{phang2}{cmd:. bmagraph pmp, cumulative}

{pstd}Plot analytical and frequency PMPs for models with PMP of 0.01 or above{p_end}
{phang2}{cmd:. bmagraph pmp, pmpcutoff(0.01)}
{p_end}
