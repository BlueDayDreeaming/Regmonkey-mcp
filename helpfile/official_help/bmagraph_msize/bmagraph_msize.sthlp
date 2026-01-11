{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmagraph msize" "dialog bmagraph_msize"}{...}
{vieweralsosee "[BMA] bmagraph msize" "mansection BMA bmagraphmsize"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmastats msize" "help bmastats msize"}{...}
{vieweralsosee "[BMA] bmagraph" "help bmagraph"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmagraph_msize##syntax"}{...}
{viewerjumpto "Menu" "bmagraph_msize##menu"}{...}
{viewerjumpto "Description" "bmagraph_msize##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmagraph_msize##linkspdf"}{...}
{viewerjumpto "Options" "bmagraph_msize##options"}{...}
{viewerjumpto "Examples" "bmagraph_msize##examples"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[BMA] bmagraph msize} {hline 2}}Model-size distribution plots after BMA regression{p_end}
{p2col:}({mansection BMA bmagraphmsize:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmagraph} {cmd:msize} [{cmd:,} {it:options}]

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt cons:tant}}include constant term in model-size computations; default is no constant{p_end}
{synopt :{opt noprior}}suppress prior model-size distribution shown by default{p_end}
{synopt :{opth priorlineopts:(cline_options:cline_options)}}affect rendition of prior line{p_end}
{synopt :{opth anlineopts:(cline_options:cline_options)}}affect rendition of analytical posterior line; ignored with random {it:g}{p_end}
{synopt :{opth freqlineopts:(cline_options:cline_options)}}affect rendition of frequency posterior line; ignored with model enumeration{p_end}
{synopt :{opth postlineopts:(cline_options:cline_options)}}affect rendition of all posterior lines{p_end}

{syntab:Line options}
{synopt :{it:{help cline_options}}}affect rendition of all plotted lines{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Model-size distributions}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmagraph msize} provides a graphical summary for the posterior and prior
model-size distributions after the {helpb bmaregress} command.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmagraphmsizeQuickstart:Quick start}

        {mansection BMA bmagraphmsizeRemarksandexamples:Remarks and examples}

        {mansection BMA bmagraphmsizeMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:constant} specifies that the constant term be included in model-size
computations.  By default, the constant term is not included.

{phang}
{cmd:noprior} specifies that the prior model-size distribution not be shown
on the plot.  It is shown by default.

{phang}
{opt priorlineopts(cline_options)} affects the rendition of the prior
line; see {manhelpi cline_options G-3}.

{phang}
{opt anlineopts(cline_options)} affects the rendition of the analytical
posterior line; see {manhelpi cline_options G-3}.  This option is ignored
for BMA models with a random {it:g}.

{phang}
{opt freqlineopts(cline_options)} affects the rendition of the 
frequency posterior line; see {manhelpi cline_options G-3}.  The frequency
model-size distribution is plotted whenever sampling is used.  This option is
ignored with model enumeration.

{phang}
{opt postlineopts(cline_options)} affects the rendition of the analytical and
frequency posterior lines; see {manhelpi cline_options G-3}.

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


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance, sampling rseed(18)}

{pstd}Plot prior and posterior model-size distributions{p_end}
{phang2}{cmd:. bmagraph msize}
	
{pstd}As above but suppress the prior distribution and use a dashed 
line pattern for the analytical line{p_end}
{phang2}{cmd:. bmagraph msize, noprior anlineopts(lpattern(dash))}
{p_end}
