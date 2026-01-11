{smcl}
{* *! version 1.0.0  24jan2023}{...}
{viewerdialog lpirf "dialog lpirf"}{...}
{vieweralsosee "[TS] lpirf" "mansection TS lpirf"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] lpirf postestimation" "help lpirf postestimation"}{...}
{vieweralsosee "[TS] tsset" "help tsset"}{...}
{vieweralsosee "[TS] var" "help var"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] regress" "help regress"}{...}
{viewerjumpto "Syntax" "lpirf##syntax"}{...}
{viewerjumpto "Menu" "lpirf##menu"}{...}
{viewerjumpto "Description" "lpirf##description"}{...}
{viewerjumpto "Links to PDF documentation" "lpirf##linkspdf"}{...}
{viewerjumpto "Options" "lpirf##options"}{...}
{viewerjumpto "Examples" "lpirf##examples"}{...}
{viewerjumpto "Stored results" "lpirf##results"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[TS] lpirf} {hline 2}}Local-projection impulse-response functions{p_end}
{p2col:}({mansection TS lpirf:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:lpirf}
{depvarlist}
{ifin}
[{cmd:,} {it:options}]

{synoptset 24 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opth la:gs(numlist)}}include specified lags of dependent variables{p_end}
{synopt :{opt st:ep(#)}}set forecast horizon to {it:#} steps; default is {cmd:step(8)}{p_end}
{synopt :{opth ex:og(varlist)}}include exogenous variables{p_end}
{synopt :{opt dfk}}include small-sample degrees-of-freedom adjustment{p_end}
{synopt :{opt small}}report small-sample {it:t} statistics{p_end}

{syntab:SE/Robust}
{synopt :{opth vce:(lpirf##vcetype:vcetype)}}{it:vcetype} may be {opt ols},
   {opt r:obust}, or {cmd:hac} {it:{help lpirf##kernel:kernel}}{p_end}

{syntab:Reporting}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{it:{help lpirf##display_options:display_options}}}control
columns and column formats and row spacing{p_end}

INCLUDE help shortdes-coeflegend
{synoptline}
{p 4 6 2}
You must {cmd:tsset} your data before using {cmd:lpirf}; see
{helpb tsset:[TS] tsset}.{p_end}
{p 4 6 2}
{it:depvarlist} and {it:varlist} may contain time-series operators; see
{help tsvarlist}.{p_end}
{p 4 6 2} 
{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2} 
{opt coeflegend} does not appear in the dialog box.{p_end}
{p 4 6 2}See {manhelp lpirf_postestimation TS:lpirf postestimation} for
features available after estimation.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Multivariate time series > Local-projection IRFs}


{marker description}{...}
{title:Description}

{pstd}
{cmd:lpirf} estimates local-projection impulse-response functions (IRFs).
Dynamic multipliers on exogenous variables can also be computed.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TS lpirfQuickstart:Quick start}

        {mansection TS lpirfRemarksandexamples:Remarks and examples}

        {mansection TS lpirfMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{phang}
{opth lags(numlist)} specifies the lags of the dependent variables to be
included in the model.  The default is {cmd:lags(1 2)}.  The first-lag
coefficient is the local-projection coefficient and must be included.
Additional lags may be included as controls.  Lags may be skipped; for
example, {cmd:lags(1 3)} would include lags 1 and 3 but not lag 2.

{phang}
{opt step(#)} specifies the step (forecast) horizon; the default is
eight periods.

{phang}
{opth exog(varlist)} specifies a list of exogenous variables to be included in
the local projections.  Coefficients on contemporaneous exogenous variables
are interpreted as dynamic multipliers coefficients.  Other exogenous
variables such as lags are included as controls.

{phang}
{opt dfk} specifies that a small-sample degrees-of-freedom adjustment be
used when estimating the residual covariance matrix.  Specifically, 1/(T-m) is
used instead of the large-sample divisor 1/T, where m is the number of
right-hand-side variables used in each local projection.

{phang}
{opt small} causes {opt lpirf} to report small-sample {it:t} statistics
instead of large-sample normal statistics.

{dlgtab:SE/Robust}

{marker vcetype}{...}
{phang}
{opt vce(vcetype)} specifies the type of standard error reported, which
includes types that are derived from asymptotic theory ({cmd:ols}) and that
are robust to some kinds of misspecification ({cmd:robust}); see
{helpb vce_option:[R] {it:vce_option}}.

{phang2}
{cmd:vce(ols)}, the default, uses the standard variance estimator for ordinary
least-squares regression.

{pmore}
{cmd:lpirf} also allows the following:

{marker kernel}{...}
{phang2}
{cmd:vce(hac} {it:kernel} [{it:#}]{cmd:)}
specifies that a heteroskedasticity- and autocorrelation-consistent (HAC)
variance estimate be used.  HAC refers to the general form for combining
weighted matrices to form the variance estimate.  {it:kernel} may be one of
the following (you can specify the name used by statisticians or the name more
familiar to economists):

{phang3}
{opt nw:est} or {opt ba:rtlett} requests the Newey-West (Bartlett) kernel.

{phang3}
{opt ga:llant} or {opt pa:rzen} requests the Gallant (Parzen) kernel.

{dlgtab:Reporting}

{phang}
{opt level(#)}; see {helpb estimation options##level():[R] Estimation options}.

{marker display_options}{...}
{phang}
{it:display_options}:
{opt noci},
{opt nopv:alues},
{opt vsquish},
{opth cformat(%fmt)},
{opt pformat(%fmt)},
{opt sformat(%fmt)}, and
{opt nolstretch};
    see {helpb estimation options##display_options:[R] Estimation options}.

{pstd}
The following option is available with {cmd:lpirf} but is not shown in
the dialog box:

{phang}
{opt coeflegend}; see
     {helpb estimation options##coeflegend:[R] Estimation options}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. tsset}

{pstd}Fit local-projection model with 2 lags and 8 steps (the default)
{p_end}
{phang2}{cmd:. lpirf ogap fedfunds}

{pstd}Same as above, but use 3 lags and estimate 4 steps{p_end}
{phang2}{cmd:. lpirf ogap fedfunds, lags(1/3) step(4)}

{pstd}Same as above, but request robust standard errors{p_end}
{phang2}{cmd:. lpirf ogap fedfunds, lags(1/3) step(4) vce(robust)}

{pstd}Fit local-projection model, treating one variable as exogenous{p_end}
{phang2}{cmd:. lpirf ogap inflation, exog(fedfunds)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:lpirf} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2:Scalars}{p_end}
{synopt:{cmd:e(N)}}number of observations{p_end}
{synopt:{cmd:e(k)}}number of parameters{p_end}
{synopt:{cmd:e(k_endog)}}number of dependent variables{p_end}
{synopt:{cmd:e(k_exog)}}number of exogenous variables{p_end}
{synopt:{cmd:e(k_impulses)}}number of impulse variables{p_end}
{synopt:{cmd:e(k_responses)}}number of response variables{p_end}
{synopt:{cmd:e(k_controls)}}number of control variables{p_end}
{synopt:{cmd:e(df_r)}}residual degrees of freedom ({cmd:small} only){p_end}
{synopt:{cmd:e(tmin)}}minimum time in sample{p_end}
{synopt:{cmd:e(tmax)}}maximum time in sample{p_end}
{synopt:{cmd:e(step)}}maximum step{p_end}
{synopt:{cmd:e(rank)}}rank of {cmd:e(V)}{p_end}

{p2col 5 23 26 2:Macros}{p_end}
{synopt:{cmd:e(cmd)}}{cmd:lpirf}{p_end}
{synopt:{cmd:e(cmdline)}}command as typed{p_end}
{synopt:{cmd:e(depvar)}}names of dependent variables{p_end}
{synopt:{cmd:e(title)}}title in estimation output{p_end}
{synopt:{cmd:e(allcontrols)}}list of control variables used in each projection{p_end}
{synopt:{cmd:e(tsfmt)}}format of the time variable{p_end}
{synopt:{cmd:e(tvar)}}variable denoting time within groups{p_end}
{synopt:{cmd:e(tmins)}}formatted minimum time{p_end}
{synopt:{cmd:e(tmaxs)}}formatted maximum time{p_end}
{synopt:{cmd:e(lags)}}lags used in controls{p_end}
{synopt:{cmd:e(dfk)}}{cmd:dfk}, if specified{p_end}
{synopt:{cmd:e(small)}}{cmd:small}, if specified{p_end}
{synopt:{cmd:e(endog)}}names of endogenous variables{p_end}
{synopt:{cmd:e(exog)}}names of exogenous variables{p_end}
{synopt:{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt:{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt:{cmd:e(properties)}}{cmd:b V}{p_end}

{p2col 5 23 26 2:Matrices}{p_end}
{synopt:{cmd:e(b)}}coefficient vector{p_end}
{synopt:{cmd:e(V)}}variance–covariance matrix of the estimators{p_end}

{p2col 5 23 26 2:Functions}{p_end}
{synopt:{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}

INCLUDE help rtable
