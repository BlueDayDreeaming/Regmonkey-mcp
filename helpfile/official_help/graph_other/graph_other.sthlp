{smcl}
{* *! version 1.3.5  08apr2023}{...}
{vieweralsosee "[G-2] graph other" "mansection G-2 graphother"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[G-1] Graph intro" "help graph_intro"}{...}
{viewerjumpto "Syntax" "graph other##syntax"}{...}
{viewerjumpto "Description" "graph other##description"}{...}
{viewerjumpto "Links to PDF documentation" "graph_other##linkspdf"}{...}
{viewerjumpto "Remarks" "graph other##remarks"}{...}
{p2colset 1 22 24 2}{...}
{p2col:{bf:[G-2] graph other} {hline 2}}Other graphics commands{p_end}
{p2col:}({mansection G-2 graphother:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Distributional diagnostic plots:

{p2colset 9 33 35 2}{...}
{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb histogram}}histograms{p_end}
{p2col :{helpb diagnostic plots:symplot}}symmetry plots{p_end}
{p2col :{helpb diagnostic plots:quantile}}quantile plots{p_end}
{p2col :{helpb diagnostic plots:qnorm}}quantile{hline 1}normal plots{p_end}
{p2col :{helpb diagnostic plots:pnorm}}normal probability plots, standardized{p_end}
{p2col :{helpb diagnostic plots:qchi}}chi-squared quantile plots{p_end}
{p2col :{helpb diagnostic plots:pchi}}chi-squared probability plots{p_end}
{p2col :{helpb diagnostic plots:qqplot}}quantile{hline 1}quantile plots{p_end}

{p2col :{helpb gladder}}ladder-of-powers plots{p_end}
{p2col :{helpb qladder}}ladder-of-powers quantiles{p_end}

{p2col :{helpb spikeplot}}spike plots and rootograms{p_end}
{p2col :{helpb dotplot}}means or medians by group{p_end}
{p2col :{helpb sunflower}}density-distribution sunflower plots{p_end}
{p2line}

{pstd}
Smoothing and densities:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb kdensity}}kernel density estimation, univariate{p_end}
{p2col :{helpb lowess}}lowess smoothing{p_end}
{p2col :{helpb lpoly}}local polynomial smoothing{p_end}
{p2line}

{pstd}
Regression diagnostics:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb avplot}}added-variable (leverage) plots{p_end}
{p2col :{helpb cprplot}}component-plus-residual plots{p_end}
{p2col :{helpb lvr2plot}}L-R (leverage-versus-squared-residual) plots{p_end}
{p2col :{helpb rvfplot}}residual-versus-fitted plots{p_end}
{p2col :{helpb rvpplot}}residual-versus-predicted plots{p_end}
{p2line}

{pstd}
Time series:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb ac}}correlograms{p_end}
{p2col :{helpb pac}}partial correlograms{p_end}
{p2col :{helpb pergram}}periodograms{p_end}
{p2col :{helpb cumsp}}spectral distribution plots, cumulative{p_end}
{p2col :{helpb xcorr}}cross-correlograms for bivariate time series{p_end}
{p2col :{helpb wntestb}}Bartlett's periodogram-based white-noise test{p_end}
{p2col :{helpb estat acplot}}parametric autocorrelation and autocovariance
functions after {cmd:arima} and {cmd:arfima}{p_end}
{p2col :{helpb estat aroots}}eigenvalues of the companion matrices after
{cmd:arima}{p_end}
{p2col :{helpb estat sbcusum}}cumulative sum test for parameter
stability{p_end}
{p2line}

{pstd}
Vector autoregressive (VAR, SVAR, VECM) models:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb fcast graph}}{cmd:var}, {cmd:svar}, and {cmd:vec} forecasts{p_end}
{p2col :{helpb varstable}}eigenvalues of the companion matrix after {cmd:var} and {cmd:svar}{p_end}
{p2col :{helpb vecstable}}eigenvalues of the companion matrix after {cmd:vec}{p_end}
{p2col :{helpb irf graph}}impulse-response functions (IRFs) and forecast-error variance decompositions (FEVDs){p_end}
{p2col :{helpb irf ograph}}overlaid IRFs and FEVDs{p_end}
{p2col :{helpb irf cgraph}}combined IRFs and FEVDs{p_end}
{p2col :{helpb bayesfcast graph}}{cmd:bayes: var} forecasts{p_end}
{p2col :{helpb bayesvarstable}}eigenvalues of the companion matrix after {cmd:bayes: var}{p_end}
{p2col :{helpb bayesirf graph}}Bayesian impulse-response functions (IRFs) and forecast-error variance decompositions (FEVDs){p_end}
{p2col :{helpb bayesirf ograph}}overlaid Bayesian IRFs and FEVDs{p_end}
{p2col :{helpb bayesirf cgraph}}combined Bayesian IRFs and FEVDs{p_end}
{p2line}

