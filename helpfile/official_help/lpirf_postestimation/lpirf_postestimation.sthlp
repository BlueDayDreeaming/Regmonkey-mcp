{smcl}
{* *! version 1.0.0  19jan2023}{...}
{vieweralsosee "[TS] lpirf postestimation" "mansection TS lpirfpostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] lpirf" "help lpirf"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf" "help irf"}{...}
{viewerjumpto "Postestimation commands" "lpirf_postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "lpirf_postestimation##linkspdf"}{...}
{viewerjumpto "Examples" "lpirf_postestimation##examples"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[TS] lpirf postestimation} {hline 2}}Postestimation tools for lpirf{p_end}
{p2col:}({mansection TS lpirfpostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation command is of special interest after {cmd:lpirf}:

{synoptset 17}{...}
{synopt:Command}Description{p_end}
{synoptline}
{synopt:{helpb irf}}create and analyze IRFs and FEVDs{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
The following standard postestimation commands are also available:

{synoptset 17}{...}
{synopt:Command}Description{p_end}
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
{p2colreset}{...}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TS lpirfpostestimationRemarksandexamples:Remarks and examples}

        {mansection TS lpirfpostestimationMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. tsset}{p_end}
{phang2}{cmd:. lpirf ogap fedfunds}{p_end}

{pstd}Test equality of two local-projection coefficients{p_end}
{phang2}{cmd:. test _b[ogap:F7.ogap] = _b[ogap:F8.ogap]}

{pstd}Estimate IRFs{p_end}
{phang2}{cmd:. irf create model1, set(myirf.irf)}

{pstd}Graph orthogonalized impulse-response functions{p_end}
{phang2}{cmd:. irf graph oirf, yline(0)}{p_end}
