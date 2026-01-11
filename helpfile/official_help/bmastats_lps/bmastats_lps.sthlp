{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog "bmastats lps" "dialog bmastats_lps"}{...}
{vieweralsosee "[BMA] bmastats lps" "mansection BMA bmastatslps"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmastats" "help bmastats"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{viewerjumpto "Syntax" "bmastats_lps##syntax"}{...}
{viewerjumpto "Menu" "bmastats_lps##menu"}{...}
{viewerjumpto "Description" "bmastats_lps##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmastats_lps##linkspdf"}{...}
{viewerjumpto "Options" "bmastats_lps##options"}{...}
{viewerjumpto "Examples" "bmastats_lps##examples"}{...}
{viewerjumpto "Stored results" "bmastats_lps##results"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[BMA] bmastats lps} {hline 2}}Log predictive-score after BMA
regression{p_end}
{p2col:}({mansection BMA bmastatslps:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Summarize LPS for current estimation results

{p 8 16 2}
{cmd:bmastats} {cmd:lps}
{ifin}
[{cmd:,} {opt sig:ma2(#)}
{opt gen:erate}{cmd:(}{newvar}[{cmd:, double}]{cmd:)}]


{pstd}
Summarize LPS for multiple estimation results

{p 8 16 2}
{cmd:bmastats} {cmd:lps}
{help bmastats_lps##namelist:{it:namelist}} 
{ifin} [{cmd:,}
{opt sig:ma2}{cmd:(}{help bmastats_lps##sigmaspec:{it:#} [{it:#} [...]]}{cmd:)}
{opt gen:erate}{cmd:(}{help bmastats_lps##newvarspec:{it:newvarspec}}[{cmd:, double}]{cmd:)} {cmd:compact}]


{marker namelist}{...}
{phang}
{it:namelist} includes names of previously stored estimation results
after {cmd:bmaregress}.  The current (active) results are the default.

{marker newvarspec}{...}
{phang}
{it:newvarspec} is a {newvar} for a single estimation result or
{it:{help newvarlist}} or
{it:{help newvarlist##stub*:stub}}{cmd:*}
for multiple estimation results.

{phang}
{cmd:collect} is allowed; see {help prefix}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Log predictive-score}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmastats lps} computes and optionally stores in a new variable the
log predictive-score (LPS) for observations after the {helpb bmaregress}
command.  LPS is used to assess the predictive performance of
Bayesian model averaging (BMA) models.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmastatslpsQuickstart:Quick start}

        {mansection BMA bmastatslpsRemarksandexamples:Remarks and examples}

        {mansection BMA bmastatslpsMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{marker sigmaspec}{...}
{phang}
{cmd:sigma2(}{it:#} [{it:#} [...]]{cmd:)} specifies the variance to be used to
compute the entropy.  With out-of-sample observations, the posterior mean
estimate of the error variance from {cmd:bmaregress} is used.  With multiple
estimation results, you can specify just one variance value to be used for all
estimation results or specific values for each result.  A missing value
({cmd:.}) in place of a {it:#} means that the default variance estimate is to
be used for the corresponding estimation result.  This option is useful to
compute the entropy more precisely when the variance is known, such as during
simulation studies.

{phang}
{cmd:generate(}{help bmastats_lps##newvarspec:{it:newvarspec}}[{cmd:,} {cmd:double}]{cmd:)} specifies the name (or names)
of new variables to store the LPS values.  A new variable name is specified
with one estimation result.  A list of new variable names or 
{it:{help newvarlist##stub*:stub}}{cmd:*}
is specified with multiple estimation results.

{phang2}
{cmd:double} specifies that the new variables be stored as double.  If the
{cmd:double} suboption is not specified, the variables are stored using the
current type as set by {cmd:set type} (see {manhelp generate D}), which is
{cmd:float} by default.

{phang}
{cmd:compact} specifies that multiple estimation results be displayed in a
compact form.  By default, a separate header and table are displayed for each
estimation result.  If option {cmd:compact} is specified, the results are
displayed in one table with a common header.  If the variances differ across
multiple estimation results, the variance and entropy are not reported in the
header. This option requires at least two estimation results.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse chd}{p_end}
{phang2}{cmd:. splitsample, generate(sample) nsplit(5) rseed(100)}{p_end}
{phang2}{cmd:. generate double lsbp = log(sbp)}{p_end}
{phang2}{cmd:. bmaregress lsbp tobacco-age if sample != 5}

{pstd}Compute and summarize LPS for all observations{p_end}
{phang2}{cmd:. bmastats lps}

{pstd}Compute LPS for the observations in the test sample identified by 
{cmd:sample == 5}{p_end}
{phang2}{cmd:. bmastats lps if sample == 5}

{pstd}As above, but use a known variance value of 0.02 to compute the 
entropy{p_end}
{phang2}{cmd:. bmastats lps if sample == 5, sigma2(0.02)}
	
{pstd}As above, but store the LPS values in new variable {cmd:lps_var}{p_end}
{phang2}{cmd:. bmastats lps if sample == 5, generate(lps_var) sigma2(0.02)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bmastats lps} stores the following in {cmd:r()} with one estimation
result:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(N)}}number of observations{p_end}
{synopt :{cmd:r(sigma2)}}variance used to compute entropy{p_end}
{synopt :{cmd:r(entropy)}}entropy estimate{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(name)}}name of the estimation result (if any specified){p_end}
{synopt :{cmd:r(pmptype)}}{cmd:analytical} or {cmd:frequency}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(summary)}}summary matrix with mean, minimum, and maximum LPS{p_end}
{pstd}
{cmd:bmastats lps} stores the following in {cmd:r()} for each {it:#}th estimation result: 

{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(N}{it:#}{cmd:)}}number of observations{p_end}
{synopt :{cmd:r(sigma2_}{it:#}{cmd:)}}variance used to compute entropy{p_end}
{synopt :{cmd:r(entropy}{it:#}{cmd:)}}entropy estimate{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(name}{it:#}{cmd:)}}name of the {it:#}th estimation
result{p_end}
{synopt :{cmd:r(pmptype}{it:#}{cmd:)}}{cmd:analytical} or {cmd:frequency}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(summary}{it:#}{cmd:)}}summary matrix with mean, minimum, and
maximum LPS{p_end}


{pstd}
{cmd:bmastats lps, compact} stores the following in {cmd:r()} with multiple 
estimation results:

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(names)}}names of estimation results{p_end}
{synopt :{cmd:r(pmptypes)}}type of PMP for each model: {cmd:analytical} or
{cmd:frequency}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(N)}}numbers of observations{p_end}
{synopt :{cmd:r(sigma2)}}variances used to compute entropy{p_end}
{synopt :{cmd:r(entropy)}}entropy estimates{p_end}
{synopt :{cmd:r(summary)}}summary matrix with mean, minimum, and maximum LPS for all estimation results{p_end}
{p2colreset}{...}