{pstd}
Longitudinal data/panel data:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb xtline}}panel-data line plots{p_end}
{p2line}

{pstd}
Survival analysis:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb sts graph:sts graph}}survivor, failure, hazard, or cumulative-hazard functions{p_end}
{p2col :{helpb strate}}failure rates and cumulative hazard comparisons{p_end}
{p2col :{helpb ltable}}life tables{p_end}
{p2col :{helpb stci}}means and percentiles of survival time, with CIs{p_end}
{p2col :{helpb stphplot}}log-log plots after {cmd:stcox}{p_end}
{p2col :{helpb stintphplot}}log-log plots after {cmd:stintcox}{p_end}
{p2col :{helpb stcoxkm}}Kaplan-Meier observed survival curves{p_end}
{p2col :{helpb stintcoxnp}}nonparametric and Cox predicted survival plots{p_end}
{p2col :{helpb estat phtest}}verify proportional-hazards assumption{p_end}
{p2col :{helpb stcurve}}survivor, failure, hazard, or cumulative hazard function{p_end}
{p2col :{helpb estat gofplot}}assess goodness of fit after {cmd:streg}, {cmd:stcox}, {cmd:stintreg}, or {cmd:stintcox}{p_end}
{p2line}

{pstd}
Meta-analysis:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb meta forestplot}}forest plots{p_end}
{p2col :{helpb meta funnelplot}}funnel plots{p_end}
{p2col :{helpb meta galbraithplot}}Galbraith plots{p_end}
{p2col :{helpb meta labbeplot}}L'Abb{c e'} plots{p_end}
{p2col :{helpb estat bubbleplot}}bubble plots{p_end}
{p2line}

{pstd}
ROC analysis:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb roctab}}ROC curve{p_end}
{p2col :{helpb rocfit_postestimation##rocplot:rocplot}}parametric ROC curve{p_end}
{p2col :{helpb roccomp}}multiple ROC curves, compared{p_end}
{p2col :{helpb rocregplot}}marginal and covariate-specific ROC curves{p_end}
{p2col :{helpb lroc}}ROC curve after {cmd:logistic}, {cmd:logit}, {cmd:probit}, and {cmd:ivprobit}{p_end}
{p2col :{helpb lsens}}sensitivity and specificity versus probability cutoff{p_end}
{p2line}

{pstd}
Causal inference and treatment effects:

{p2col:Command}Description{p_end}
{p2line}
{p2col :{helpb teoverlap}}overlap plots{p_end}
{p2col :{helpb tebalance box}}box plot to check balance{p_end}
{p2col :{helpb estat effectsplot}}effects plot after {cmd:mediate}{p_end}
{p2col :{helpb estat trendplots}}graphical diagnostics for parallel trends after {cmd:didregress} and {cmd:xtdidregress}{p_end}
{p2col :{helpb estat grangerplot}}time-specific treatment effects after {cmd:didregress} and {cmd:xtdidregress}{p_end}
{p2col :{helpb estat bdecomp}}treatment-effect components from ATET decomposition after {cmd:didregress} and {cmd:xtdidregress}{p_end}
{p2col :{helpb estat atetplot}}plot the coefficients of ATET for each cohort after {cmd:hdidregress} and {cmd:xthdidregress}{p_end}
{p2col :{helpb estat aggregation}}aggregate the ATETs to characterize the heterogeneity of treatment effects after {cmd:hdidregress} and {cmd:xthdidregress}{p_end}
{p2line}

{pstd}
Lasso:

{p2col:Command}Description{p_end}
{p2line}
{p2col:{helpb bicplot}}Bayesian information criterion function{p_end}
{p2col:{helpb coefpath}}path of coefficients{p_end}
{p2col:{helpb cvplot}}cross-validation function{p_end}
{p2col :{helpb stcurve}}survivor, failure, hazard, or cumulative hazard function{p_end}
{p2line}

{pstd}
Bayesian analysis:

{p2col:Command}Description{p_end}
{p2line}
{p2col:{helpb bayesgraph:bayesgraph diagnostics}}multiple diagnostics in compact form{p_end}
{p2col:{helpb bayesgraph:bayesgraph trace}}trace plots{p_end}
{p2col:{helpb bayesgraph:bayesgraph ac}}autocorrelation plots{p_end}
{p2col:{helpb bayesgraph:bayesgraph histogram}}histograms{p_end}
{p2col:{helpb bayesgraph:bayesgraph kdensity}}density plots{p_end}
{p2col:{helpb bayesgraph:bayesgraph cusum}}cumulative sum plots{p_end}
{p2col:{helpb bayesgraph:bayesgraph matrix}}scatterplot matrix{p_end}
{p2line}

{pstd}
Bayesian model averaging:

{p2col:Command}Description{p_end}
{p2line}
{p2col:{helpb bmagraph pmp}}model-probability plots{p_end}
{p2col:{helpb bmagraph msize}}model-size distribution plots{p_end}
{p2col:{helpb bmagraph varmap}}variable-inclusion maps{p_end}
{p2col:{helpb bmagraph coefdensity}}coefficient posterior density plots{p_end}
{p2line}

{pstd}
Item response theory:

{p2col:Command}Description{p_end}
{p2line}
{p2col:{helpb irtgraph icc}}item characteristic curve plot{p_end}
{p2col:{helpb irtgraph tcc}}test characteristic curve plot{p_end}
{p2col:{helpb irtgraph iif}}item information function plot{p_end}
{p2col:{helpb irtgraph tif}}test information function plot{p_end}
{p2line}

{pstd}
Multivariate analysis:

{p2col:Command}Description{p_end}
{p2line}
{p2col:{helpb biplot}}biplot{p_end}
{p2col :{helpb cluster dendrogram}}dendrograms for hierarchical cluster analysis{p_end}
{p2col:{helpb screeplot}}scree plot of eigenvalues{p_end}
{p2col:{helpb scoreplot}}factor or component score plot{p_end}
{p2col:{helpb loadingplot}}factor or component loading plot{p_end}
{p2col:{helpb procoverlay}}Procrustes overlay plot{p_end}
{p2col:{helpb cabiplot}}correspondence analysis biplot{p_end}
{p2col:{helpb caprojection}}correspondence analysis dimension projection plot{p_end}
{p2col:{helpb mcaplot}}plot of category coordinates{p_end}
{p2col:{helpb mcaprojection}}MCA dimension projection plot{p_end}
{p2col:{helpb mdsconfig}}multidimensional scaling configuration plot{p_end}
{p2col:{helpb mdsshepard}}multidimensional scaling Shepard plot{p_end}
{p2line}

{pstd}
Power, precision, and sample-size graphs:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb power_optgraph:power, graph}}graph of results from {helpb power}{p_end}
{p2col :{helpb ciwidth_optgraph:ciwidth, graph}}graph of results from {helpb ciwidth}{p_end}
{p2col :{helpb gsbounds:gsbounds, graphbounds}}graph of results from {helpb gsbounds}{p_end}
{p2col :{helpb gsdesign:gsdesign, graphbounds}}graph of results from {helpb gsdesign}{p_end}
{p2line}

