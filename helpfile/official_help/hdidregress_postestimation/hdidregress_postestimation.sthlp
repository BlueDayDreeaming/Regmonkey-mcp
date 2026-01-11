{smcl}
{* *! version 1.0.0  21mar2023}{...}
{viewerdialog "estat ptrends" "dialog hdidregress_estat, message(-ptrends-) name(ptrends)"}{...}
{viewerdialog "estat atetplot" "dialog hdidregress_estat, message(-atetplot-) name(atetplot)"}{...}
{viewerdialog "estat aggregation" "dialog hdidregress_estat, message(-aggregation-) name(aggregation)"}{...}
{viewerdialog "estat sci" "dialog hdidregress_estat, message(-sci-) name(sci)"}{...}
{vieweralsosee "[CAUSAL] hdidregress postestimation" "mansection CAUSAL hdidregresspostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] hdidregress" "help hdidregress"}{...}
{vieweralsosee "[CAUSAL] xthdidregress" "help xthdidregress"}{...}
{vieweralsosee "[CAUSAL] DID intro" "mansection CAUSAL DIDintro"}{...}
{viewerjumpto "Postestimation commands" "hdidregress_postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "hdidregress_postestimation##linkspdf"}{...}
{viewerjumpto "estat" "hdidregress_postestimation##syntax_estat"}{...}
{viewerjumpto "Examples" "hdidregress_postestimation##examples"}{...}
{viewerjumpto "Stored results" "hdidregress_postestimation##results"}{...}
{viewerjumpto "Reference" "hdidregress_postestimation##reference"}{...}
{p2colset 1 40 42 2}{...}
{p2col:{bf:[CAUSAL] hdidregress postestimation} {hline 2}}Postestimation tools for hdidregress and xthdidregress{p_end}
{p2col:}({mansection CAUSAL hdidregresspostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation commands are of special interest after
{cmd:hdidregress} and {cmd:xthdidregress}:

{synoptset 19 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb hdidregress_postestimation##syntax_estat:estat ptrends}}parallel-trends test{p_end}
{synopt :{helpb hdidregress_postestimation##syntax_estat:estat atetplot}}plot the coefficients of ATET for each cohort{p_end}
{p2coldent:+ {helpb hdidregress_postestimation##syntax_estat:estat aggregation}}aggregate the ATETs to characterize the heterogeneity of treatment effects{p_end}
{p2coldent:* {helpb hdidregress_postestimation##syntax_estat:estat sci}}multiplier bootstrap for simultaneous confidence intervals{p_end}
{synoptline}
{p 4 6 2}
+ {cmd:estat aggregation} is not allowed after
estimation with bootstrap or jackknife standard errors.{p_end}
{p 4 6 2}
* {cmd:estat sci} may not be used after estimation using TWFE.

{pstd}
The following postestimation commands are also available:

{synoptset 19}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_estimates
INCLUDE help post_etable
INCLUDE help post_lincom
INCLUDE help post_nlcom
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL hdidregresspostestimationRemarksandexamples:Remarks and examples}

        {mansection CAUSAL hdidregresspostestimationMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker syntax_estat}{...}
{marker estat}{...}
{title:estat}

{pstd}
Tests that all pretreatment periods are zero

{p 8 16 2}
{cmd:estat ptrends}


{pstd}
Plot coefficients for ATETs

{p 8 16 2}
{cmd:estat} {cmdab:atetp:lot}
[{help hdidregress_postestimation##cohortlist:{it:cohort_list}}]
[{cmd:,} 
{help hdidregress_postestimation##atetplotopts:{it:atetplot_options}}]


{pstd}
Aggregate ATETs

{p 8 16 2}
{cmd:estat} {cmdab:aggreg:ation}
[{cmd:,}
{help hdidregress_postestimation##aggregationopts:{it:aggregation_options}}]


{pstd}
Simultaneous confidence intervals

{p 8 16 2}
{cmd:estat sci}
[{cmd:,} {opt level(#)}
{help hdidregress_postestimation##sciopts:{it:sci_options}}]


{marker cohortlist}{...}
{phang}
{it:cohort_list} is a subset of all the  cohorts when estimating the ATETs.
By default, the {it:cohort_list} contains all the cohorts.  {it:cohort_list}
is not allowed when the TWFE estimator is combined with option
{cmd:hettype(time)} or {cmd:hettype(cohort)}.


{marker atetplotopts}{...}
{synoptset 29 tabbed}{...}
{synopthdr:atetplot_options}
{synoptline}
{synopt :{opt level(#)}}set confidence level{p_end}
{p2coldent :* {cmd:sci}[{cmd:(}{help hdidregress_postestimation##sciopts:{it:sci_options}}{cmd:)}]}use multiplier bootstrap to
compute the simultaneous confidence intervals{p_end}

{p 2 4 2}Graph options{p_end}
{syntab:Main}
{synopt :{opt noci}}do not plot the confidence intervals{p_end}
{p2coldent:* {opth preteo:pts(hdidregress_postestimation##scatteropts:scatter_opts)}}affect rendition of the pretreatment scatterplot{p_end}
{synopt :{opth postteo:pts(hdidregress_postestimation##scatteropts:scatter_opts)}}affect rendition of the posttreatment scatterplot{p_end}
{synopt :[{cmd:no}]{cmd:zeroline}}suppress the {it:y}-axis reference line passing through zero{p_end}
{synopt :{opth zerolineo:pts(hdidregress_postestimation##reflineopts:refline_opts)}}affect rendition of the {it:y}-axis reference line passing through zero{p_end}
{p2coldent:+ [{cmd:no}]{cmd:cohortline}}suppress the {it:x}-axis reference line
passing through the time when the treatment began for each cohort{p_end}
{p2coldent:* {opth cohortlineo:pts(hdidregress_postestimation##reflineopts:refline_opts)}}affect rendition of the {it:x}-axis reference line passing
  through the time when the treatment began for each cohort{p_end}

{syntab:CI plot}
{synopt :{opth ciopts:(area_options:area_opts)}}affect rendition of the confidence interval{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{p2coldent:+ {opth byopts:(by_option:byopts)}}affect rendition of the graph by cohorts{p_end}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in
{manhelpi twoway_options G-4}{p_end}
{synoptline}
{p 4 6 2}
* These options are not allowed for the TWFE estimators.{p_end}
{p 4 6 2}
+ These options are not allowed when the TWFE estimator
is combined with option {cmd:hettype(time)} or {cmd:hettype(cohort)}.{p_end}

{marker aggregationopts}{...}
{synoptset 29 tabbed}{...}
{synopthdr:aggregation_options}
{synoptline}
{synopt :{opt overall}}aggregate ATETs within cohorts and time periods; the default{p_end}
{synopt :{cmd:dynamic}[{cmd:(}{help hdidregress_postestimation##eventlist:{it:event_list}}{cmd:)}]}aggregate ATETs within exposures to the treatment{p_end}
{synopt :{cmd:time}[{cmd:(}{help hdidregress_postestimation##timelist:{it:time_list}}{cmd:)}]}aggregate ATETs within time periods{p_end}
{synopt :{cmd:cohort}[{cmd:(}{help hdidregress_postestimation##cohortlist2:{it:cohort_list}}{cmd:)}]}aggregate ATETs within cohorts{p_end}
{synopt :[{cmd:no}]{cmd:graph}}whether to suppress or display the aggregation plot; {cmd:nograph} is the default{p_end}
{synopt :{cmd:graph}[{cmd:(}{help hdidregress_postestimation##graphopts:{it:graph_opts}}{cmd:)}]}affect rendition of the aggregation plot{p_end}
{synopt :{opt level(#)}}set confidence level{p_end}
{p2coldent:* {cmd:sci}[{cmd:(}{help hdidregress_postestimation##sciopts:{it:sci_options}}{cmd:)}]}use multiplier bootstrap to compute the simultaneous confidence intervals{p_end}
{synoptline}
{p 4 6 2}
Only one of {cmd:overall}, {cmd:dynamic()}, {cmd:cohort()}, or {cmd:time()} is
allowed.{p_end}
{p 4 6 2}
* This option is not allowed after the TWFE estimator.

{marker sciopts}{...}
{synoptset 29}{...}
{synopthdr:sci_options}
{synoptline}
{synopt :{opt rseed(#)}}set random-number seed to {it:#}{p_end}
{synopt :{opt reps(#)}}perform {it:#} multiplier bootstrap replications; default is {cmd:reps(999)}{p_end}
{synoptline}

{marker scatteropts}{...}
{synopthdr:scatter_opts}
{synoptline}
{synopt :{it:{help connect_options}}}change the look of lines or connecting method{p_end}
{synopt :{it:{help marker_options}}}change the look of markers (color, size, etc.){p_end}
{synoptline}

{marker reflineopts}{...}
{synopthdr:refline_opts}
{synoptline}
{synopt : {opth sty:le(addedlinestyle)}}overall style of added line{p_end}
{synopt :[{ul:{cmd:no}}]{opt ex:tend}}extend line through plot region's margins{p_end}
{synopt :{opth lsty:le(linestyle)}}overall style of line{p_end}
{synopt :{opth lp:attern(linepatternstyle)}}line pattern (solid, dashed, etc.){p_end}
{synopt :{opth lw:idth(linewidthstyle)}}thickness of line{p_end}
{synopt :{opth lc:olor(colorstyle)}}color and opacity of line{p_end}
{synoptline}

{marker graphopts}{...}
{synoptset 29 tabbed}{...}
{synopthdr:graph_opts}
{synoptline}
{syntab:Main}
{synopt :{opt noci}}do not plot the confidence intervals{p_end}

{syntab:Marker options}
{synopt :{it:{help marker_options}}}change the look of markers (color, size, etc.){p_end}

{syntab:Line options}
{synopt :{it:{help connect_options}}}change the look of lines or connecting method{p_end}

{syntab:CI plot}
{synopt :{opth ciopts:(area_options)}}affect rendition of the confidence interval{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {cmd:by()} documented in
{manhelpi twoway_options G-4}{p_end}
{synoptline}


INCLUDE help menu_estat


{title:Description for estat}

{phang}
{cmd:estat ptrends} tests that all pretreatment periods are equal to zero.

{phang}
{cmd:estat atetplot} plots the coefficients of ATET for each cohort across
different periods.

{phang}
{cmd:estat aggregation} aggregates the cohort-period ATETs to characterize the
heterogeneity of treatment effects.  Aggregation may be within cohorts, time
periods, time exposed to treatment, or within cohort and time periods.  You may
display the output of {cmd:estat aggregation} simultaneously as a table and a
graph.  The default is the tabular output.

{phang}
{cmd:estat sci} provides the simultaneous confidence intervals for ATETs using
the multiplier bootstrap method proposed in
{help hdidregress postestimation##callawaysantanna2021:Callaway and Sant'Anna (2021)}.
It may not be used after estimation using the TWFE estimator.


{title:Options for estat}

{pstd}
Options for {cmd:estat} are presented under the following headings:

        {help hdidregress_postestimation##options_eatetplot:Options for estat atetplot}
        {help hdidregress_postestimation##options_eaggregation:Options for estat aggregation}
        {help hdidregress_postestimation##options_esci:Options for estat sci}


{marker options_eatetplot}{...}
{title:Options for estat atetplot}

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for CIs.
The default is {cmd:level(95)} or as set by {helpb set level}.

{phang}
{cmd:sci} or {opt sci(sci_options)}
plots the simultaneous confidence intervals (SCIs) using the
multiplier bootstrap method proposed in
{help hdidregress_postestimation##callawaysantanna2021:Callaway and Sant'Anna (2021)}.
SCIs simultaneously cover the true values of all the ATETs with a predefined
probability level.  By default, specifying {cmd:sci} implies using 999
bootstrap replications to construct the SCIs.

{phang2}
{opt sci(sci_options)} specifies the number of replications and the seed for
the multiplier bootstrap when computing SCIs.  {it:sci_options} may be
{opt rseed(#)} or {opt reps(#)}.  For the definition of these options, see
{help hdidregress_postestimation##longsciopts:{it:Options for estat sci}}.

{pmore}
Option {cmd:sci} or {cmd:sci()} is not allowed after the TWFE estimator in
{cmd:hdidregress} and {cmd:xthdidregress}.  In addition, it is not allowed
after estimation with bootstrap or jackknife standard errors for RA, IPW, and
AIPW estimators.

{pmore}
By default, {cmd:estat atetplot} plots the pointwise CIs.

{dlgtab:Main}

{phang}
{cmd:noci} removes plots of the CIs.  The default is to plot the CIs.

{phang}
{opt preteopts(scatter_opts)} affects the rendition of the scatterplot for
pretreatment periods.  This option is not allowed after the TWFE estimator in
{cmd:hdidregress} and {cmd:xthdidregress}.  {it:scatter_opts} may be the
following:

{phang2}
{it:connect_options} specify how points on a graph are to be connected;
{manhelpi connect_options G-3}.

{phang2}
{it:marker_options} affect the rendition of markers drawn at the plotted
points, including their shape, size, color, and outline; see
{manhelpi marker_options G-3}.

{phang}
{opt postteopts(scatter_opts)} affects the rendition of the scatterplot
for posttreatment periods.  {it:scatter_opts} may be the following:

{phang2}
{it:connect_options} specify how points on a graph are to be connected;
{manhelpi connect_options G-3}.

{phang2}
{it:marker_options} affect the rendition of markers drawn at the plotted
points, including their shape, size, color, and outline; see
{manhelpi marker_options G-3}.

{phang}
{cmd:nozeroline} suppresses the {it:y}-axis reference line passing through
zero.  After estimation with {cmd:hdidregress} and the RA, IPW, or AIPW
estimator, the default is to plot this reference line.  After estimation with
the TWFE estimator, the default is not to plot this reference line.

{phang}
{opt zerolineopts(refline_opts)} affects the rendition of the reference line
passing through zero.
INCLUDE help refline_opts

{phang}
{cmd:nocohortline} suppresses the {it:x}-axis reference line passing through
the time when the treatment began for each cohort.  The default is to plot
this reference line.  This option is not allowed after the TWFE estimator.

{phang}
{opt cohortlineopts(refline_opts)} affects the rendition of the reference line
passing through the time when the treatment began for each cohort.  This
option is not allowed after the TWFE estimator.
INCLUDE help refline_opts

{dlgtab:CI plot}

{phang}
{opt ciopts(area_options)} affects the rendition of the CIs;
 see {manhelpi area_options G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{opt byopts(byopts)} affects the rendition of the graph combined by cohorts.
For {it:byopts}, see {manhelpi by_option G-3}.  This option is not allowed
after the TWFE estimator.

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).


{marker options_eaggregation}{...}
{title:Options for estat aggregation}

{phang}
{cmd:overall} aggregates ATETs within all the cohorts and time periods; it is
the default.

{marker eventlist}{...}
{phang}
{cmd:dynamic} or {opt dynamic(event_list)} aggregates ATETs within exposure to
the treatment.  For example, two periods of exposure to the treatment means
two periods after the treatment started.  Specifying {cmd:dynamic} implies
aggregating ATETs within all the estimable exposures to the treatment.

{phang2}
{opt dynamic(event_list)} aggregates ATETs within the exposure to the treatment
specified by {it:event_list}.  {it:event_list} is a {help numlist} specifying
length of exposures to the treatment.

{marker timelist}{...}
{phang}
{opt time} or {opt time(time_list)} aggregates ATETs within time periods.
Specifying {cmd:time} implies aggregating ATETs within all the estimable
time periods.

{phang2}
{opt time(time_list)} aggregates ATETs within the time specified by
{it:time_list}.  {it:time_list} is a {help numlist} specifying time periods.

{marker cohortlist2}{...}
{phang}
{opt cohort} or {opt cohort(cohort_list)} aggregates ATETs within cohort.
Specifying {cmd:cohort} implies aggregating ATETs within all the estimable
cohorts.

{phang2}
{opt cohort(cohort_list)} aggregates ATETs within the cohorts specified by
{it:cohort_list}.  {it:cohort_list} is a {help numlist} specifying cohorts.

{phang}
{cmd:nograph} and {cmd:graph} specifies whether to suppress or display the
plot of aggregation of ATETs.  {cmd:nograph} is the default.

{phang}
{opt graph(graph_opts)} affects the rendition of the aggregation plot.
{it:graph_opts} may be the following:

{phang2}
{cmd:noci} removes plots of the CIs.  The default is to plot the CIs.

{phang2}
{it:connect_options} specify how points on a graph are to be connected;
{manhelpi connect_options G-3}.

{phang2}
{it:marker_options} affect the rendition of markers drawn at the plotted
points, including their shape, size, color, and outline; see
{manhelpi marker_options G-3}.

{phang2}
{opt ciopts(area_options)} affects the rendition of the 
CIs; see {manhelpi area_options G-3}.

{phang2}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options
for titling the graph (see {manhelpi title_options G-3}) and for saving the
graph to disk (see {manhelpi saving_option G-3}).

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for CIs.
The default is {cmd:level(95)} or as set by {helpb set level}.

{phang}
{opt sci} or {opt sci(sci_options)}
plots the simultaneous confidence intervals (SCIs) using the
multiplier bootstrap method proposed in
{help hdidregress_postestimation##callawaysantanna2021:Callaway and Sant'Anna (2021)}.
SCIs simultaneously cover the true values of aggregations of ATETs with a
predefined probability level.  By default, specifying {cmd:sci} implies using
999 bootstrap replications to construct the SCIs.

{phang2}
{opt sci(sci_options)} specifies the number of replications and the seed for
the multiplier bootstrap when computing SCIs.  {it:sci_options} may be 
{opt rseed(#)} or {opt reps(#)}.  For the definition of these options, see
{help hdidregress_postestimation##longsciopts:{it:Options for estat sci}}.

{pmore}
Option {cmd:sci} or {cmd:sci()} is not allowed after the TWFE estimator in
{cmd:hdidregress} and {cmd:xthdidregress}.

{pmore}
By default, {cmd:estat aggregation} plots the pointwise CIs if option
{cmd:graph()} is specified.


{marker longsciopts}{...}
{marker options_esci}{...}
{title:Options for estat sci}

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for CIs.
The default is {cmd:level(95)} or as set by {helpb set level}.

{phang}
{opt rseed(#)} sets the random-number seed.  Specifying this option makes the
results reproducible because the critical values are drawn from a bootstrap
sample.

{phang}
{opt reps(#)} specifies the number of bootstrap replications to
get the critical values of the test.  The default is {cmd:reps(999)}.


{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:. webuse akc}{p_end}
{phang2}{cmd:. xtset breed year}

{pstd}
Estimate ATETs of treatment {cmd:movie} on outcome {cmd:registered} with
for breeds of dogs over year; use the RA estimator and model {cmd:registered}
using {cmd:best}{p_end}
{phang2}{cmd:. xthdidregress ra (registered best) (movie), group(breed)}

{pstd}
Graph the ATETs for each cohort over time{p_end}
{phang2}{cmd:. estat atetplot}

{pstd}
Aggregate ATETs within cohorts and graph them{p_end}
{phang2}{cmd:. estat aggregation, cohort}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat ptrends} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(F)}}{it:F} statistic{p_end}
{synopt :{cmd:r(chi2)}}chi-squared{p_end}
{synopt :{cmd:r(df)}}test constraints degrees of freedom{p_end}
{synopt :{cmd:r(p)}}two-sided {it:p}-value{p_end}
{synopt :{cmd:r(df_r)}}residual degrees of freedom{p_end}
{synopt :{cmd:r(drop)}}{cmd:1} if constraints were dropped, {cmd:0} otherwise{p_end}

{pstd}
{cmd:estat aggregation} stores the following in {cmd:r()}:

{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(reps)}}number of replications{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(agg_type)}}aggregation type{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(b)}}coefficient vector{p_end}
{synopt :{cmd:r(V)}}variance-covariance matrix of the estimators{p_end}
{synopt :{cmd:r(table)}}matrix containing test statistics and critical values{p_end}

{pstd}
{cmd:estat atetplot} stores the following in {cmd:r()}:

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(table)}}matrix containing test statistics and critical values{p_end}

{pstd}
{cmd:estat sci} stores the following in {cmd:r()}:

{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(reps)}}number of replications{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(table)}}matrix containing coefficients, bootstrap standard errors, and SCIs{p_end}
{p2colreset}{...}


{marker reference}{...}
{title:Reference}

{marker callawaysantanna2021}{...}
{phang}
Callaway, B., and P. H. C. Sant’Anna. 2021. Difference-in-differences with
multiple time periods.  {it:Journal of Econometrics} 225: 200-230.
{browse "https://doi.org/10.1016/j.jeconom.2020.12.001"}.
{p_end}
