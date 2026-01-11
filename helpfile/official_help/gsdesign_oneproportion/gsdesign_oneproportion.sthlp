{smcl}
{* *! version 1.0.0  17apr2023}{...}
{viewerdialog "gsdesign oneproportion" "dialog gsdesign_oneproportion"}{...}
{vieweralsosee "[ADAPT] gsdesign oneproportion" "mansection ADAPT gsdesign oneproportion"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...}
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...}
{vieweralsosee "[ADAPT] gsdesign twoproportions" "help gsdesign_twoproportions"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power oneproportion" "help power oneproportion"}{...}
{vieweralsosee "[R] bitest" "help bitest"}{...}
{vieweralsosee "[R] prtest" "help prtest"}{...}
{viewerjumpto "Syntax" "gsdesign_oneproportion##syntax"}{...}
{viewerjumpto "Menu" "gsdesign_oneproportion##menu"}{...}
{viewerjumpto "Description" "gsdesign_oneproportion##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign_oneproportion##linkspdf"}{...}
{viewerjumpto "Options" "gsdesign_oneproportion##options"}{...}
{viewerjumpto "Examples" "gsdesign_oneproportion##examples"}{...}
{viewerjumpto "Stored results" "gsdesign_oneproportion##stored_results"}{...}
{viewerjumpto "Reference" "gsdesign_oneproportion##reference"}{...}
{p2colset 1 35 37 2}{...}
{p2col:{bf:[ADAPT] gsdesign oneproportion} {hline 2}}Group sequential design for a one-sample proportion test{p_end}
{p2col:}({mansection ADAPT gsdesignoneproportion:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 28 2}
{cmd:gsdesign} {cmdab:oneprop:ortion} {it:p_0} {it:p_a}
[{cmd:,} {help gsdesign_oneproportion##sntx_onepropopts:{it:onepropopts}}
{help gsdesign_oneproportion##sntx_boundopts:{it:boundopts}}]

{phang}
where {it:p_0} is the null (hypothesized) proportion or the value of the
proportion under the null hypothesis, and {it:p_a} is the alternative
(target) proportion or the value of the proportion under the alternative
hypothesis.

{marker sntx_onepropopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:onepropopts}
{synoptline}
{syntab:Main}
INCLUDE help gsd_sntx_designopt.ihlp
{synopt :{opt diff(#)}}difference between the alternative proportion and the
null proportion, {it:p_a} - {it:p_0}; specify instead of the alternative proportion
{it:p_a}{p_end}
{synopt :{cmd:test(}{help gsdesign_oneproportion##opt_test:{it:test}}{cmd:)}}specify the type of test; options are {cmd:score} (the default) and {cmd:wald}{p_end}
{synopt :{opt contin:uity}}apply continuity correction to the normal
approximation of the discrete distribution{p_end}

{synopt :{cmd:force}}allow calculation with unsupported {helpb power oneproportion} options{p_end}
{synopt :{cmdab:powerit:eration(}{help gsdesign_oneproportion##sntx_powiteropts:{it:powiteropts}}{cmd:)}}iteration options for
the calculation of fixed-study sample size; seldom used{p_end}
{synoptline}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}
{cmd:force} and {cmd:poweriteration()} do not appear in the dialog box.

INCLUDE help gsd_sntx_powiteropt.ihlp

INCLUDE help gsd_sntx_boundopt.ihlp

INCLUDE help gs_sntx_boundclass.ihlp

{marker sntx_graphopts}{...}
{synoptset 35}{...}
{synopthdr:graphopts}
{synoptline}
{synopt :{opt xdimsamp:size}}label the {it:x} axis with the sample size collected (default){p_end}
{synopt :{opt xdiminfo:rmation}}label the {it:x} axis with the information fraction; use information levels if {cmd:information()} specified{p_end}
INCLUDE help gs_sntx_graphopt.ihlp

INCLUDE help gs_sntx_optimopt.ihlp


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Power, precision, and sample size}


{marker description}{...}
{title:Description}

{pstd}
{cmd:gsdesign oneproportion} computes stopping boundaries and sample sizes for
interim analyses of clinical trials using a one-sample proportion test with a
group sequential design.  Stopping can be for efficacy, futility, or both.
For stopping boundary calculations without sample sizes, see
{manhelp gsbounds ADAPT}.  For sample-size calculations for a fixed-sample
test of one proportion, see
{manhelp power_oneproportion PSS-2:power oneproportion}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesignoneproportionQuickstart:Quick start}

        {mansection ADAPT gsdesignoneproportionRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsdesignoneproportionMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{marker opt_test}{...}
{dlgtab:Main}

INCLUDE help gsd_opt_designopt.ihlp

{phang}
{opt diff(#)} specifies the difference between the alternative proportion and
the null proportion, {it:p_a} - {it:p_0}.  You can either specify the
alternative proportion {it:p_a} as a command argument or specify the
difference between the two proportions in {cmd:diff()}.  If you specify
{opt diff(#)}, the alternative proportion is computed as {it:p_a} = {it:p_0} +
{it:#}.

{phang}
{opt test(test)} specifies the type of test that will be used for data
analysis.  Sample-size calculations depend on the test that will be conducted.
{it:test} is either {cmd:score} or {cmd:wald}.

{phang2}
{cmd:score} requests computations for the score test, which uses the value of
the null proportion in the formula for the standard error of the estimator of
the proportion.  This is the default test, and this test can be performed with
command {cmd:prtest}; see {manhelp prtest R}.

{phang2}
{cmd:wald} requests computations for the Wald test, which uses the value of
the alternative proportion in the formula for the standard error of the
estimator of the proportion.

{pmore}
Note that {cmd:power oneproportion} option {cmd:test(binomial)} cannot be used
for sample-size calculations and is not compatible with {cmd:gsdesign}
{cmd:oneproportion}.  However, option {cmd:continuity} implements a continuity
correction that yields an estimate of the sample size that would be required
by the exact binomial test at the specified significance level and power.  The
exact binomial test can be performed with command {cmd:bitest}; see
{manhelp bitest R}. When the exact binomial test is performed, you can use the
{help adapt_glossary##def_siglevapproach:significance level approach} and
compare the {it:p}-value from the exact test to the {it:p}-value boundaries
reported by {cmd:gsdesign oneproportion}.

{phang}
{cmd:continuity} requests that the continuity correction of
{help gsdesign_oneproportion##levinchen1999:Levin and Chen (1999)} be applied
to the normal approximation of the discrete distribution.  This yields an
estimate of the sample size that would be required by the exact binomial test
at the specified significance level and power.

{dlgtab:Bounds}

INCLUDE help gsd_opt_boundopt.ihlp

{marker opt_graphopt}{...}
{dlgtab:Graph}

{phang}
{cmd:graphbounds} and {opt graphbounds(graphopts)} produce graphical output
showing the stopping boundaries.

{pmore}
{it:graphopts} are the following:

{phang3}
{cmd:xdimsampsize} labels the {it:x} axis with the sample size collected (the
default).

{phang3}
{cmd:xdiminformation} labels the {it:x} axis with the information fraction
unless {cmd:information()} is specified, in which case information levels will
be used.

INCLUDE help gs_opt_graphopt.ihlp

{pstd}
The following options are available with {cmd:gsdesign oneproportion} but are
not shown in the dialog box:

{phang}
{cmd:force} indicates that {cmd:gsdesign oneproportion} should allow
unsupported {helpb power oneproportion} options, such as options specifying a
cluster randomized design.  Even with option {cmd:force}, the
{cmd:power oneproportion} options specified must be compatible with
sample-size determination, not effect size or power calculation.  In addition,
{it:numlist}s are not supported in options or in arguments as they are with
{cmd:power}, even when {cmd:force} is specified.

INCLUDE help gsd_opt_powiteropt.ihlp

INCLUDE help gs_opt_matlistopt.ihlp

INCLUDE help gs_opt_optimopt.ihlp


{it:{ul:boundary}}

INCLUDE help gs_opt_boundclass.ihlp


{marker examples}{...}
{title:Examples}

{pstd}
Compute sample size and efficacy boundaries for a one-sided test, with 80%
power to detect a proportion of 0.20 given a proportion of 0.05 under the null
hypothesis; use the default group sequential specifications of O'Brien–Fleming
efficacy boundaries with two analyses (one interim, one final){p_end}
{phang2}
{cmd:. gsdesign oneproportion 0.05 0.20, onesided}

{pstd}
Compute sample size and stopping boundaries, using an error-spending
O'Brien–Fleming-style efficacy bound and a nonbinding error-spending
Hwang-Shih–de Cani futility bound with power parameter gamma set to -3{p_end}
{phang2}
{cmd:. gsdesign oneproportion 0.05 0.20, onesided efficacy(errobfleming) futility(hsdecani(-3))}

{pstd}
Same as above, but perform four analyses, timing the looks to occur with 50%,
75%, 90%, and 100% of the data{p_end}
{phang2}
{cmd:. gsdesign oneproportion 0.05 0.20, onesided efficacy(errobfleming) futility(hsdecani(-3)) information(50 75 90 100)}

{pstd}
Graph the boundaries, placing the information levels on the {it:x} axis{p_end}
{phang2}
{cmd:. gsdesign oneproportion 0.05 0.20, onesided efficacy(errobfleming) futility(hsdecani(-3)) information(50 75 90 100) graphbounds(xdiminformation)}


{marker stored_results}{...}
{title:Stored results}

{pstd}
{cmd:gsdesign oneproportion} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I
error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for
nonbinding{p_end}
{synopt:{cmd:r(continuity)}}{cmd:1} if continuity correction is used, {cmd:0}
otherwise {p_end}
{synopt:{cmd:r(delta)}}effect size{p_end}
{synopt:{cmd:r(diff)}}difference between the alternative and null
proportions{p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()},
{cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(ESS0)}}expected sample size under null hypothesis{p_end}
{synopt:{cmd:r(ESS1)}}expected sample size under alternative hypothesis{p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()},
{cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a
fixed study design{p_end}
{synopt:{cmd:r(N_fixed)}}sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_fixedfrac)}}fractional sample size of a fixed study
design{p_end}
{synopt:{cmd:r(N_max)}}maximum sample size if the study continues to
completion{p_end}
{synopt:{cmd:r(nfractional)}}{cmd:1} if {cmd:nfractional} is specified, {cmd:0}
otherwise{p_end}
{synopt:{cmd:r(nlooks)}}number of analyses{p_end}
{synopt:{cmd:r(onesided)}}{cmd:1} for a one-sided test, {cmd:0}
otherwise{p_end}
{synopt:{cmd:r(p0)}}proportion under the null hypothesis{p_end}
{synopt:{cmd:r(pa)}}proportion under the alternative hypothesis{p_end}
{synopt:{cmd:r(pow_converged)}}{cmd:1} if power calculation iteration
algorithm converged, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(pow_deltax)}}final parameter tolerance achieved for power
calculation{p_end}
{synopt:{cmd:r(pow_ftolerance)}}requested distance of power calculation
objective function from 0{p_end}
{synopt:{cmd:r(pow_function)}}final distance of power calculation objective
function from 0{p_end}
{synopt:{cmd:r(pow_init)}}initial value for power calculation sample
size{p_end}
{synopt:{cmd:r(pow_iter)}}number of iterations performed for power
calculation{p_end}
{synopt:{cmd:r(pow_maxiter)}}maximum number of iterations for power
calculation{p_end}
{synopt:{cmd:r(pow_tolerance)}}requested parameter tolerance for power
calculation{p_end}
{synopt:{cmd:r(power)}}specified overall power{p_end}
{synopt:{cmd:r(power_a)}}attained overall power{p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy bounds,
{cmd:2} for both{p_end}
{synopt:{cmd:r(z_fixed)}}critical value for an equivalent fixed study
design{p_end}

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:gsdesign}{p_end}
{synopt:{cmd:r(cmdline)}}command as typed{p_end}
{synopt:{cmd:r(direction)}}{cmd:upper}, {cmd:lower}, or {cmd:two-sided}{p_end}
{synopt:{cmd:r(effbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis},
{cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(futbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis},
{cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(method)}}{cmd:oneproportion}{p_end}
{synopt:{cmd:r(test)}}{cmd:score} or {cmd:wald}{p_end}

{synoptset 20 tabbed}{...}
{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(aspent)}}cumulative alpha spent per look (stored with
efficacy-only stopping or when futility bounds are binding){p_end}
{synopt:{cmd:r(aspent_fstop)}}cumulative alpha spent per look if futility
stopping does occur (stored when futility bounds are nonbinding){p_end}
{synopt:{cmd:r(aspent_nofstop)}}cumulative alpha spent per look if futility
stopping does not occur (stored when futility bounds are nonbinding){p_end}
{synopt:{cmd:r(bounds)}}stopping boundaries{p_end}
{synopt:{cmd:r(bspent)}}cumulative beta spent per look (when futility bounds
are specified){p_end}
{synopt:{cmd:r(bspent_a)}}attained cumulative beta spent per look (when
futility bounds are specified){p_end}
{synopt:{cmd:r(design)}}sample size and stopping boundaries at interim
looks{p_end}
{synopt:{cmd:r(info_frac)}}specified information fraction{p_end}
{synopt:{cmd:r(info_frac_a)}}fraction of attained information{p_end}
{synopt:{cmd:r(info_level)}}specified information level{p_end}
{synopt:{cmd:r(p_crit)}}{it:p}-values corresponding to boundary
critical values{p_end}
{synopt:{cmd:r(sampsize)}}sample size at interim looks{p_end}


{marker reference}{...}
{title:Reference}

{marker levinchen1999}{...}
{phang}
Levin, B., and X. Chen. 1999. Is the one-half continuity correction used once
or twice to derive a well-known
approximate sample size formula to compare two independent binomial
distributions? {it:American Statistician} 53:
62–66. {browse "https://doi.org/10.1080/00031305.1999.10474431"}.
