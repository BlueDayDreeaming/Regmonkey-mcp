{smcl}
{* *! version 1.0.0  17apr2023}{...}
{viewerdialog "gsdesign twoproportions" "dialog gsdesign_twoproportions"}{...}
{vieweralsosee "[ADAPT] gsdesign twoproportions" "mansection ADAPT gsdesign twoproportions"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...}
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...}
{vieweralsosee "[ADAPT] gsdesign oneproportion" "help gsdesign_oneproportion"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power twoproportions" "help power twoproportions"}{...}
{vieweralsosee "[R] prtest" "help prtest"}{...}
{vieweralsosee "[R] tabulate twoway" "help tabulate_twoway"}{...}
{viewerjumpto "Syntax" "gsdesign_twoproportions##syntax"}{...}
{viewerjumpto "Menu" "gsdesign_twoproportions##menu"}{...}
{viewerjumpto "Description" "gsdesign_twoproportions##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign_twoproportions##linkspdf"}{...}
{viewerjumpto "Options" "gsdesign_twoproportions##options"}{...}
{viewerjumpto "Examples" "gsdesign_twoproportions##examples"}{...}
{viewerjumpto "Stored results" "gsdesign_twoproportions##stored_results"}{...}
{viewerjumpto "Reference" "gsdesign_twoproportions##reference"}{...}
{p2colset 1 36 38 2}{...}
{p2col:{bf:[ADAPT] gsdesign twoproportions} {hline 2}}Group sequential design for a two-sample proportions test{p_end}
{p2col:}({mansection ADAPT gsdesigntwoproportions:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 29 2}
{cmd:gsdesign} {opt twoprop:ortions} {it:p_1} {it:p_2}
[{cmd:,} {help gsdesign_twoproportions##sntx_twopropopts:{it:twopropopts}}
{help gsdesign_twoproportions##sntx_boundopts:{it:boundopts}}]

{phang}
where {it:p_1} is the proportion in the control (reference) group, and 
{it:p_2} is the proportion in the experimental (treatment) group.

{marker sntx_twopropopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:twopropopts}
{synoptline}
{syntab:Main}
INCLUDE help gsd_sntx_designopt.ihlp
{synopt :{opt nrat:io(#)}}ratio of sample sizes of experimental to control groups; default is {cmd:nratio(1)}, meaning equal group sizes{p_end}
{synopt :{opt diff(#)}}difference between the experimental-group and the control-group proportions, {it:p_2} - {it:p_1}; specify instead of the experimental-group proportion {it:p_2}{p_end}
{synopt :{opt rd:iff(#)}}risk difference, {it:p_2} - {it:p_1}; synonym for {cmd:diff()} {p_end}
{synopt :{opt ratio(#)}}ratio of the experimental-group proportion to the control-group proportion, {it:p_2}/{it:p_1}; specify instead of the experimental-group proportion {it:p_2}{p_end}
{synopt :{opt rr:isk(#)}}relative risk, {it:p_2}/{it:p_1}; synonym for {cmd:ratio()}{p_end}
{synopt :{opt or:atio(#)}}odds ratio, {{it:p_2}/(1 - {it:p_2})}/{{it:p_1}/(1 - {it:p_1})}; specify instead of the experimental-group proportion {it:p_2}{p_end}
{synopt :{cmd:effect(}{help gsdesign_twoproportions##sntx_effectspec:{it:effect}}{cmd:)}}specify the type of effect to display; default is {cmd:effect(diff)}{p_end}
{synopt :{cmd:test(}{help gsdesign_twoproportions##opt_test:{it:test}}{cmd:)}}specify the type of test; options are {cmd:chi2} (the default) and {cmd:lrchi2}{p_end}
{synopt :{opt contin:uity}}apply continuity correction to the normal approximation of the discrete distribution{p_end}

{synopt :{opt force}}allow calculation with unsupported {helpb power twoproportions} options{p_end}
{synopt :{cmdab:powerit:eration(}{help gsdesign_twoproportions##sntx_powiteropts:{it:powiteropts}}{cmd:)}}iteration options for the calculation of fixed-study sample size; seldom used{p_end}
{synoptline}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}
{cmd:force} and {cmd:poweriteration()} do not appear in the dialog box.

{marker sntx_effectspec}{...}
{synoptset 30}{...}
{synopthdr:effect}
{synoptline}
{synopt :{cmd:diff}}difference between proportions, {it:p_2} - {it:p_1}; the default{p_end}
{synopt :{opt rd:iff}}risk difference, {it:p_2} - {it:p_1}; synonym for {cmd:diff}{p_end}
{synopt :{cmd:ratio}}ratio of proportions, {it:p_2}/{it:p_1}{p_end}
{synopt :{opt rr:isk}}relative risk, {it:p_2}/{it:p_1}; synonym for {cmd:ratio}{p_end}
{synopt :{opt or:atio}}odds ratio, {{it:p_2}/(1 - {it:p_2})}/{{it:p_1}/(1 - {it:p_1})}{p_end}
{synoptline}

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
{cmd:gsdesign twoproportions} computes stopping boundaries and sample sizes for
interim analyses of clinical trials using a two-sample proportions test with a
group sequential design. Stopping can be for efficacy, futility, or both.  For
stopping boundary calculations without sample sizes, see
{manhelp gsbounds ADAPT}.  For sample-size calculations for a fixed-sample
test of two proportions, see
{manhelp power_twoproportions PSS-2:power twoproportions}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesigntwoproportionsQuickstart:Quick start}

        {mansection ADAPT gsdesigntwoproportionsRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsdesigntwoproportionsMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

INCLUDE help gsd_opt_designopt.ihlp

{phang}
{opt nratio(#)} specifies the sample-size ratio of the experimental group
relative to the control group, N2/N1.  The default is {cmd:nratio(1)}, meaning
equal allocation between the two groups.

{phang}
{opt diff(#)} specifies the difference between the experimental-group
proportion and the control-group proportion, {it:p_2} - {it:p_1}.  You can
either specify the experimental-group proportion {it:p_2} as a command
argument or specify the difference between the two proportions in
{cmd:diff()}.  If you specify {opt diff(#)}, the experimental-group proportion
is computed as {it:p_2} = {it:p_1} + {it:#}.  This option may not be combined
with {cmd:rdiff()}, {cmd:ratio()}, {cmd:rrisk()}, or {cmd:oratio()}.

{phang}
{opt rdiff(#)} specifies the risk difference {it:p_2} - {it:p_1}.  This is a
synonym for option {cmd:diff()}.  {cmd:rdiff()} may not be combined with
{cmd:diff()}, {cmd:ratio()}, {cmd:rrisk()}, or {cmd:oratio()}.

{phang}
{opt ratio(#)} specifies the ratio of the experimental-group proportion to the
control-group proportion, {it:p_2}/{it:p_1}.  You can either specify the
experimental-group proportion {it:p_2} as a command argument or specify the
ratio of the two proportions in {cmd:ratio()}.  If you specify {opt ratio(#)},
the experimental-group proportion is computed as {it:p_2} = {it:p_1} x {it:#}.
This option may not be combined with {cmd:diff()}, {cmd:rdiff()},
{cmd:rrisk()}, or {cmd:orisk()}.

{phang}
{opt rrisk(#)} specifies the relative risk or risk ratio {it:p_2}/{it:p_1}.
This is a synonym for option {cmd:ratio()}.  {cmd:rrisk()} may not be combined
with {cmd:diff()}, {cmd:rdiff()}, {cmd:ratio()}, or {cmd:oratio()}.

{phang}
{opt oratio(#)} specifies the odds ratio {{it:p_2}/(1 -
{it:p_2})}/{{it:p_1}/(1
- {it:p_1})}.  You can either specify the experimental-group proportion
{it:p_2} as a command argument or specify the odds ratio in {cmd:oratio()}.
If you specify {opt oratio(#)}, the experimental-group proportion is computed
as {it:p_2} = 1/{1 + (1 - {it:p_1})/({it:p_1} x {it:#})}.  This option may not
be combined with {cmd:diff()}, {cmd:rdiff()}, {cmd:ratio()}, or {cmd:rrisk()}.

{phang}
{opt effect(effect)} specifies the parameterization of the effect size to be
reported in the output as {cmd:delta}.  {it:effect} is one of {cmd:diff},
{cmd:rdiff}, {cmd:ratio}, {cmd:rrisk}, or {cmd:orisk}.  If the effect size is
specified with option {cmd:diff()} or as {it:p_1} and {it:p_2}, the default is
to parameterize {cmd:delta} as the difference between proportions, equivalent
to specifying {cmd:effect(diff)}.  If the effect size is specified using
option {cmd:rdiff()}, {cmd:ratio()}, {cmd:rrisk()}, or {cmd:orisk()}, then
{cmd:delta} defaults to using the corresponding parameterization.
{opt effect(effect)}, however, requests an alternative parameterization of
effect size {cmd:delta} -- one that corresponds to {it:effect}.

{marker opt_test}{...}
{phang}
{opt test(test)} specifies the type of test that will be used for data
analysis.  Sample-size calculations depend on the test that will be conducted.
{it:test} is either {cmd:chi2} or {cmd:lrchi2}.

{phang2}
{cmd:chi2} requests computations for Pearson's chi-squared test.  This is the
default test, and this test can be performed with command {cmd:prtest} or
command {cmd:tabulate twoway}; see {manhelp prtest R} and
{manhelp tabulate_twoway R:tabulate twoway}, respectively.

{phang2}
{cmd:lrchi2} requests computations for the likelihood-ratio test.  This test
can be performed with command {cmd:tabulate twoway}; see
{manhelp tabulate_twoway R:tabulate twoway}

{pmore}
Note that {cmd:power twoproportions} option {cmd:test(fisher)} cannot be used
to calculate sample size and is therefore not compatible with {cmd:gsdesign}
{cmd:twoproportions}.  However, option {cmd:continuity} implements a
continuity correction that yields an estimate of the sample size that would be
required by Fisher's exact test at the specified significance level and power.
Fisher's exact test can be performed with command {cmd:tabulate twoway}; see
{manhelp tabulate_twoway R:tabulate twoway}.  When Fisher's exact test is
performed, you can use the
{help adapt_glossary##def_siglevapproach:significance level approach} and
compare the {it:p}-value from the {it:t} test to the {it:p}-value boundaries
reported by {cmd:gsdesign twoproportions}, as demonstrated in
{mansection ADAPT gsdesigntwoproportionsRemarksandexamplesex2:example 2}.

{phang}
{cmd:continuity} requests that the continuity correction of
{help gsdesign_twoproportions##CPS1978:Casagrande, Pike, and Smith (1978)} be
applied to the normal approximation of the discrete distribution.  This yields
an estimate of the sample size that would be required by Fisher's exact test
at the specified significance level and power.  {cmd:continuity} cannot be
specified with {cmd:test(lrchi2)}.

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
The following options are available with {cmd:gsdesign twoproportions} but are
not shown in the dialog box:

{phang}
{cmd:force} indicates that {cmd:gsdesign twoproportions} should allow
unsupported {helpb power twoproportions} options, such as options specifying a
cluster randomized design.  Even with option {cmd:force}, the
{cmd:power twoproportions} options specified must be compatible with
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
Compute sample size and stopping boundaries for a two-sided test, with 80%
power to detect the difference between a control-group proportion of 0.3 and an
experimental-group proportion of 0.15, using default group sequential
specifications of O'Brien–Fleming efficacy boundaries with two analyses (one
interim, one final){p_end}
{phang2}
{cmd:. gsdesign twoproportions 0.3 0.15}

{pstd}
Same as above, but specified as the ratio of the experimental-group to the
control-group proportions{p_end}
{phang2}
{cmd:. gsdesign twoproportions 0.3, ratio(0.5)}

{pstd}
Same as above, but specified as the difference between the experimental-group
and control-group proportions{p_end}
{phang2}
{cmd:. gsdesign twoproportions 0.3, diff(-0.15)}

{pstd}
Compute sample size and binding O'Brien–Fleming futility bounds, and report the
odds ratio{p_end}
{phang2}
{cmd:. gsdesign twoproportions 0.3 0.15, futility(obfleming, binding) effect(oratio)}

{pstd}
Perform four analyses and compute the likelihood-ratio test, rather than the
default Pearson's chi-squared test; graph the boundaries{p_end}
{phang2}
{cmd:. gsdesign twoproportions 0.3 0.15, test(lrchi2) nlooks(4) graphbounds}


{marker stored_results}{...}
{title:Stored results}

{pstd}
{cmd:gsdesign twoproportions} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for nonbinding{p_end}
{synopt:{cmd:r(continuity)}}{cmd:1} if continuity correction is used, {cmd:0} otherwise {p_end}
{synopt:{cmd:r(delta)}}effect size{p_end}
{synopt:{cmd:r(diff)}}difference between the experimental- and control-group proportions (if {cmd:diff()} specified){p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(ESS0)}}expected sample size under null hypothesis{p_end}
{synopt:{cmd:r(ESS1)}}expected sample size under alternative hypothesis{p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a fixed study design{p_end}
{synopt:{cmd:r(N_fixed)}}sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_fixedfrac)}}fractional sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_max)}}maximum sample size if the study continues to completion{p_end}
{synopt:{cmd:r(N1_fixed)}}sample size of the control group in a fixed study design{p_end}
{synopt:{cmd:r(N1_fixedfrac)}}fractional sample size of the control group in a fixed study design{p_end}
{synopt:{cmd:r(N1_max)}}maximum sample size of the control group if the study continues to completion{p_end}
{synopt:{cmd:r(N2_fixed)}}sample size of the experimental group in a fixed study design{p_end}
{synopt:{cmd:r(N2_fixedfrac)}}fractional sample size of the experimental group in a fixed study design{p_end}
{synopt:{cmd:r(N2_max)}}maximum sample size of the experimental group if the study continues to completion{p_end}
{synopt:{cmd:r(nfractional)}}{cmd:1} if {cmd:nfractional} is specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(nlooks)}}number of analyses{p_end}
{synopt:{cmd:r(nratio)}}specified ratio of sample sizes, N2/N1{p_end}
{synopt:{cmd:r(nratio_a)}}attained ratio of sample sizes{p_end}
{synopt:{cmd:r(onesided)}}{cmd:1} for a one-sided test, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(oratio)}}odds ratio (if {cmd:oratio()} specified){p_end}
{synopt:{cmd:r(p1)}}control-group proportion{p_end}
{synopt:{cmd:r(p2)}}experimental-group proportion{p_end}
{synopt:{cmd:r(pow_converged)}}{cmd:1} if power calculation iteration algorithm converged, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(pow_deltax)}}final parameter tolerance achieved for power calculation{p_end}
{synopt:{cmd:r(pow_ftolerance)}}requested distance of power calculation objective function from 0{p_end}
{synopt:{cmd:r(pow_function)}}final distance of power calculation objective function from 0{p_end}
{synopt:{cmd:r(pow_init)}}initial value for power calculation sample size{p_end}
{synopt:{cmd:r(pow_iter)}}number of iterations performed for power calculation{p_end}
{synopt:{cmd:r(pow_maxiter)}}maximum number of iterations for power calculation{p_end}
{synopt:{cmd:r(pow_tolerance)}}requested parameter tolerance for power calculation{p_end}
{synopt:{cmd:r(power)}}specified overall power{p_end}
{synopt:{cmd:r(power_a)}}attained overall power{p_end}
{synopt:{cmd:r(ratio)}}ratio of the experimental-group proportion to the control-group proportion (if {cmd:ratio()} specified){p_end}
{synopt:{cmd:r(rdiff)}}risk difference (if {cmd:rdiff()} specified){p_end}
{synopt:{cmd:r(rrisk)}}relative risk (if {cmd:rrisk()} specified){p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy bounds, {cmd:2} for both{p_end}
{synopt:{cmd:r(z_fixed)}}critical value for an equivalent fixed study design{p_end}

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:gsdesign}{p_end}
{synopt:{cmd:r(cmdline)}}command as typed{p_end}
{synopt:{cmd:r(direction)}}{cmd:upper}, {cmd:lower}, or {cmd:two-sided}{p_end}
{synopt:{cmd:r(effbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(effect)}}specified effect: {cmd:diff}, {cmd:ratio}, etc.{p_end}
{synopt:{cmd:r(futbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(method)}}{cmd:twoproportions}{p_end}
{synopt:{cmd:r(test)}}{cmd:chi2} or {cmd:lrchi2}{p_end}

{synoptset 20 tabbed}{...}
{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(aspent)}}cumulative alpha spent per look (stored with efficacy-only stopping or when futility bounds are binding){p_end}
{synopt:{cmd:r(aspent_fstop)}}cumulative alpha spent per look if futility stopping does occur (stored when futility bounds are nonbinding){p_end}
{synopt:{cmd:r(aspent_nofstop)}}cumulative alpha spent per look if futility stopping does not occur (stored when futility bounds are nonbinding){p_end}
{synopt:{cmd:r(bounds)}}stopping boundaries{p_end}
{synopt:{cmd:r(bspent)}}cumulative beta spent per look (when futility bounds are specified){p_end}
{synopt:{cmd:r(bspent_a)}}attained cumulative beta spent per look (when futility bounds are specified){p_end}
{synopt:{cmd:r(design)}}sample size and stopping boundaries at interim looks{p_end}
{synopt:{cmd:r(info_frac)}}specified information fraction{p_end}
{synopt:{cmd:r(info_frac_a)}}fraction of attained information{p_end}
{synopt:{cmd:r(info_level)}}specified information level{p_end}
{synopt:{cmd:r(p_crit)}}{it:p}-values corresponding to boundary critical values{p_end}
{synopt:{cmd:r(sampsize)}}sample size at interim looks{p_end}


{marker reference}{...}
{title:Reference}

{marker CPS1978}{...}
{phang}
Casagrande, J. T., M. C. Pike, and P. G. Smith. 1978. An improved approximate
formula for calculating sample sizes for comparing two binomial distributions.
{it:Biometrics} 34: 483–486.  {browse "https://doi.org/10.2307/2530613"}.{p_end}
