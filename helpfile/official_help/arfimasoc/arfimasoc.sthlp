{smcl}
{* *! version 1.0.2  12jan2023}{...}
{viewerdialog arfimasoc "dialog arfimasoc"}{...}
{vieweralsosee "[TS] arfimasoc" "mansection TS arfimasoc"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] arfima" "help arfima"}{...}
{vieweralsosee "[TS] arimasoc" "help arimasoc"}{...}
{vieweralsosee "[TS] varsoc" "help varsoc"}{...}
{viewerjumpto "Syntax" "arfimasoc##syntax"}{...}
{viewerjumpto "Menu" "arfimasoc##menu"}{...}
{viewerjumpto "Description" "arfimasoc##description"}{...}
{viewerjumpto "Links to PDF documentation" "arfimasoc##linkspdf"}{...}
{viewerjumpto "Options" "arfimasoc##options"}{...}
{viewerjumpto "Examples" "arfimasoc##examples"}{...}
{viewerjumpto "Stored results" "arfimasoc##results"}{...}
{p2colset 1 19 21 2}{...}
{p2col:{bf:[TS] arfimasoc} {hline 2}}Obtain lag-order selection statistics for
ARFIMAs{p_end}
{p2col:}({mansection TS arfimasoc:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:arfimasoc}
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
{synopt :{opth arfimaopts:(arfimasoc##arfimaopts:opts)}}specify options of {cmd:arfima} for model estimation{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
You must {opt tsset} your data before using {opt arfimasoc}; see 
{manhelp tsset TS}.{p_end}
{p 4 6 2}
{it:depvar} and {it:indepvars} may contain time-series operators;
see {help tsvarlist}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Time series > ARFIMA > Lag-order selection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:arfimasoc} reports Akaike's information criterion (AIC), Schwarz's
Bayesian information criterion (BIC), and the Hannan and Quinn information
criterion (HQIC) for a series of autoregressive fractionally integrated
moving-average (ARFIMA) models.  These criteria are used to select the number
of autoregressive (AR) and moving-average (MA) lags to be used in the ARFIMA
model.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TS arfimasocQuickstart:Quick start}

        {mansection TS arfimasocRemarksandexamples:Remarks and examples}

        {mansection TS arfimasocMethodsandformulas:Methods and formulas}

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

{marker arfimaopts}{...}
{phang}
{opt arfimaopts(opts)} specifies options of {cmd:arfima} to include
in the ARFIMAs fit by {cmd:arfimasoc}.  {it:opts} may be {cmd:noconstant},
{cmd:smemory}, {cmd:difficult}, {cmd:technique()}, {cmd:iterate()},
{cmd:tolerance()}, {cmd:ltolerance()}, {cmd:nrtolerance()},
{cmd:gtolerance()}, {cmd:nonrtolerance}, and {cmd:collinear}.
See {manhelp arfima TS} for a description of these options.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}

{pstd}Compute AIC, BIC, and HQIC to aid in the lag-order selection before
ARFIMA estimation of the federal funds rate, using a default of 2 AR lags
and 2 MA lags{p_end}
{phang2}{cmd:. arfimasoc fedfunds}{p_end}

{pstd}Same as above, but include up to three AR lags and up to one MA
lag{p_end}
{phang2}{cmd:. arfimasoc fedfunds, maxar(3) maxma(1)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:arfimasoc} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{synopt:{cmd:r(ar_max)}}maximum AR lag order{p_end}
{synopt:{cmd:r(ma_max)}}maximum MA lag order{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:r(depvar)}}name of endogenous variable{p_end}
{synopt:{cmd:r(covariates)}}names of exogenous variables{p_end}
{synopt:{cmd:r(aic_sel)}}selected ARFIMA model by AIC{p_end}
{synopt:{cmd:r(bic_sel)}}selected ARFIMA model by BIC{p_end}
{synopt:{cmd:r(hqic_sel)}}selected ARFIMA model by HQIC{p_end}
{synopt:{cmd:r(ll_sel)}}selected ARFIMA model by LL{p_end}
{synopt:{cmd:r(aic_cmd)}}selected ARFIMA command by AIC{p_end}
{synopt:{cmd:r(bic_cmd)}}selected ARFIMA command by BIC{p_end}
{synopt:{cmd:r(hqic_cmd)}}selected ARFIMA command by HQIC{p_end}
{synopt:{cmd:r(ll_cmd)}}selected ARFIMA command by LL{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt:{cmd:r(table)}}table of results{p_end}
{synopt:{cmd:r(converged)}}{cmd:1} if converged, {cmd:0} otherwise{p_end}
{p2colreset}{...}
