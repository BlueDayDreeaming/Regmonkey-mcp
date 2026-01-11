{smcl}
{* *! version 1.0.2  12jan2023}{...}
{viewerdialog arimasoc "dialog arimasoc"}{...}
{vieweralsosee "[TS] arimasoc" "mansection TS arimasoc"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] arima" "help arima"}{...}
{vieweralsosee "[TS] arfimasoc" "help arfimasoc"}{...}
{vieweralsosee "[TS] varsoc" "help varsoc"}{...}
{viewerjumpto "Syntax" "arimasoc##syntax"}{...}
{viewerjumpto "Menu" "arimasoc##menu"}{...}
{viewerjumpto "Description" "arimasoc##description"}{...}
{viewerjumpto "Links to PDF documentation" "arimasoc##linkspdf"}{...}
{viewerjumpto "Options" "arimasoc##options"}{...}
{viewerjumpto "Examples" "arimasoc##examples"}{...}
{viewerjumpto "Stored results" "arimasoc##results"}{...}
{p2colset 1 18 20 2}{...}
{p2col:{bf:[TS] arimasoc} {hline 2}}Obtain lag-order selection statistics for
ARMAs{p_end}
{p2col:}({mansection TS arimasoc:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:arimasoc}
{depvar}
[{indepvars}]
{ifin}
[{cmd:,} {it:options}]

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt maxar(#)}}set maximum AR order to {it:#}; default is {cmd:maxar(2)}{p_end}
{synopt :{opt maxma(#)}}set maximum MA order to {it:#}; default is {cmd:maxma(2)}{p_end}
{synopt :{opt n(#)}}use N when calculating BIC and HQIC{p_end}
{synopt :{opth arimaopts:(arimasoc##arimaopts:opts)}}specify options of {cmd:arima} for model estimation{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
You must {opt tsset} your data before using {opt arimasoc};
see {manhelp tsset TS}.{p_end}
{p 4 6 2}
{it:depvar} and {it:indepvars} may contain time-series operators;
see {help tsvarlist}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Time series > ARIMA and ARMAX > Lag-order selection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:arimasoc} reports Akaike's information criterion (AIC), Schwarz's
Bayesian information criterion (BIC), and the Hannan and Quinn information
criterion (HQIC) for a series of autoregressive moving-average (ARMA) models.
These criteria are used to select the number of autoregressive (AR) and
moving-average (MA) lags to be used in the ARMA model.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TS arimasocQuickstart:Quick start}

        {mansection TS arimasocRemarksandexamples:Remarks and examples}

        {mansection TS arimasocMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt maxar(#)} specifies the maximum AR lag order for which the information
criteria are to be calculated.  The default is {cmd:maxar(2)}.

{phang}
{opt maxma(#)} specifies the maximum MA lag order for which the information
criteria are to be calculated.  The default is {cmd:maxma(2)}.

{phang}
{opt n(#)} sets N to be used when calculating BIC and HQIC;
see {manhelp ic_note R:IC note}.

{marker arimaopts}{...}
{phang}
{opt arimaopts(opts)} specifies options of {cmd:arima} to include in
the ARMAs fit by {cmd:arimasoc}.  {it:opts} may be 
{cmd:noconstant}, {cmd:sarima()}, {cmd:mar()}, {cmd:mma()},
{cmd:condition}, {cmd:savespace}, {cmd:diffuse}, {cmd:difficult}, 
{cmd:technique()}, {cmd:iterate()}, {cmd:tolerance()}, {cmd:ltolerance()},
{cmd:nrtolerance()}, {cmd:gtolerance()}, {cmd:nonrtolerance}, and
{cmd:collinear}.  See {manhelp arima TS} for a description of these options.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}

{pstd}Compute AIC, BIC, and HQIC to aid in the lag-order selection before
autoregressive integrated moving-average estimation of the output gap, using a
default of 2 AR lags and 2 MA lags{p_end}
{phang2}{cmd:. arimasoc ogap}{p_end}

{pstd}Same as above, but include up to three AR lags and up to one MA
lag{p_end}
{phang2}{cmd:. arimasoc ogap, maxar(3) maxma(1)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:arimasoc} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{synopt:{cmd:r(ar_max)}}maximum AR lag order{p_end}
{synopt:{cmd:r(ma_max)}}maximum MA lag order{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:r(depvar)}}name of endogenous variable{p_end}
{synopt:{cmd:r(covariates)}}names of exogenous variables{p_end}
{synopt:{cmd:r(aic_sel)}}selected ARMA model by AIC{p_end}
{synopt:{cmd:r(bic_sel)}}selected ARMA model by BIC{p_end}
{synopt:{cmd:r(hqic_sel)}}selected ARMA model by HQIC{p_end}
{synopt:{cmd:r(ll_sel)}}selected ARMA model by LL{p_end}
{synopt:{cmd:r(aic_cmd)}}selected ARMA command by AIC{p_end}
{synopt:{cmd:r(bic_cmd)}}selected ARMA command by BIC{p_end}
{synopt:{cmd:r(hqic_cmd)}}selected ARMA command by HQIC{p_end}
{synopt:{cmd:r(ll_cmd)}}selected ARMA command by LL{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt:{cmd:r(table)}}table of results{p_end}
{synopt:{cmd:r(converged)}}{cmd:1} if converged, {cmd:0} otherwise{p_end}
{p2colreset}{...}
