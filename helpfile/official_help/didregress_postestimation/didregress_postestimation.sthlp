{smcl}
{* *! version 1.1.0  21feb2023}{...}
{viewerdialog "predict after didregress/xtdidregress" "dialog didregress_p"}{...}
{viewerdialog "estat trendplots" "dialog didregress_estat, message(-trendplots-) name(trendplots)"}{...}
{viewerdialog "estat ptrends" "dialog didregress_estat, message(-ptrends-) name(ptrends)"}{...}
{viewerdialog "estat granger" "dialog didregress_estat, message(-granger-) name(granger)"}{...}
{viewerdialog "estat grangerplot" "dialog didregress_estat, message(-grangerplot-) name(granger)"}{...}
{viewerdialog "estat bdecomp" "dialog didregress_estat, message(-bdecomp-) name(bdecomp)"}{...}
{vieweralsosee "[CAUSAL] didregress postestimation" "mansection CAUSAL didregresspostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] didregress" "help didregress"}{...}
{vieweralsosee "[CAUSAL] DID intro" "help did intro"}{...}
{viewerjumpto "Postestimation commands" "didregress_postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "didregress_postestimation##linkspdf"}{...}
{viewerjumpto "predict" "didregress_postestimation##syntax_predict"}{...}
{viewerjumpto "estat" "didregress_postestimation##syntax_estat"}{...}
{viewerjumpto "Examples" "didregress_postestimation##examples"}{...}
{viewerjumpto "Stored results" "didregress_postestimation##results"}{...}
{p2colset 1 39 43 2}{...}
{p2col:{bf:[CAUSAL] didregress postestimation} {hline 2}}Postestimation tools for
didregress and xtdidregress{p_end}
{p2col:}({mansection CAUSAL didregresspostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation commands are of special interest after
{cmd:didregress} and {cmd:xtdidregress}:

{synoptset 17}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb didregress postestimation##estat:estat trendplots}}graphical diagnostics for parallel trends{p_end}
{synopt :{helpb didregress postestimation##estat:estat ptrends}}parallel-trends test{p_end}
{synopt :{helpb didregress postestimation##estat:estat granger}}Granger causality test{p_end}
{synopt :{helpb didregress postestimation##estat:estat grangerplot}}time-specific treatment effects{p_end}
{synopt :{helpb didregress postestimation##estat:estat bdecomp}}treatment-effect decomposition{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
The following standard postestimation commands are also available:

{synoptset 17}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_estimates
INCLUDE help post_etable
INCLUDE help post_forecast
INCLUDE help post_lincom
INCLUDE help post_nlcom
{synopt :{helpb didregress postestimation##predict:predict}}{findalias p_didregress}{p_end}
INCLUDE help post_predictnl
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL didregresspostestimationRemarksandexamples:Remarks and examples}

        {mansection CAUSAL didregresspostestimationMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker syntax_predict}{...}
{marker predict}{...}
{title:predict}

{p 8 16 2}
{cmd:predict}
{dtype}
{newvar}
{ifin}
[{cmd:,} {it:statistic}]

{synoptset 15 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{syntab:Main}
{synopt :{opt xb}}linear predictor; the default{p_end}
{synopt :{opt residuals}}residuals{p_end}
{synoptline}


INCLUDE help menu_predict


{marker des_predict}{...}
{title:Description for predict}

{pstd}
{cmd:predict} creates a new variable containing predictions such as
linear predictors and residuals.


{marker options_predict}{...}
{title:Options for predict}

{dlgtab:Main}

{phang}
{opt xb}, the default, calculates the linear predictor.  It excludes
the effect of the first group or of the panel identifier.  All other
effects, including the time fixed effects, are included in the linear
predictor.

{phang}
{opt residuals} calculates the overall residuals.  It is the difference
of the outcome and the linear predictor, including all group, panel, 
and time effects.  In other words, it is not just the difference of the 
outcome and the linear predictor.


{marker syntax_estat}{...}
{marker estat}{...}
{title:estat}

{pstd}
Graphical diagnostics for parallel trends

{p 8 16 2}
{cmd:estat trendplots}
[{cmd:,}
{help didregress_postestimation##trend_options:{it:trend_options}}
{help didregress_postestimation##plot_options:{it:plot_options}}]


{pstd}
Parallel-trends test

{p 8 16 2}
{cmd:estat ptrends}


{pstd}
Granger causality test

{p 8 16 2}
{cmd:estat granger}


{pstd}
Time-specific treatment effects

{p 8 16 2}
{cmd:estat grangerplot}
[{cmd:,}
{help didregress_postestimation##grangerplot_options:{it:grangerplot_options}}]


{pstd}
Treatment-effect decomposition

{p 8 16 2}
{cmd:estat bdecomp}
[{cmd:,}
{help didregress_postestimation##bdecomp_options:{it:bdecomp_options}}]


{marker trend_options}{...}
{synoptset 28}{...}
{synopthdr:trend_options}
{synoptline}
{synopt :{opt omeans}}draw graph showing observed means{p_end}
{synopt :{opt omeans(plot_options)}}draw observed-means graph and affect its rendition{p_end}
{synopt :{opt ltrends}}draw graph showing linear trends{p_end}
{synopt :{opt ltrends(plot_options)}}draw linear-trends graph and affect its rendition{p_end}
{synopt :{opt notitle}}suppress overall title{p_end}
{synopt :{opt noxline}}suppress treatment-time reference line{p_end}
{synopt :{opt nocommon:legend}}display two individual legends{p_end}
{synopt :{opt legendf:rom(#)}}specify which legend to use{p_end}
{synoptline}

{marker plot_options}{...}
{synoptset 28 tabbed}{...}
{synopthdr:plot_options}
{synoptline}
{syntab:Plot}
{synopt :{it:cline_options}}affect rendition of 
the plotted trend lines; see {manhelpi cline_options G-3}{p_end}
{synopt :{opth line1opts:(cline_options)}}affect rendition of the line for controls{p_end}
{synopt :{opth line2opts:(cline_options)}}affect rendition of the line for treated{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} 
documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}

{marker grangerplot_options}{...}
{synopthdr:grangerplot_options}
{synoptline}
{synopt :{opt nleads(#)}}number of leads{p_end}
{synopt :{opt nlags(#)}}number of lags{p_end}
{synopt :{opt base:line(#)}}baseline period{p_end}
{synopt :{opt lagv:iew}}show lags instead of time units{p_end}
{synopt :{opt v:erbose}}display results of the underlying regression{p_end}
{synopt :{opt post}}post the results of the underlying regression in {cmd:e()}{p_end}
{synopt :{opt noci}}do not plot confidence intervals{p_end}
{synopt :{opt noyline}}suppress {it:y}-axis reference line{p_end}

{syntab:CI plot}
{synopt :{opth recastci:(graph_twoway##plottype:plottype)}}plot confidence intervals using {it:plottype}{p_end}
{synopt :{opth ciop:ts(rcap_options)}}affect rendition of confidence intervals{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}

{syntab:Add plots}
{synopt :{opth addplot:(addplot_option:plot)}}add other plots to the graph{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} 
documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}

{marker bdecomp_options}{...}
{synopthdr:bdecomp_options}
{synoptline}
{synopt :{opt su:mmaryonly}}show decomposition summary only{p_end}
{synopt :{opt full:decomponly}}show full decomposition only{p_end}
{synopt :{opt noheader}}suppress the table header in the output{p_end}
{synopt :{opt notable}}suppress the table in the output{p_end}
{synopt :{opt gr:aph}}plot individual components against their weights{p_end}

{syntab:Plot}
{synopt :{opth copts:(marker_options)}}change look of markers for cohorts{p_end}
{synopt :{opth tnopts:(marker_options)}}change look of markers for treated versus never treated{p_end}
{synopt :{opth laopts:(marker_options)}}change look of markers for later versus always treated{p_end}
{synopt :{opth leopts:(marker_options)}}change look of markers for later versus earlier treated{p_end}
{synopt :{opth elopts:(marker_options)}}change look of markers for earlier versus later treated{p_end}
{synopt :{opth atetlineopts:(cline_options)}}change look of the ATET reference line{p_end}
{synopt :{opt noatetline}}suppress ATET reference line{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()}
documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}
{p2colreset}{...}


INCLUDE help menu_estat


{title:Description for estat}

{pstd}
{cmd:estat trendplots} produces two diagnostic plots for assessing the
parallel-trends assumption that is required for consistent estimation of the
ATET using {cmd:didregress} or {cmd:xtdidregress}.  The first plot consists of
two lines showing the mean of the outcome over time for the treatment and the
control groups.  The second plot augments the DID model to include interactions
of time with an indicator of treatment and plots the predicted values of this
augmented model for the treatment and control groups.  Both plots include a
vertical line one period before treatment.

{pstd}
{cmd:estat ptrends} performs a test of whether the linear trends in the outcome
variable are parallel between control and treatment groups during the
pretreatment period.

{pstd}
{cmd:estat granger} performs a test of whether treatment effects can be
observed in anticipation of the treatment.

{pstd}
{cmd:estat grangerplot} produces a graph of time-specific treatment effects by
plotting coefficients from leads and lags of the treatment indicator variable.

{pstd}
{cmd:estat bdecomp} performs a treatment-effect (Bacon) decomposition into all
2-by-2 treatment-effect components when there are multiple cohorts, each with
a different treatment timing.  Optionally, the components can be plotted
against their weights.  {cmd:estat bdecomp} requires that the data be
strongly balanced.  That is, units defined by the group variable must have the
same number of observations, and observation times must be the same across all
units.


{title:Options for estat trendplots}

{phang}
{opt omeans}, {opt omeans(plot_options)}, {opt ltrends}, and
{opt ltrends(plot_options)} specify which graphs are to be included and how
they should be individually rendered.  The default is {cmd:omeans}
{cmd:ltrends}, meaning that both graphs are included without any modifications.

{phang2}
{opt omeans} specifies that the observed-means graph be included.  Specifying
{opt omeans} suppresses the linear-trends model graph unless {opt ltrends} or
{opt ltrends(plot_options)} is also specified.

{phang2}
{opt omeans(plot_options)} specifies that the observed-means graph be included
and affects its rendition.  Specifying {opt omeans(plot_options)} suppresses
the linear-trends model graph unless {cmd:ltrends} or
{opt ltrends(plot_options)} is also specified.

{phang2}
{opt ltrends} specifies that the linear-trends model graph be included.
Specifying {opt ltrends} suppresses the observed-means graph unless
{opt omeans} or {opt omeans(plot_options)} is also specified.

{phang2}
{opt ltrends(plot_options)} specifies that the linear-trends model graph be
included and affects its rendition.  Specifying {opt ltrends(plot_options)}
suppresses the observed-means graph unless {opt omeans} or
{opt omeans(plot_options)} is also specified.

{phang}
{opt notitle} suppresses the overall title of the rendered graph.

{phang}
{opt noxline} suppresses rendering of the treatment-time reference line.

{phang}
{opt nocommonlegend} suppresses the display of one common legend and renders
two individual legends.

{phang}
{opt legendfrom(#)} specifies which legend to use; the default is 
{cmd:legendfrom(1)}, which refers to the legend of the first plot
(observed means).  {opt legendfrom(#)} is not allowed 
with the {opt nocommonlegend} option.

{dlgtab:Plot}

{phang}
{it:cline_options} affect the rendition of the plotted trend
lines, including their style, size, and color; see
{manhelpi cline_options G-3}.

{phang}
{opt line1opts(cline_options)} affect the rendition of the plotted trend
lines for the group of
controls, including their style, size, and color; see
{manhelpi cline_options G-3}.

{phang}
{opt line2opts(cline_options)} affect the rendition of the plotted trend
lines for the group of
treated, including their style, size, and color; see
{manhelpi cline_options G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in 
{manhelpi twoway_options G-3},
excluding {opt by()}.  These include options for titling the graph (see
{manhelpi title_options G-3}) and for saving the graph to disk (see 
{manhelpi saving_option G-3}).


{title:Options for estat grangerplot}

{phang}
{opt nleads(#)} specifies the number of leads to be included in the model and
plotted.  By default, all available leads are included.  The number of leads
must be greater than 0.

{phang}
{opt nlags(#)} specifies the number of lags to be included in the model and
plotted.  By default, all available lags are included.  The number of lags
must be greater than or equal to 0.

{phang}
{opt baseline(#)} specifies the baseline period for which the corresponding
lead or lag is omitted.  By default, the first lead is omitted, which
corresponds to the time period prior to intervention.

{phang}
{opt lagview} specifies to show the values of the {it:x} axis in terms of lags.
If this option is not specified, time values are shown.

{phang}
{opt verbose} specifies to display the output of the underlying regression
model.

{phang}
{opt post} posts the results of the underlying regression as estimation
results in {cmd:e()}.

{phang}
{opt noci} removes the pointwise confidence intervals.  The default is to plot
the confidence intervals.

{phang}
{opt noyline} suppresses rendering of the reference line.

{dlgtab:CI plot}

{phang}
{opt recastci(plottype)}
specifies that confidence intervals be plotted using {it:plottype}.
{it:plottype} may be {cmd:rarea}, {cmd:rbar}, {cmd:rspike}, {cmd:rcap},
{cmd:rcapsym}, {cmd:rline}, {cmd:rconnected}, or {cmd:rscatter}; see
{manhelp graph_twoway G-2:graph twoway}.  When {cmd:recastci()} is specified,
the plot-rendition options appropriate to the specified {it:plottype} may be
used in lieu of {it:rcap_options}.  For details on those options, follow the
appropriate link from {manhelp graph_twoway G-2: graph twoway}.

{phang}
{opt ciopts(rcap_options)} affects the rendition of confidence intervals;
see {manhelpi rcap_options G-3}.

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for
confidence intervals.  The default is {cmd:level(95)} or as set by
{helpb set level}.

{dlgtab:Add plots}

{phang}
{opt addplot(plot)} provides a way to add other plots to the generated graph;
see {manhelpi addplot_option G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3},
excluding {cmd:by()}.  These include options for titling the graph (see
{manhelpi title_options G-3}) and for saving the graph to disk (see
{manhelpi saving_option G-3}).


{title:Options for estat bdecomp}

{phang}
{cmd:summaryonly} displays the decomposition summary only.

{phang}
{cmd:fulldecomponly} displays the results of the full decomposition only.

{phang}
{cmd:noheader} suppresses the table header in the output.

{phang}
{cmd:notable} suppresses the results table in the output.

{phang}
{cmd:graph} specifies to plot the treatment-effect components against their
weights.

{dlgtab:Plot}

{phang}
{opt copts(marker_options)} affect the rendition of the markers for the
plotted cohort coefficients, including their style, size, and color; see
{manhelpi marker_options G-3}.

{phang}
{opt tnopts(marker_options)} affect the rendition of the markers for the
plotted coefficients for treated versus never treated, including their style,
size, and color; see {manhelpi marker_options G-3}.

{phang}
{opt laopts(marker_options)} affect the rendition of the markers for the
plotted coefficients for later versus always treated, including their style,
size, and color; see {manhelpi marker_options G-3}.

{phang}
{opt leopts(marker_options)} affect the rendition of the markers for the
plotted coefficients for later versus earlier treated, including their style,
size, and color; see {manhelpi marker_options G-3}.

{phang}
{opt elopts(marker_options)} affect the rendition of the markers for the
plotted coefficients for earlier versus later treated, including their style,
size, and color; see {manhelpi marker_options G-3}.

{phang}
{opt atetlineopts(cline_options)} affect the rendition of the plotted
ATET reference line, including its style, size, and
color; see {manhelpi cline_options G-3}.

{phang}
{opt noatetline} suppresses rendering of the ATET reference line.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3},
excluding {cmd:by()}.  These include options for titling the graph (see
{manhelpi title_options G-3}) and for saving the graph to disk (see
{manhelpi saving_option G-3}).


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}
Setup{p_end}
{phang2}{cmd:. webuse hospdd}

{pstd}
Estimate the average treatment effect of a new admissions procedure
on the satisfaction of patients subject to the new procedure{p_end}
{phang2}{cmd:. didregress (satis) (procedure), group(hospital) time(month)}

{pstd}
Verify parallel trends assumption graphically{p_end}
{phang2}{cmd:. estat trendplots}

{pstd}
Test for parallel trends{p_end}
{phang2}{cmd:. estat ptrends}

{pstd}
Granger test for no anticipation of treatment{p_end}
{phang2}{cmd:. estat granger}
{p_end}

{pstd}
Plot time-specific treatment effects{p_end}
{phang2}{cmd:. estat grangerplot}
{p_end}

    {hline}
{pstd}
Setup{p_end}
{phang2}{cmd:. webuse akc, clear}{p_end}
{phang2}{cmd:. xtset breed year}{p_end}
{phang2}{cmd:. xtdidregress (registered) (movie), group(breed) time(year)}
{p_end}

{pstd}
Obtain treatment-effect decomposition{p_end}
{phang2}{cmd:. estat bdecomp}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat ptrends} stores the following results for the test of
linear trends in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt :{cmd:r(N)}}number of observations{p_end}
{synopt :{cmd:r(F)}}test statistic{p_end}
{synopt :{cmd:r(df_r)}}number of degrees of freedom of the residuals for the {it:F} distribution under H0{p_end}
{synopt :{cmd:r(p)}}{it:p}-value{p_end}
{synopt :{cmd:r(df_m)}}number of degrees of freedom of the test for the {it:F} distribution under H0{p_end}

{pstd}
{opt estat granger} stores the following results for the test of treatment
anticipation in {opt r()}:

{p2col 5 20 24 2: Scalars}{p_end}
{synopt :{cmd:r(N)}}number of observations{p_end}
{synopt :{cmd:r(F)}}test statistic{p_end}
{synopt :{cmd:r(df_r)}}number of degrees of freedom of the residuals for the {it:F} distribution under H0{p_end}
{synopt :{cmd:r(p)}}{it:p}-value{p_end}
{synopt :{cmd:r(df_m)}}number of degrees of freedom of the test for the {it:F} distribution under H0{p_end}

{pstd}
{cmd:estat grangerplot}, when used with option {cmd:post}, stores results from
the underlying regression model in {cmd:e()} and {cmd:r()}.

{pstd}
{opt estat bdecomp} stores the following results in {opt r()}:

{p2col 5 20 24 2: Scalars}{p_end}
{synopt :{cmd:r(N_groups)}}number of panels{p_end}
{synopt :{cmd:r(N_obs)}}number of observations{p_end}
{synopt :{cmd:r(N_cohorts)}}number of cohorts{p_end}
{synopt :{cmd:r(atet)}}overall ATET{p_end}
{synopt :{cmd:r(atet_between_b)}}between component{p_end}
{synopt :{cmd:r(atet_within_b)}}within component{p_end}
{synopt :{cmd:r(atet_between_w)}}weight of between component{p_end}
{synopt :{cmd:r(atet_within_w)}}weight of within component{p_end}

{p2col 5 20 24 2: Macros}{p_end}
{synopt :{cmd:r(ttimes)}}times of treatment{p_end}

{p2col 5 20 24 2: Matrices}{p_end}
{synopt :{cmd:r(atet_comp_b)}}ATET components{p_end}
{synopt :{cmd:r(atet_comp_w)}}weights of ATET components{p_end}
{synopt :{cmd:r(coefs)}}individual 2-by-2 coefficients{p_end}
{synopt :{cmd:r(wgts)}}weights of individual 2-by-2 coefficients{p_end}
{p2colreset}{...}
