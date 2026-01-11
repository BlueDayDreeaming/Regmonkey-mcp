{smcl}
{* *! version 1.0.0  12apr2023}{...}
{viewerdialog "bmagraph coefdensity" "dialog bmagraph_coefdensity"}{...}
{vieweralsosee "[BMA] bmagraph coefdensity" "mansection BMA bmagraphcoefdensity"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmagraph" "help bmagraph"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmagraph_coefdensity##syntax"}{...}
{viewerjumpto "Menu" "bmagraph_coefdensity##menu"}{...}
{viewerjumpto "Description" "bmagraph_coefdensity##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmagraph_coefdensity##linkspdf"}{...}
{viewerjumpto "Options" "bmagraph_coefdensity##options"}{...}
{viewerjumpto "Examples" "bmagraph_coefdensity##examples"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[BMA] bmagraph coefdensity} {hline 2}}Regression coefficient density plots after BMA regression{p_end}
{p2col:}({mansection BMA bmagraphcoefdensity:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Density plot for one coefficient

{p 8 16 2}
{cmd:bmagraph} {opt coefdens:ity}
{cmd:{c -(}}{it:coef}{cmd:{c )-}}
[{cmd:,} {help bmagraph_coefdensity##singleopts:{it:singleopts}}]


{pstd}
Density plot for multiple coefficients

{p 8 16 2}
{cmd:bmagraph} {opt coefdens:ity}
{it:coefspec} [{cmd:,} {help bmagraph_coefdensity##multiopts:{it:multiopts}}]


{pstd}
Density plot for all coefficients

{p 8 16 2}
{cmd:bmagraph} {opt coefdens:ity} {cmd:_all}
[{cmd:,} {help bmagraph_coefdensity##multiopts:{it:multiopts}}]


{phang}
{it:coef} is an unabbreviated name of the variable or a factor level used in
the {cmd:bmaregress} model.  {it:coefspec} may be a regression coefficient
{cmd:{c -(}}{it:coef}{cmd:{c )-}}, a list of coefficients
{cmd:{c -(}}{it:coef1}{cmd:{c )-}}, {cmd:{c -(}}{it:coef2}{cmd:{c )-}}, etc.,
or, equivalently, {cmd:{c -(}}{it:coef1} {it:coef2} ...{cmd:{c )-}}.
{cmd:_all} refers to all regression coefficients.


{marker singleopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:singleopts}
{synoptline}
{syntab:Main}
{synopt :{opt analyt:ic}}plot analytical posterior density; default for fixed {it:g}{p_end}
{synopt :{opt mcmcsamp:le}}plot MCMC-sample posterior density; only choice for random {it:g}{p_end}
{synopt :{opt name(name, ...)}}specify name of graph{p_end}
{synopt :{opt sav:ing}{cmd:(}{it:{help filename}}{cmd:,} ...{cmd:)}}save graph in file{p_end}
{synopt :[{cmd:no}]{opt przero:line}}plot or hide vertical line for probability mass at zero{p_end}
{synopt :{opth przerolineopt:(line_options)}}affect rendition of vertical line for probability mass at zero{p_end}

{syntab:Density options}
{synopt :{helpb bmagraph_coefdensity##densopts:{it:densopts}}}density plot options{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()}, {cmd:name()}, and {cmd:saving()} documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}

{marker multiopts}{...}
{synopthdr:multiopts}
{synoptline}
{syntab:Main}
{synopt :{opt analyt:ic}}plot analytical posterior density; default for fixed {it:g}{p_end}
{synopt :{opt mcmcsamp:le}}plot MCMC-sample posterior density; only choice for random {it:g}{p_end}
{synopt :{opt name}{cmd:(}{it:{help bmagraph_coefdensity##namespec:namespec}}{cmd:,} ....{cmd:)}}specify names of graphs{p_end}
{synopt :{opt sav:ing}{cmd:(}{it:{help bmagraph_coefdensity##filespec:filespec}}{cmd:,} ...{cmd:)}}save graphs in files{p_end}
{synopt :[{ul:{cmd:no}}]{opt przero:lines}}plot or hide vertical lines for probability mass at zero{p_end}
{synopt :{opth przerolineopts:(line_options)}}affect rendition of all vertical lines for probability mass at zero{p_end}
{synopt :{cmd:przeroline}{it:#}{cmd:opts(}{it:{help line_options}}{cmd:)}}affect rendition of {it:#}th vertical line for probability mass at zero{p_end}
{synopt :{cmd:combine}[{cmd:(}{it:{help graph_combine##options:grcombineopts}}{cmd:)}]}display plots on one graph{p_end}

{syntab:Density options}
{synopt :{opth dens#opts:(bmagraph_coefdensity##densopts:densopts)}}density options for {it:#}th plot{p_end}
{synopt :{helpb bmagraph_coefdensity##densopts:{it:densopts}}}density options for all plots{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()}, {cmd:name()}, and {cmd:saving()} documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Coefficient densities}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmagraph coefdensity} provides posterior density plots for regression
coefficients after the {helpb bmaregress} command.  This command is useful
for exploratory analysis of regression coefficients.  For a given predictor,
{cmd:bmagraph coefdensity} shows the posterior probability of that predictor
not being included in a model and, separately, the smooth density of its
coefficient conditional on the predictor being included.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmagraphcoefdensityQuickstart:Quick start}

        {mansection BMA bmagraphcoefdensityRemarksandexamples:Remarks and examples}

        {mansection BMA bmagraphcoefdensityMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:analytic} specifies that the density be computed analytically.  This is
the default for models with a fixed {it:g} and is not available for models with
a random {it:g}.  This option may not be specified together with option
{cmd:mcmcsample}.

{phang}
{cmd:mcmcsample} specifies that the density be estimated from a Markov chain
Monte Carlo (MCMC) sample of coefficients.  This option uses an MCMC sample
generated by the {helpb bmacoefsample} command and may not be specified
together with option {cmd:analytic}.  This is the only choice for models with a
random {it:g}; that is, option {cmd:mcmcsample} is implied with a random
{it:g}.  With a fixed {it:g}, if an MCMC sample is not available, option
{cmd:mcmcsample} is not allowed.  You must use {cmd:bmacoefsample} to generate
an MCMC sample to produce coefficient density graphs based on sample estimates.

{marker namespec}{...}
{phang}
{cmd:name(}{it:namespec}[{cmd:,} {cmd:replace}]{cmd:)} specifies the name of
the graph or multiple graphs.  See {manhelpi name_option G-3} for a single
graph.  If multiple graphs are produced, then the argument of {cmd:name()} is
either a list of names or {it:stub}, in which case graphs are named
{it:stub}{cmd:1}, {it:stub}{cmd:2}, and so on.  With multiple graphs, if
{cmd:name()} is not specified, {cmd:name(Graph__}{it:#}{cmd:, replace)} is
assumed; thus, the produced graphs may be replaced by subsequent {cmd:bmagraph}
commands.

{phang2}
The {cmd:replace} suboption causes existing graphs with the specified name or
names to be replaced.

{marker filespec}{...}
{phang}
{cmd:saving(}{it:filespec}[{cmd:,} {cmd:replace}]{cmd:)} specifies the filename
or filenames to use to save the graph or multiple graphs to disk.  See
{manhelpi saving_option G-3} for a single graph.  If multiple graphs are
produced, then the argument of {cmd:saving()} is either a list of filenames or
{it:stub}, in which case graphs are saved with filenames {it:stub}{cmd:1},
{it:stub}{cmd:2}, and so on.

{phang2}
The {cmd:replace} suboption specifies that the file (or files) may be replaced
if it already exists.

{phang}
{cmd:przerolines} and {cmd:noprzerolines} show or hide the vertical lines
for probability mass at zero.  By default, the lines are shown.

{phang}
{opt przerolineopts(line_options)} and
{cmd:przeroline}{it:#}{cmd:opts(}{it:line_options}{cmd:)} affect the rendition
of the vertical lines for probability mass at zero; see
{manhelpi line_options G-3}.  {cmd:przerolineopts()} controls the look of all
vertical lines but may be overridden for specific lines by using the respective
options {cmd:przeroline}{it:#}{cmd:opts()}.

{phang}
{cmd:combine}[{cmd:(}{it:grcombineopts}{cmd:)}] specifies the display of all
plots of coefficients as subgraphs on one graph.  By default, a separate graph
is produced for each plot when multiple coefficients are specified.

{phang2}
{it:grcombineopts} is any of the options documented in
{manhelp graph_combine G-2:graph combine}.

{dlgtab:Density options}

{phang}
{cmd:dens}{it:#}{cmd:opts(}{it:{help bmagraph_coefdensity##densopts:densopts}}{cmd:)}
specifies density options for the {it:#}th density plot.

{marker densopts}{...}
{phang}
{it:densopts} specify options for the (kernel) density plot; see the options
documented in {manhelp twoway_kdensity G-2:graph twoway kdensity}, except
options {cmd:horizontal} and {opth range(varname)}.  When option {cmd:analytic}
is assumed, the density functions are known; thus, the kernel density
estimation is not needed.  In that case, {it:densopts} include only {cmd:n()}
and {it:cline_options}, described in
{manhelp twoway_kdensity G-2:graph twoway kdensity}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}, {cmd:name()}, or
{cmd:saving()}.  These include, for instance, options for titling the graph
(see {manhelpi title_options G-3}).


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance}{p_end}

{pstd}Plot the analytical marginal posterior density of the coefficient for 
{cmd:learning}{p_end}
{phang2}{cmd:. bmagraph coefdensity {learning}}
	
{pstd}Plot the densities of all coefficients on the same graph in two rows by
using option {cmd: combine(rows(2))}{p_end}
{phang2}{cmd:. bmagraph coefdensity _all, combine(rows(2))}
	
    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance, rseed(18) gprior(robust) saving(bmasim)}{p_end}
{phang2}{cmd:. bmacoefsample, rseed(18)}{p_end}

{pstd}Plot the frequency posterior densities of all coefficients on one graph 
and change the line patterns for the density and probability 
mass at zero lines on the second plot{p_end}
{phang2}{cmd:. bmagraph coefdensity _all, combine dens2opts(lpattern(dash_dot)) przeroline2opts(lpattern(dash_dot))}{p_end}

    {hline}
