{smcl}
{* *! version 1.0.0  17apr2023}{...}
{viewerdialog gsbounds "dialog gsbounds"}{...}
{vieweralsosee "[ADAPT] gsbounds" "mansection ADAPT gsbounds"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power" "help power"}{...}
{viewerjumpto "Syntax" "gsbounds##syntax"}{...}
{viewerjumpto "Menu" "gsbounds##menu"}{...}
{viewerjumpto "Description" "gsbounds##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsbounds##linkspdf"}{...}
{viewerjumpto "Options" "gsbounds##options"}{...}
{viewerjumpto "Examples" "gsbounds##examples"}{...}
{viewerjumpto "Stored results" "gsbounds##results"}{...}
{viewerjumpto "References" "gsbounds##references"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[ADAPT] gsbounds} {hline 2}}Boundaries for group sequential trials{p_end}
{p2col:}({mansection ADAPT gsbounds:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Calculate efficacy stopping boundaries

{p 8 16 2}
{cmd:gsbounds}
[{cmd:,} {cmdab:eff:icacy(}{help gsbounds##sntx_boundclass:{it:boundary}}{cmd:)} 
{help gsbounds##sntx_options:{it:options}}]


{pstd}
Calculate futility stopping boundaries

{p 8 16 2}
{cmd:gsbounds,} 
{cmdab:fut:ility(}{help gsbounds##sntx_boundclass:{it:boundary}}[{cmd:,}
{opt bind:ing}]{cmd:)} 
[{help gsbounds##sntx_options:{it:options}}]


{pstd}
Calculate efficacy and futility stopping boundaries

{p 8 16 2}
{cmd:gsbounds,}
{cmdab:eff:icacy(}{help gsbounds##sntx_boundclass:{it:boundary}}{cmd:)} 
{cmdab:fut:ility(}{help gsbounds##sntx_boundclass:{it:boundary}}[{cmd:,}
{opt bind:ing}]{cmd:)}
[{help gsbounds##sntx_options:{it:options}}]


INCLUDE help gs_sntx_boundclass.ihlp

{marker sntx_options}{...}
{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{cmdab:eff:icacy(}{help gsbounds##sntx_boundclass:{it:boundary}}{cmd:)}}boundary for efficacy stopping; if neither {cmd:efficacy()} nor {cmd:futility()} is specified, the default is {cmd:efficacy(obfleming)}{p_end}
{synopt :{cmdab:fut:ility(}{help gsbounds##sntx_boundclass:{it:boundary}}[{cmd:,} {opt bind:ing}]{cmd:)}}boundary for futility stopping; use {cmd:binding} to request binding futility bounds (default is nonbinding){p_end}
{synopt :{opt nlooks(#)}}total number of analyses ({cmd:nlooks()} - 1 interim analyses and one final analysis){p_end}
{synopt :{opth info:rmation(numlist)}}sequence of information levels for analyses; default is evenly spaced{p_end}
{synopt :{opt nopval:ues}}suppress {it:p}-values{p_end}
{synopt :{opt a:lpha(#)}}overall significance level for all tests; default is {cmd:alpha(0.05)}{p_end}
{synopt :{opt p:ower(#)}}overall power for all tests; default is {cmd:power(0.8)}{p_end}
{synopt :{opt b:eta(#)}}overall probability of type II error for all tests; default is {cmd:beta(0.2)}{p_end}
{synopt :{opt upper}}upper one-sided test; default is two-sided{p_end}
{synopt :{opt lower}}lower one-sided test; default is two-sided{p_end}
{synopt :{opt onesid:ed}}synonym for {cmd:upper}{p_end}

{syntab:Graph}
{synopt :{cmdab:graphb:ounds}[{cmd:(}{help gsbounds##sntx_graphopts:{it:graphopts}}{cmd:)}]}graph boundaries{p_end}

{synopt :{cmdab:matlist:opts(}{help matlist##general_options_table:{it:general_options}}{cmd:)}}control the display of boundaries; seldom used{p_end}
{synopt :{help gsbounds##sntx_optimopts:{it:optimopts}}}optimization options for boundary calculations; seldom used{p_end}
{synoptline}
{p 4 6 2}
{cmd:collect} is allowed; {help prefix}.{p_end}
{p 4 6 2}
{cmd:matlistopts()} and {it:optimopts} do not appear in the dialog
box.{p_end}

{marker sntx_graphopts}{...}
{synoptset 35}{...}
{synopthdr:graphopts}
{synoptline}
{synopt :{opt xdiminfo:rmation}}label the {it:x} axis with the
information fraction (default); use information levels if {cmd:information()}
specified{p_end}
INCLUDE help gs_sntx_graphopt.ihlp

INCLUDE help gs_sntx_optimopt.ihlp


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Power, precision, and sample size}


{marker description}{...}
{title:Description}

{pstd}
{cmd:gsbounds} computes stopping boundaries for group sequential designs
(GSDs), a class of experimental design popular in clinical trials.  GSDs
incorporate planned interim analyses, or looks at the data, and provide
criteria for stopping the trial early based on values of a test statistic.
Stopping can be for efficacy, futility, or both.  For a software-free
introduction to GSDs, see {manlink ADAPT GSD intro}; for an introduction to
Stata's gs suite of commands, see {manlink ADAPT gs}, and for associated
sample-size calculations, see {manhelp gsdesign ADAPT}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsboundsQuickstart:Quick start}

        {mansection ADAPT gsboundsRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsboundsMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:efficacy(}{help gsbounds##opt_boundclass:{it:boundary}}{cmd:)} specifies
the boundary for efficacy stopping.  If neither {cmd:efficacy()} nor
{cmd:futility()} is specified, the default is {cmd:efficacy(obfleming)}.

{phang}
{cmd:futility(}{help gsbounds##opt_boundclass:{it:boundary}}[{cmd:,}
{cmd:binding}]{cmd:)} specifies the boundary for futility stopping.

{phang2}
{cmd:binding} specifies binding futility bounds.  With binding futility
bounds, if the result of an interim analysis crosses the futility boundary and
lies in the acceptance region, the trial must end or risk overrunning the
specified type I error.  With nonbinding futility bounds, the trial does not
need to stop if the result of an interim analysis crosses the futility
boundary; the familywise type I error rate is controlled even if the trial
continues.  By default, futility bounds are nonbinding.

{phang}
{opt nlooks(#)} specifies the total number of analyses to be performed
({cmd:nlooks()} - 1 interim analyses and one final analysis).  If neither
{cmd:nlooks()} nor {cmd:information()} is specified, the default is
{cmd:nlooks(2)}.

{phang}
{opth information(numlist)} specifies a sequence of information levels for
interim and final analyses.  This must be a sequence of increasing positive
numbers, but the scale is unimportant because the information sequence will be
automatically rescaled to ensure the 
{help adapt_glossary##def_maxinfo:maximum information} is reached at the final
look.  By default, analyses are evenly spaced.

{phang}
{cmd:nopvalues} suppresses the {it:p}-values from being reported in the table
of boundaries for each look.

{phang}
{opt alpha(#)} sets the overall significance level, which is the familywise
type I error rate for all analyses (interim and final).  The default is
{cmd:alpha(0.05)}.

{phang}
{opt power(#)} sets the overall power for all analyses.  The default is
{cmd:power(0.8)}.  If {cmd:beta()} is specified, {cmd:power()} is set to be 1
- {cmd:beta()}.  Only one of {cmd:power()} or {cmd:beta()} may be specified.

{phang}
{opt beta(#)} sets the overall probability of a type II error.  The default is
{cmd:beta(0.2)}.  If {cmd:power()} is specified, {cmd:beta()} is set to be 1 -
{cmd:power()}.  Only one of {cmd:beta()} or {cmd:power()} may be specified.

{phang}
{cmd:upper} indicates an upper one-sided test, which means that the postulated
value of the parameter is larger than the value under the null hypothesis.
The default is two-sided.

{phang}
{cmd:lower} indicates a lower one-sided test, which means that the postulated
value of the parameter is smaller than the value under the null hypothesis.
The default is two-sided.

{phang}
{cmd:onesided} is a synonym for {cmd:upper}.

{marker opt_graphopt}{...}
{dlgtab:Graph}

{marker opt_graphopt}{...}
{phang}
{cmd:graphbounds} and {opt graphbounds(graphopts)} produce graphical output
showing the stopping boundaries.

{pmore}
{it:graphopts} are the following:

{phang3}
{cmd:xdiminformation} labels the {it:x} axis with the information fraction
unless {cmd:information()} is specified, in which case information levels will
be used.  This is the default {it:x}-axis label.

INCLUDE help gs_opt_graphopt.ihlp

{pstd}
The following options are available with {cmd:gsbounds} but are not shown in
the dialog box:

{phang}
{cmd:matlistopts({help matlist##general_options_table:{it:general_options}})}
affects the display of the matrix of boundaries.   {it:general_options} are
{cmd:title()}, {cmd:tindent()}, {cmd:rowtitle()}, {cmd:showcoleq()},
{cmd:coleqonly}, {cmd:colorcoleq()}, {cmd:aligncolnames()}, and
{cmd:linesize()}; see {help matlist##general_options_table:{it:general_options}} in
{manhelp matlist P}. This option is seldom used.

INCLUDE help gs_opt_optimopt.ihlp


{it:{ul:boundary}}

INCLUDE help gs_opt_boundclass.ihlp


{marker examples}{...}
{title:Examples}

{pstd}
Calculate efficacy bounds for a two-sided O'Brien–Fleming design with two
analyses (one interim, one final); assume the significance level is 5% and
power is 80%{p_end}
{phang2}
{cmd:. gsbounds}

{pstd}
Same as above, but calculate Pocock efficacy bounds with five analyses (four
interim, one final){p_end}
{phang2}
{cmd:. gsbounds, efficacy(pocock) nlooks(5)}

{pstd}
Compute efficacy bounds when 50%, 75%, and 100% of the data have been
collected{p_end}
{phang2}
{cmd:. gsbounds, efficacy(pocock) information(0.5 0.75 1)}

{pstd}
Calculate Wang–Tsiatis efficacy bounds with power parameter delta set to 0.25
and nonbinding O'Brien–Fleming futility bounds{p_end}
{phang2}
{cmd:. gsbounds, efficacy(wtsiatis(0.25)) futility(obfleming) nlooks(5)}

{pstd}
Same as above, but calculate binding futility bounds and graph the
results{p_end}
{phang2}
{cmd:. gsbounds, efficacy(wtsiatis(0.25)) futility(obfleming, binding) nlooks(5) graphbounds}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:gsbounds} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for nonbinding{p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a fixed study design{p_end}
{synopt:{cmd:r(nlooks)}}number of analyses{p_end}
{synopt:{cmd:r(onesided)}}{cmd:1} for a one-sided test, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(power)}}overall power{p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy bounds, {cmd:2} for both{p_end}
{synopt:{cmd:r(z_fixed)}}critical value for an equivalent fixed study design{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:gsbounds}{p_end}
{synopt:{cmd:r(cmdline)}}command as typed{p_end}
{synopt:{cmd:r(direction)}}{cmd:upper}, {cmd:lower}, or {cmd:two-sided}{p_end}
{synopt:{cmd:r(effbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(futbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt:{cmd:r(aspent)}}cumulative alpha spent per look (stored with efficacy-only stopping or when futility bounds are binding){p_end}
{synopt:{cmd:r(aspent_fstop)}}cumulative alpha spent per look if futility stopping does occur (stored when futility bounds are nonbinding){p_end}
{synopt:{cmd:r(aspent_nofstop)}}cumulative alpha spent per look if futility stopping does not occur (stored when futility bounds are nonbinding){p_end}
{synopt:{cmd:r(bounds)}}stopping boundaries{p_end}
{synopt:{cmd:r(bspent)}}cumulative beta spent per look (when futility bounds are specified){p_end}
{synopt:{cmd:r(info_frac)}}information fraction{p_end}
{synopt:{cmd:r(info_level)}}specified information level{p_end}
{synopt:{cmd:r(p_crit)}}{it:p}-values corresponding to boundary critical values{p_end}
{p2colreset}{...}


{marker references}{...}
{title:References}

{marker GouldPitbladoPoi2010}{...}
{phang}
Gould, W. W., J. S. Pitblado, and B. P. Poi. 2010. 
{browse "https://www.stata.com/bookstore/maximum-likelihood-estimation-stata/":{it:Maximum Likelihood Estimation with Stata}}. 4th ed. College
Station, TX: Stata Press.

{marker LanDeMets83}{...}
{phang}
Lan, K. K. G., and D. L. DeMets. 1983. Discrete sequential boundaries for
clinical trials. {it:Biometrika} 70: 659–663.
{browse "https://doi.org/10.1093/biomet/70.3.659"}.{p_end}
