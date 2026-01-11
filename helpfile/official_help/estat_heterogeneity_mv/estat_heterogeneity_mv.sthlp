{smcl}
{* *! version 2.0.0  14mar2023}{...}
{viewerdialog estat "dialog estat"}{...}
{vieweralsosee "[META] estat heterogeneity (mv)" "mansection META estatheterogeneity(mv)"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[META] meta mvregress" "help meta mvregress"}{...}
{vieweralsosee "[META] meta mvregress postestimation" "help meta mvregress postestimation"}{...}
{viewerjumpto "Syntax" "estat heterogeneity mv##syntax"}{...}
{viewerjumpto "Menu for estat" "estat heterogeneity mv##menu_estat"}{...}
{viewerjumpto "Description" "estat heterogeneity mv##description"}{...}
{viewerjumpto "Links to PDF documentation" "estat heterogeneity mv##linkspdf"}{...}
{viewerjumpto "Options" "estat heterogeneity mv##options"}{...}
{viewerjumpto "Examples" "estat heterogeneity mv##examples"}{...}
{viewerjumpto "Stored results" "estat heterogeneity mv##results"}{...}
{p2colset 1 36 38 2}{...}
{p2col:{bf:[META] estat heterogeneity (mv)} {hline 2}}Compute multivariate
heterogeneity statistics{p_end}
{p2col:}({mansection META estatheterogeneity(mv):View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:estat} {cmdab:het:erogeneity} [{cmd:,} {it:statistics}]

{marker remethod}{...}
{synoptset 22 tabbed}{...}
{synopthdr:statistics}
{synoptline}
{syntab:Main}
{synopt :{opt coch:ran}}Cochran statistics; the default{p_end}
{synopt :{opt jwr:iley}[{cmd:(}{it:depnames}{cmd:)}]}Jackson-White-Riley
statistics; the default for all dependent variables{p_end}
{synopt :{opt white}}White statistics{p_end}
{synopt :{opt all}}all heterogeneity statistics{p_end}
{synoptline}
{p 4 6 2}
You may specify one or multiple statistics simultaneously.{p_end}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}


INCLUDE help menu_estat


{marker description}{...}
{title:Description}

{pstd}
{cmd:estat heterogeneity} computes multivariate heterogeneity statistics after
a random-effects multivariate meta-regression fit by {cmd:meta mvregress}.  By
default, the multivariate Cochran and Jackson-White-Riley heterogeneity
statistics are computed, but the White statistic is also available.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection META estatheterogeneity(mv)Remarksandexamples:Remarks and examples}

        {mansection META estatheterogeneity(mv)Methodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:cochran}, default, specifies that the multivariate Cochran I^2_Q and
H^2_Q heterogeneity statistics be computed. These statistics are computed
jointly for all dependent variables and thus are not available for each
dependent variable separately. These statistics are displayed by default.

{phang}
{cmd:jwriley}, default, and {opt jwriley(depnames)} specify that
Jackson-White-Riley heterogeneity statistics I^2_{JWR} and R_{JWR} be computed.
These statistics are available jointly for all dependent variables, separately
for each dependent variable, or jointly for any subset of dependent variables.
The statistics for all dependent variables, separately and jointly, are
displayed by default.

{phang2}
{opt jwriley} computes the Jackson-White-Riley heterogeneity statistics jointly
for all dependent variables and separately for each dependent variable.  For
example, if you have three dependent variables {cmd:y1}, {cmd:y2}, and
{cmd:y3}, then the Jackson-White-Riley heterogeneity statistics are computed
separately for each variable and jointly for all variables, resulting in four
I^2_{JWR} statistics and four R_{JWR} statistics.

{phang2}
{opt jwriley(depnames)} computes the Jackson-White-Riley statistics jointly for the
specified dependent variables {it:depnames}. For example, if you have three
dependent variables {cmd:y1}, {cmd:y2}, and {cmd:y3}, you may specify
{cmd:jwriley(y1 y2)} to compute heterogeneity statistics based on dependent
variables {cmd:y1} and {cmd:y2} jointly.

{phang}
{cmd:white} specifies that White I^2 statistics be computed. These
statistics are available only separately for each dependent variable. With one
dependent variable, the White I^2 statistic reduces to the univariate I^2
statistic as reported by
{helpb meta summarize:[META] meta summarize} or
{helpb meta regress:[META] meta regress}.

{phang}
{cmd:all} specifies that all heterogeneity statistics be reported. This option
implies {cmd:cochran}, {cmd:jwriley}, and {cmd:white}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse smokecess}{p_end}
{phang2}{cmd:. meta mvregress yb yc yd, wcovvariables(v*) random(mle, covariance(exchangeable))}

{pstd}Compute the multivariate Cochran and Jackson-White-Riley heterogeneity
statistics{p_end}
{phang2}{cmd:. estat heterogeneity}{p_end}

{pstd}Compute the multivariate Jackson-White-Riley heterogeneity statistics
based on the two dependent variables {cmd:yb} and {cmd:yc}{p_end}
{phang2}{cmd:. estat heterogeneity, jwriley(yb yc)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat heterogeneity} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt :{cmd:r(I2_Q)}}Cochran I^2 heterogeneity statistic (option {cmd:cochran}){p_end}
{synopt :{cmd:r(H2)}}H^2 heterogeneity statistic (option {cmd:cochran}){p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt :{cmd:r(R)}}Jackson-White-Riley R heterogeneity statistics (option {cmd:jwriley}){p_end}
{synopt :{cmd:r(I2_JWR)}}Jackson-White-Riley I^2 heterogeneity statistics (option {cmd:jwriley}){p_end}
{synopt :{cmd:r(I2_W)}}White I^2 heterogeneity statistics (option {cmd:white}){p_end}
{p2colreset}{...}
