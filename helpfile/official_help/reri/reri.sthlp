{smcl}
{* *! version 1.0.1  02may2023}{...}
{viewerdialog reri "dialog reri"}{...}
{vieweralsosee "[R] reri" "mansection R reri"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] binreg" "help binreg"}{...}
{vieweralsosee "[R] Epitab" "help epitab"}{...}
{vieweralsosee "[R] logistic" "help logistic"}{...}
{vieweralsosee "[R] nbreg" "help nbreg"}{...}
{vieweralsosee "[R] poisson" "help poisson"}{...}
{vieweralsosee "[ST] stcox" "help stcox"}{...}
{vieweralsosee "[ST] stintcox" "help stintcox"}{...}
{vieweralsosee "[ST] stintreg" "help stintreg"}{...}
{vieweralsosee "[ST] streg" "help streg"}{...}
{viewerjumpto "Syntax" "reri##syntax"}{...}
{viewerjumpto "Menu" "reri##menu"}{...}
{viewerjumpto "Description" "reri##description"}{...}
{viewerjumpto "Links to PDF documentation" "reri##linkspdf"}{...}
{viewerjumpto "Options" "reri##options"}{...}
{viewerjumpto "Examples" "reri##examples"}{...}
{viewerjumpto "Stored results" "reri##results"}{...}
{p2colset 1 13 15 2}{...}
{p2col:{bf:[R] reri} {hline 2}}Relative excess risk due to interaction{p_end}
{p2col:}({mansection R reri:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:reri}
{it:cmd}
{depvar}
{it:var1}
{it:var2}
[{it:control_vars}]
{ifin} 
[{help reri##weight:{it:weight}}]
[{cmd:,} {help reri##optstable:{it:options}} {it:cmd_options}]


{marker cmd}{...}
{phang}
{it:cmd} defines the estimation command to be executed and may be one
of the following:

{pmore2}
{helpb binreg},
{helpb logistic},
{helpb nbreg},
{helpb poisson},
{helpb stcox},
{helpb stintcox},
{helpb stintreg}, and
{helpb streg}

{phang}
{it:depvar} is required for all except {cmd:stcox}, {cmd:stintcox},
{cmd:stintreg}, and {cmd:streg}, which do not allow {it:depvar}.

{phang}
{it:var1} and {it:var2} are binary variables (integer valued and
nonnegative) whose interactions are to be tested for additivity.

{marker optstable}{...}
{synoptset 18 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opt baselevel1(#)}}specify base level for {it:var1}{p_end}
{synopt :{opt baselevel2(#)}}specify base level for {it:var2}{p_end}

{syntab:Reporting}
{synopt :{opt noi:sily}}display output from {help reri##cmd:{it:cmd}}{p_end}
{synopt :{opt err}}report interactions as ERR, the default{p_end}
{synopt :{help reri##coeftype:{it:coef_type}}}report interactions as {it:coef_type} rather than ERR{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{opt nofvlab:el}}display numeric values rather than {help label:value labels}{p_end}
{synopt :{opt nolegend}}do not display the legend for the interactions{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{it:var1} and {it:var2} cannot be factor variables, but
{it:control_vars} may contain factor variables; see {help fvvarlists}.{p_end}
{p 4 6 2}
{it:cmd_options} are any options allowed by {it:cmd}, except
options {cmd:or}, {cmd:hr}, {cmd:rd}, and {cmd:vce(jackknife1)} are not allowed
when {it:cmd} is {cmd:binreg}.{p_end}
{p 4 6 2}
When {it:cmd} is {cmd:poisson}, {cmd:vce(robust)} is used by default
when {depvar} is 0/1.{p_end}
{p 4 6 2}
{cmd:bootstrap}, {cmd:by}, {cmd:collect}, {cmd:jackknife}, and {cmd:statsby} 
are allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
Weights are allowed if {it:cmd} allows them; see {help weight}.{p_end}
{p 4 6 2}
All postestimation commands behave as they would after {it:cmd}; 
see the postestimation manual entry for {it:cmd}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Epidemiology and related > Other > Relative excess risk due to interaction (RERI)}


{marker description}{...}
{title:Description}

{pstd}
{cmd:reri} reports three statistics that assess two-way interactions in an
additive model of relative risk.  The statistics are of interest for
determining how two risk factors interact to produce a positive result for the
outcome of interest.  The estimates of the interactions themselves are
reported as excess relative risks (ERRs).  Statistics reported for the
interaction are the relative excess risk due to interaction (RERI),
attributable proportion (AP), and synergy index (SI); {cmd:reri} supports
binomial generalized linear, Poisson, negative binomial, logistic, Cox,
parametric survival, and interval-censored parametric and semiparametric
survival models.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R reriQuickstart:Quick start}

        {mansection R reriRemarksandexamples:Remarks and examples}

        {mansection R reriMethodsandformulas:Methods and formulas}

        {mansection R reriAcknowledgment:Acknowledgment}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{phang}
{opt baselevel1(#)} and {opt baselevel2(#)} specify base levels for {it:var1}
and {it:var2}, respectively, the two variables that give the interactions of
interest.

{pmore}
If {it:var1} and {it:var2} are 0/1 variables, then by default, the RERI
statistic is a test of whether the ERR of interaction 01 (01 meaning {it:var1}
= 0 and {it:var2} = 1) plus the ERR of interaction 10 equals the ERR of
interaction 11.  In shorthand notation, we say we are testing 01 + 10 = 11 on
the ERR scale.

{pmore}
Specifying {opt baselevel1(#)} or {opt baselevel2(#)} allows the base levels
of the interactions to be changed.  For example, with 0/1 variables,
{cmd:baselevel1(1)} sets the base level for {it:var1} to 1, and RERI tests
whether 11 + 00 = 01.

{pmore}
If {opt baselevel1(#)} is not specified, the base level of {it:var1} is the
default base level of the factor variable {cmd:i.}{it:var1}.  The default base
level is the smallest of the two values of {it:var1}, unless the default has
been changed by {cmd:fvset}.  This is similarly true for {opt baselevel2(#)}
and {it:var2}.  See {findalias frfvvarlistsbl} and {manlink R fvset}.  Note
that base levels cannot be set using factor-variable notation when specifying
{it:var1} and {it:var2}.

{dlgtab:Reporting}

{phang}
{opt noisily} displays all output from {help reri##cmd:{it:cmd}}.

{phang}
{opt err} specifies that the coefficients of the interactions be displayed as
ERRs.  This is the default.  ERR is equal to relative risk minus one.
See {mansection R reriRemarksandexamplesIntroduction:{it:Introduction}}
in {it:Remarks and examples} of {bf:[R] reri}.

{marker coeftype}{...}
{phang}
{it:coef_type} specifies an alternative scale for the coefficients of the
interactions instead of ERRs.  Allowed {it:coef_type} depends on {it:cmd} and
can be {cmd:rr}, {cmd:or}, {cmd:irr}, or {cmd:hr}, whichever is allowed by
{it:cmd}.  In addition, {it:coef_type} can be {cmd:coef}, which displays the
interaction terms as unscaled coefficients.

{pmore}
For {cmd:binreg}, {it:coef_type} {cmd:rr} displays the interactions as
relative-risk ratios.  The other models fit by {cmd:binreg} using options
{cmd:or}, {cmd:hr}, and {cmd:rd} are not available with {cmd:reri}.  For
{cmd:logistic}, {it:coef_type} {cmd:or} displays the interactions as odds
ratios.  For {cmd:poisson} and {cmd:nbreg}, {it:coef_type} {cmd:irr} displays
the interactions as incidence-rate ratios.  For {cmd:stcox}, {cmd:stintcox},
{cmd:stintreg}, and {cmd:streg}, {it:coef_type} {cmd:hr} displays the
interactions as hazard ratios.  For the survival-time commands, {cmd:nohr} may
be used as a synonym for {cmd:coef}.

{pmore}
When {cmd:noisily} is specified, {cmd:err} and a {it:coef_type} may be
specified simultaneously.  In this case, the table of interactions displayed
by {cmd:reri} reports ERRs, and the coefficient table produced by {it:cmd}
displays coefficients on the {it:coef_type} scale.

{phang}
{opt level(#)} specifies the confidence level, as a percentage, for confidence
intervals.  The default is {cmd:level(95)} or as set by {helpb set level}.

{phang}
{opt nofvlabel} specifies that numeric values rather than
{help label:value labels} be displayed in the legend and {it:cmd} output.

{phang}
{opt nolegend} suppresses the display of the legend for the interactions.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse nitrates}{p_end}

{pstd}Fit a binomial model of risk with an interaction between {cmd:drug} 
and {cmd:nitrate}; report estimates of the interactions as ERRs{p_end}
{phang2}{cmd:. reri binreg tube drug nitrate}{p_end}

{pstd}Same as above, but report risk ratios for the interactions rather 
than ERRs{p_end}
{phang2}{cmd:. reri binreg tube drug nitrate, rr}{p_end}

{pstd}Same as above, but display the output from {cmd:binreg}; all 
estimates are reported as risk ratios{p_end}
{phang2}{cmd:. reri binreg tube drug nitrate, rr noisily}{p_end}

{pstd}Report ERRs for the interactions from {cmd:reri} and risk ratios 
for the output from {cmd:binreg}{p_end}
{phang2}{cmd:. reri binreg tube drug nitrate, rr err noisily}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse drugtr}{p_end}
{phang2}{cmd:. generate older = cond(age > 56, 1, 0)}{p_end}

{pstd}Fit a Cox model with an interaction between {cmd:drug} and 
{cmd:older}; report estimates of the interactions as ERRs{p_end}
{phang2}{cmd:. reri stcox drug older}{p_end}

{pstd}Set 1 to be the base level for {cmd:drug}, rather than the 
smallest value, 0{p_end}
{phang2}{cmd:. reri stcox drug older, baselevel1(1)}{p_end}

{pstd}Same as above, but report hazard ratios for the interactions 
rather than ERRs{p_end}
{phang2}{cmd:. reri stcox drug older, baselevel1(1) hr}{p_end}

    {hline}

{marker results}{...}
{title:Stored results}

{pstd}
{opt reri} stores the following in {opt r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(N)}}number of observations{p_end}
{synopt :{cmd:r(reri)}}RERI{p_end}
{synopt :{cmd:r(ap)}}AP{p_end}
{synopt :{cmd:r(si)}}SI{p_end}
{synopt :{cmd:r(level)}}confidence level{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:r(reri_table)}}table of results{p_end}
{p2colreset}{...}

{pstd}
The {cmd:e()} and {cmd:r()} stored results from {help reri##cmd:{it:cmd}}
are returned as well.
{p_end}