{pstd}
Quality-control charts:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb cusum}}cusum plots{p_end}
{p2col :{helpb cchart}}c (control) charts{p_end}
{p2col :{helpb pchart}}p (fraction-defective) charts{p_end}
{p2col :{helpb rchart}}R (range or dispersion) charts{p_end}
{p2col :{helpb xchart}}X-bar (control line) charts{p_end}
{p2col :{helpb shewhart}}X-bar and R charts, vertically aligned{p_end}
{p2col :{helpb serrbar}}standard error bar charts{p_end}
{p2line}

{pstd}
Other statistical graphs:

{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb marginsplot}}graph of results from {helpb margins} (profile plots, etc.){p_end}
{p2col :{helpb tabodds}}odds-of-failure versus categories{p_end}
{p2col :{helpb npgraph}}conditional mean function{p_end}
{p2col :{helpb estat coefplot}}plot coefficients and their confidence intervals at different quantiles after {helpb ivqregress} and {helpb sqreg}{p_end}
{p2col :{helpb estat waldplot}}plot Wald statistics corresponding to each grid point after {helpb ivqregress}{p_end}
{p2col :{helpb fp plot}}component-plus-residual plot from most recently fit fractional polynomial model{p_end}
{p2col :{helpb fracplot}}plot data and fit from most recently fit fractional polynomial model{p_end}
{p2col :{helpb grmap}}visualization of spatial data{p_end}
{p2col :{helpb pkexamine}}summarize pharmacokinetic data{p_end}
{p2line}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
In addition to {cmd:graph}, there are many other commands that draw graphs.
These are listed above.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection G-2 graphotherRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker remarks}{...}
{title:Remarks}

{pstd}
The other graph commands are implemented in terms of {cmd:graph}, which
provides the following capabilities:

{p2colset 9 35 37 2}{...}
{p2col :Command}Description{p_end}
{p2line}
{p2col :{helpb graph bar}}bar charts{p_end}
{p2col :{helpb graph pie}}pie charts{p_end}
{p2col :{helpb graph dot}}dot charts{p_end}
{p2col :{helpb graph matrix}}scatterplot matrices{p_end}
{p2col :{helpb graph twoway}}twoway ({it:y}-{it:x}) graphs, including{p_end}
{p2col 11 37 39 2:{helpb graph twoway scatter}}scatterplots{p_end}
{p2col 11 37 39 2:{helpb graph twoway line}}line plots{p_end}
{p2col 11 37 39 2:{helpb graph twoway function}}function plots{p_end}
{p2col 11 37 39 2:{helpb graph twoway histogram}}histograms{p_end}
{p2col 11 37 39 2:{helpb twoway:graph twoway *}}more{p_end}
{p2line}
{p2colreset}{...}
