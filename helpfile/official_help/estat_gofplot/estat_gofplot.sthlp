{smcl}
{* *! version 1.0.2  21mar2023}{...}
{viewerdialog estat "dialog estat"}{...}
{vieweralsosee "[ST] estat gofplot" "mansection ST estatgofplot"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ST] stcox postestimation" "help stcox postestimation"}{...}
{vieweralsosee "[ST] stintcox postestimation" "help stintcox postestimation"}{...}
{vieweralsosee "[ST] stintreg postestimation" "help stintreg postestimation"}{...}
{vieweralsosee "[ST] streg postestimation" "help streg postestimation"}{...}
{viewerjumpto "Syntax" "estat gofplot##syntax"}{...}
{viewerjumpto "Menu for estat" "estat gofplot##menu_estat"}{...}
{viewerjumpto "Description" "estat gofplot##description"}{...}
{viewerjumpto "Links to PDF documentation" "estat_gofplot##linkspdf"}{...}
{viewerjumpto "Options" "estat gofplot##options"}{...}
{viewerjumpto "Example" "estat gofplot##example"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[ST] estat gofplot} {hline 2}}Goodness-of-fit plots after streg,
stcox, stintreg, or stintcox{p_end}
{p2col:}({mansection ST estatgofplot:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:estat gofplot} [{cmd:,} {it:options}]

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{synopt :{opt na}}calculate the cumulative hazard function of the Cox-Snell residuals using the Nelson-Aalen estimator; the default for and available only after {cmd:streg} and {cmd:stcox}{p_end}
{synopt :{opt km}}calculate the cumulative hazard function of the Cox-Snell residuals using the minus log of the Kaplan-Meier estimator; available only after {cmd:streg} and {cmd:stcox}{p_end}
{synopt :{opt turnbull}}calculate the cumulative hazard function of the
Cox-Snell-like residuals using the Turnbull estimator; the estimator for {cmd:stintreg} and {cmd:stintcox}{p_end}
{synopt :{opth by(varlist)}}estimate and graph separate functions for each group formed by {it:varlist}{p_end}
{synopt :{opt stratify}}estimate and graph separate functions for each stratum defined by {cmd:strata()} in estimation{p_end}
{synopt :{opt sep:arate}}show curves on separate graphs; default is to show curves one on top of another{p_end}
{synopt :{cmdab:out:file(}{it:{help filename}}[{cmd:,} {cmd:replace}]{cmd:)}}save values used to plot the goodness-of-fit graph{p_end}

{syntab:Plot}
{synopt :{it:{help connect_options}}}affect rendition of plotted cumulative hazard function{p_end}

{syntab:Reference line}
{synopt :{opth rlop:ts(cline_options:cline_options)}}affect rendition of the reference line{p_end}

{syntab:Add plots}
{synopt :{opth addplot:(addplot_option:plot)}}add other plots to the generated graph{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in
{manhelpi twoway_options G-3}{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:estat} {cmd:gofplot} is not appropriate with {cmd:svy} estimation results
and is not supported after estimation with {cmd:stcox, tvc()}.


INCLUDE help menu_estat


{marker description}{...}
{title:Description}

{pstd}
{cmd:estat gofplot} plots the estimated cumulative hazard function for the
Cox-Snell residuals versus the residuals themselves to assess the
goodness of fit of the model visually after {cmd:streg}, {cmd:stcox},
{cmd:stintreg}, or {cmd:stintcox}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ST estatgofplotQuickstart:Quick start}

        {mansection ST estatgofplotRemarksandexamples:Remarks and examples}

        {mansection ST estatgofplotMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{cmd:na} specifies that the cumulative hazard function of the Cox-Snell
residuals be calculated using the Nelson-Aalen estimator, which is the default
after {cmd:streg} and {cmd:stcox}.  {cmd:na} is not available after
{cmd:stintreg} and {cmd:stintcox}.

{phang}
{cmd:km} specifies that the cumulative hazard function of the Cox-Snell 
residuals be calculated using the minus log of the Kaplan-Meier estimator
instead of the default Nelson-Aalen estimator after {cmd:streg} and
{cmd:stcox}.  {cmd:km} is not available after {cmd:stintreg} and
{cmd:stintcox}.

{phang}
{cmd:turnbull} specifies that the cumulative hazard function of the
Cox-Snell-like residuals be calculated using the Turnbull estimator.
{cmd:turnbull} is the only estimator after {cmd:stintreg} and {cmd:stintcox},
and it is not available after {cmd:streg} and {cmd:stcox}.

{phang}
{opth by(varlist)} estimates a separate function for each 
by-group and plots all the functions on one graph.  By-groups are identified 
by equal values of the variables in {it:varlist}.  Up to five variables are 
allowed.  {cmd:by()} may not be combined with {cmd:stratify}.

{phang}
{cmd:stratify} requires that a stratified model has been previously fit using
the {cmd:strata()} option; it estimates a separate function for each stratum
and plots all the functions on one graph.  {cmd:stratify} may not be combined
with {cmd:by()}.

{phang}
{cmd:separate} is meaningful only with {cmd:by()} or {cmd:stratify}; it 
requests that each group be placed on its own graph rather than one on top 
of the other.
 
{phang}
{cmd:outfile(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves in
{it:filename}{cmd:.dta} the values used to plot the goodness-of-fit graph.

{dlgtab:Plot}

{phang}
{it:connect_options} affect the rendition of the plotted 
cumulative hazard function; see {manhelpi connect_options G-3}.

{dlgtab:Reference line}

{phang}
{opt rlopts(cline_options)} affects the rendition of the reference
line; see {manhelpi cline_options G-3}.

{dlgtab:Add plots}

{phang}
{opt addplot(plot)} provides a way to add other plots to the generated
graph; see {manhelpi addplot_option G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse cosmesis}

{pstd}Fit Weibull survival model{p_end}
{phang2}{cmd:. stintreg i.treat, distribution(weibull) interval(ltime rtime)}

{pstd}Graphically test goodness of fit of the model{p_end}
{phang2}{cmd:. estat gofplot}{p_end}
