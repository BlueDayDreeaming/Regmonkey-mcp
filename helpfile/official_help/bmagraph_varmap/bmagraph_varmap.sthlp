{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmagraph varmap" "dialog bmagraph_varmap"}{...}
{vieweralsosee "[BMA] bmagraph varmap" "mansection BMA bmagraphvarmap"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmastats models" "help bmastats models"}{...}
{vieweralsosee "[BMA] bmagraph" "help bmagraph"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmagraph_varmap##syntax"}{...}
{viewerjumpto "Menu" "bmagraph_varmap##menu"}{...}
{viewerjumpto "Description" "bmagraph_varmap##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmagraph_varmap##linkspdf"}{...}
{viewerjumpto "Options" "bmagraph_varmap##options"}{...}
{viewerjumpto "Examples" "bmagraph_varmap##examples"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[BMA] bmagraph varmap} {hline 2}}Variable-inclusion map after BMA regression{p_end}
{p2col:}({mansection BMA bmagraphvarmap:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:bmagraph} {cmd:varmap} [{cmd:,} {it:options}]


{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt top(#)}}show top {it:#} models with highest PMPs; default is {cmd:top(100)}{p_end}
{synopt :{opt pipcut:off(#)}}do not show predictors with PIP less than {it:#}; default is {it:#} = 0.01{p_end}
{synopt :{opt maxmod:els(#)}}plot results for the first {it:#} models; default is {cmd:maxmodels(1000)}{p_end}
{synopt :{opt equalw:idths}}request that equal-width model bars are displayed; default is widths proportional to PMP{p_end}
{synopt :{opt pmpnorm:alized}}show normalized PMP{p_end}
{synopt :{opth poscoefopts:(bmagraph_varmap##rbaropts:rbaropts)}}control the look of bars for positive coefficients{p_end}
{synopt :{opth negcoefopts:(bmagraph_varmap##rbaropts:rbaropts)}}control the look of bars for negative coefficients{p_end}
{synopt :{opth zerocoefopts:(bmagraph_varmap##rbaropts:rbaropts)}}control the look of bars for zero (not-included) coefficients{p_end}

{syntab:Range bar options}
{synopt :{help bmagraph_varmap##rbaropts:{it:rbaropts}}}control the look of all bars{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in {manhelpi twoway_options G-3}{p_end}

{synopt :{opt all}}plot all models{p_end}
{synoptline}
{p 4 6 2}
{cmd:all} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Variable-inclusion map}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmagraph varmap} produces a variable-inclusion map after the
{helpb bmaregress} command for top models ranked by the highest posterior
model probability (PMP), which include predictors with posterior inclusion
probability (PIP) above 0.01.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmagraphvarmapQuickstart:Quick start}

        {mansection BMA bmagraphvarmapRemarksandexamples:Remarks and examples}

        {mansection BMA bmagraphvarmapMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt top(#)} specifies that the top {it:#} models with the highest 
PMPs be shown.  By default, the top 100 are shown.  The maximum number of
models plotted is controlled by option {cmd:maxmodels()}.  Use {cmd:top()} in
combination with {cmd:maxmodels()}, if you need to plot more than 1,000
models.

{phang}
{opt pipcutoff(#)} specifies that predictors with PIPs
less than {it:#} not be shown.  The default is {cmd:pipcutoff(0.01)}.
This option is useful when there are many predictors with small PIPs.

{phang}
{opt maxmodels(#)} specifies the maximum number of models to be plotted.
The default is {cmd:maxmodels(1000)}.  When this option is specified
together with option {opt top(#1)}, the number of plotted models
is the minimum between {it:#} and {it:#1}.

{phang}
{cmd:equalwidths} specifies that all plotted model bars have equal widths.  By
default, the bar widths are proportional to PMPs.  This option may not be
specified together with {cmd:pmpnormalized}.

{phang}
{opt pmpnormalized} specifies that the model bar widths correspond to the
normalized PMPs of the plotted models instead of PMPs.  After
normalization, the plotted range of cumulative PMPs (CPMP) will be
between 0 and 1.  This option may not be specified together with option
{cmd:equalwidths}.

{phang}
{opt poscoefopts(rbaropts)}, {opt negcoefopts(rbaropts)}, and
{opt zerocoefopts(rbaropts)} control the look of bars for the positive,
negative, and zero (not-included) coefficients, respectively.  {it:rbaropts}
are any options as defined in {manhelpi barlook_options G-3}, and
{opt barwidth(#)}, {opt mwidth}, and {opth msize(markersizestyle)} as defined
in {helpb twoway rbar:[G-2] graph twoway rbar}.

{dlgtab:Range bar options}

{marker rbaropts}{...}
{phang}
{it:rbaropts} control the look of all bars.  {it:rbaropts} are any options as
defined in {manhelpi barlook_options G-3}, and {opt barwidth(#)}, {opt mwidth},
and {opth msize:(markersizestyle)} as defined in
{helpb twoway_rbar:[G-2] graph twoway rbar}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).

{pstd}
The following option is available with {cmd:bmagraph varmap} but is not
shown in the dialog box:

{phang}
{cmd:all} specifies that all models, up to {cmd:maxmodels()}, be shown on the
graph.  This option may be useful when the number of visited models is small.
This option may not be specified together with {cmd:top()}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance, sampling rseed(18)}

{pstd}Plot variable-inclusion map for the fitted model{p_end}
{phang2}{cmd:. bmagraph varmap}
	
{pstd}As above, but limit the plotted predictors to only those that have a PIP
of 0.1 or above{p_end}
{phang2}{cmd:. bmagraph varmap, pipcutoff(0.1)}

{pstd}Specify that bar widths be equal instead of being proportional to PMPs
by using option {cmd: equalwidth}, and specify a black bar color for the
coefficients that were not included{p_end}
{phang2}{cmd:. bmagraph varmap, equalwidth zerocoefopts(fcolor(black))}
{p_end}
