{smcl}
{* *! version 1.3.9  12apr2021}{...}
{viewerdialog ir "dialog ir"}{...}
{viewerdialog iri "dialog iri"}{...}
{vieweralsosee "[R] Epitab" "mansection R Epitab"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ST] stcox" "help stcox"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] bitest" "help bitest"}{...}
{vieweralsosee "[R] ci" "help ci"}{...}
{vieweralsosee "[R] dstdize" "help dstdize"}{...}
{vieweralsosee "[R] poisson" "help poisson"}{...}
{vieweralsosee "[R] tabulate twoway" "help tabulate_twoway"}{...}
{vieweralsosee "[U] 19 Immediate commands" "help immed"}{...}
{viewerjumpto "Syntax" "ir##syntax"}{...}
{viewerjumpto "Menu" "ir##menu"}{...}
{viewerjumpto "Description" "ir##description"}{...}
{viewerjumpto "Links to PDF documentation" "ir##linkspdf"}{...}
{viewerjumpto "Options" "ir##options"}{...}
{viewerjumpto "Examples" "ir##examples"}{...}
{viewerjumpto "Video example" "ir##video"}{...}
{viewerjumpto "Stored results" "ir##results"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[R] Epitab} {hline 2}}Tables for epidemiologists (ir and iri)
{p_end}
{p2col:}({mansection R Epitab:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 14 2}{cmd:ir} {it:var_case} {it:var_exposed} {it:var_time} {ifin}
[{it:{help ir##weight:weight}}]
[{cmd:,} {it:{help ir##ir_options:ir_options}}]


{p 8 14 2}{cmd:iri} {it:#a #b #N1 #N2} [{cmd:,}
{it:{help ir##iri_options:iri_options}}]


{synoptset 24 tabbed}{...}
{marker ir_options}{...}
{synopthdr :ir_options}
{synoptline}
{syntab:Options}
{synopt :{cmd:by(}{varname} [{cmd:,} {opt mis:sing}]{cmd:)}}stratify on {it:varname}{p_end}
{synopt :{opt es:tandard}}combine external weights with within-stratum statistics{p_end}
{synopt :{opt is:tandard}}combine internal weights with within-stratum statistics{p_end}
{synopt :{opth s:tandard(varname)}}combine user-specified weights with within-stratum statistics{p_end}
{synopt :{opt p:ool}}display pooled estimate{p_end}
{synopt :{opt noc:rude}}do not display crude estimate{p_end}
{synopt :{opt noh:om}}do not display homogeneity test{p_end}
{synopt :{opt ird}}calculate standardized incidence-rate difference (IRD){p_end}
{synopt :{opt midp}}display {it:p}-values calculated using mid-{it:p} adjustment
(unstratified only); the default{p_end}
{synopt :{opt exact}}display exact {it:p}-values without mid-{it:p} adjustment
(unstratified only){p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synoptline}
{p2colreset}{...}

{synoptset 24}{...}
{marker iri_options}{...}
{synopthdr :iri_options}
{synoptline}
{synopt :{opt midp}}display {it:p}-values calculated using mid-{it:p} adjustment;
the default{p_end}
{synopt :{opt exact}}display exact {it:p}-values without mid-{it:p} adjustment{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synoptline}
{p2colreset}{...}

{p 4 6 2}
{cmd:collect} is allowed with {cmd:ir} and {cmd:iri}; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}{opt fweight}s are allowed; see {help weight}.


{marker menu}{...}
{title:Menu}

    {title:ir}
{phang2}
{bf:Statistics > Epidemiology and related > Tables for epidemiologists >}
       {bf:Incidence-rate ratio}

    {title:iri}

{phang2}
{bf:Statistics > Epidemiology and related > Tables for epidemiologists >}
        {bf:Incidence-rate ratio calculator}


{marker description}{...}
{title:Description}

{pstd}
{cmd:ir} is used with incidence-rate (incidence-density or person-time) data.
It calculates point estimates and confidence intervals for the incidence-rate 
ratio (IRR) and IRD, along with attributable or prevented fractions for the 
exposed and total population.  {cmd:iri} is the immediate form of
{cmd:ir}; see {help immed}.  Also see {manhelp poisson R} and
{manhelp stcox ST} for related commands.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R EpitabQuickstart:Quick start}

        {mansection R EpitabRemarksandexamples:Remarks and examples}

        {mansection R EpitabMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Options}

{phang}
{cmd:by(}{varname} [{cmd:,} {opt missing}]{cmd:)} specifies that the tables be
stratified on {it:varname}.  Missing categories in {it:varname} are omitted
from the stratified analysis, unless option {cmd:missing} is specified within
{cmd:by()}.  Within-stratum statistics are shown and then combined with
Mantel-Haenszel weights.  If {opt estandard}, {opt istandard}, or
{cmd:standard()} is also specified (see below), the weights specified are used
in place of Mantel-Haenszel weights.

{phang}
{opt estandard}, {opt istandard}, and {opth standard(varname)}
request that within-stratum statistics be combined with 
external, internal, or user-specified weights to produce a standardized 
estimate.  These options are mutually exclusive and can be used only when 
{opt by()} is also specified.  (When {opt by()} is specified without one of 
these options, Mantel-Haenszel weights are used.)

{pmore}
{opt estandard} external weights are the person-time for the unexposed
controls.

{pmore}
{cmd:istandard} internal weights are the person-time for the exposed controls.
{opt istandard} can be used to produce, among other things, standardized
mortality ratios (SMRs).

{pmore}
{opt standard(varname)} allows user-specified weights.  {it:varname} 
must contain a constant within stratum and be nonnegative.  The scale of 
{it:varname} is irrelevant.

{phang}
{opt pool} specifies that, in a stratified 
analysis, the directly pooled estimate also be displayed.  The pooled estimate 
is a weighted average of the stratum-specific estimates using inverse-variance 
weights, which are the inverse of the variance of the stratum-specific estimate.
{opt pool} is relevant only if {opt by()} is also specified.

{phang}
{opt nocrude} specifies that in a stratified
analysis the crude estimate -- an estimate obtained without regard to 
strata -- not be displayed.  {opt nocrude} is relevant only if {opt by()} 
is also specified.

{phang}
{opt nohom} specifies that a chi-squared 
test of homogeneity not be included in the output of a stratified analysis.  
This tests whether the exposure effect is the same across strata and can be 
performed for any pooled estimate -- directly pooled or Mantel-Haenszel.  
{opt nohom} is relevant only if {opt by()} is also specified.

{phang}
{opt ird} may be used only with {opt estandard}, {opt istandard}, or
{opt standard()}.  It requests that {cmd:ir} calculate the standardized 
IRD rather than the default IRR.

{phang}
{cmd:midp} ({cmd:ir} without {cmd:by()} and {cmd:iri}), the default, displays
mid-{it:p}-adjusted {it:p}-values for one-sided and two-sided tests of IRD.  The tests
of IRD are not available with {cmd:ir} for stratified analysis, so {cmd:midp}
is not allowed in combination with {cmd:by()}.  Only one of {cmd:exact} or
{cmd:midp} may be specified.

{phang}
{cmd:exact} ({cmd:ir} without {cmd:by()} and {cmd:iri}) displays exact
{it:p}-values for one-sided and two-sided tests of IRD instead of the default
mid-{it:p}-adjusted {it:p}-values.  This option produces {it:p}-values that
are more conservative than the mid-{it:p}-adjusted {it:p}-values.  When counts
of exposed and unexposed cases are both large, {cmd:exact} and {cmd:midp} give
similar results.  The tests of IRD are not available with {cmd:ir} for
stratified analysis, so {cmd:exact} is not allowed in combination with
{cmd:by()}.  Only one of {cmd:exact} or {cmd:midp} may be specified.

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for confidence
intervals.  The default is {cmd:level(95)} or as set by {helpb set level}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse irxmpl}

{pstd}List the data{p_end}
{phang2}{cmd:. list}

{pstd}Calculate IRRs, IRDs, etc.{p_end}
{phang2}{cmd:. ir cases exposed time}

{pstd}Immediate form of above command{p_end}
{phang2}{cmd:. iri 15 41 19017 28010}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse rm}

{pstd}List the data{p_end}
{phang2}{cmd:. list}

{pstd}Perform stratified analysis of the IRR{p_end}
{phang2}{cmd:. ir deaths male pyears, by(age)}

{pstd}Same as above, but report 90% confidence intervals{p_end}
{phang2}{cmd:. ir deaths male pyears, by(age) level(90)}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse dollhill2}

{pstd}List the data{p_end}
{phang2}{cmd:. list}

{pstd}Perform stratified analysis of the IRR, reporting 90% 
confidence intervals{p_end}
{phang2}{cmd:. ir deaths smokes pyears, by(age) level(90)}

{pstd}Perform stratified analysis of the standardized IRR,
reporting 90% confidence intervals{p_end}
{phang2}{cmd:. ir deaths smokes pyears, by(age) level(90) istandard}

{pstd}Same as above, but also display the directly pooled estimate{p_end}
{phang2}{cmd:. ir deaths smokes pyears, by(age) level(90) istandard pool}

{pstd}Same as above, but compute the standardized IRD,
rather than the IRR{p_end}
{phang2}{cmd:. ir deaths smokes pyears, by(age) level(90) istandard pool ird}

{pstd}Perform stratified analysis of the standardized IRR,
making weights proportional to person-time of the unexposed group{p_end}
{phang2}{cmd:. ir deaths smokes pyears, by(age) estandard}

{pstd}Create a variable that is always equal to 1{p_end}
{phang2}{cmd:. generate conswgt = 1}

{pstd}Perform stratified analysis of the standardized IRR,
weighting each age category equally{p_end}
{phang2}{cmd:. ir deaths smokes pyears, by(age) standard(conswgt)}{p_end}
    {hline}


{marker video}{...}
{title:Video example}

{phang}
{browse "http://www.youtube.com/watch?v=6JANRVFxqAw":Incidence-rate ratios calculator}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:ir} (without {cmd:by()}) and {cmd:iri} store the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 27 2: Scalars}{p_end}
{synopt :{cmd:r(ird)}}IRD{p_end}
{synopt :{cmd:r(lb_ird)}}lower CI bound for IRD{p_end}
{synopt :{cmd:r(ub_ird)}}upper CI bound for IRD{p_end}
{synopt :{cmd:r(irr)}}IRR{p_end}
{synopt :{cmd:r(lb_irr)}}lower CI bound for IRR{p_end}
{synopt :{cmd:r(ub_irr)}}upper CI bound for IRR{p_end}
{synopt :{cmd:r(afe)}}attributable fraction among exposed{p_end}
{synopt :{cmd:r(lb_afe)}}lower CI bound for attributable fraction among exposed{p_end}
{synopt :{cmd:r(ub_afe)}}upper CI bound for attributable fraction among exposed{p_end}
{synopt :{cmd:r(afp)}}attributable fraction for the population{p_end}
{synopt :{cmd:r(p_lower_midp)}}lower one-sided {it:p}-value with mid-{it:p} adjustment{p_end}
{synopt :{cmd:r(p_upper_midp)}}upper one-sided {it:p}-value with mid-{it:p} adjustment{p_end}
{synopt :{cmd:r(p_twosided_midp)}}two-sided {it:p}-value with mid-{it:p} adjustment{p_end}
{synopt :{cmd:r(p_lower_exact)}}lower one-sided exact {it:p}-value{p_end}
{synopt :{cmd:r(p_upper_exact)}}upper one-sided exact {it:p}-value{p_end}
{synopt :{cmd:r(p_twosided_exact)}}two-sided exact {it:p}-value{p_end}

{pstd}
{cmd:ir, by()} stores the following in {cmd:r()}:

{p2col 5 23 27 2: Scalars}{p_end}
{synopt :{cmd:r(irr)}}Mantel-Haenszel IRR, if option {cmd:ird} is not specified{p_end}
{synopt :{cmd:r(lb_irr)}}lower CI bound for Mantel-Haenszel IRR{p_end}
{synopt :{cmd:r(ub_irr)}}upper CI bound for Mantel-Haenszel IRR{p_end}
{synopt :{cmd:r(ird)}}Mantel-Haenszel IRD, if option {cmd:ird} is specified{p_end}
{synopt :{cmd:r(lb_ird)}}lower CI bound for Mantel-Haenszel IRD{p_end}
{synopt :{cmd:r(ub_ird)}}upper CI bound for Mantel-Haenszel IRD{p_end}
{synopt :{cmd:r(crude)}}crude IRR or, if option {cmd:ird} is specified, crude
IRD{p_end}
{synopt :{cmd:r(lb_crude)}}lower CI bound for the crude IRR or IRD{p_end}
{synopt :{cmd:r(ub_crude)}}upper CI bound for the crude IRR or IRD{p_end}
{synopt :{cmd:r(pooled)}}pooled IRR or, if option {cmd:ird} is specified,
pooled IRD{p_end}
{synopt :{cmd:r(lb_pooled)}}lower CI bound for pooled IRR or IRD{p_end}
{synopt :{cmd:r(ub_pooled)}}upper CI bound for pooled IRR or IRD{p_end}
{synopt :{cmd:r(df)}}degrees of freedom for homogeneity chi-squared test{p_end}
{synopt :{cmd:r(chi2_mh)}}Mantel-Haenszel homogeneity chi-squared{p_end}
{synopt :{cmd:r(chi2_p)}}pooled homogeneity chi-squared, if option {cmd:pool} is specified{p_end}
{p2colreset}{...}
