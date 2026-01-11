{smcl}
{* *! version 1.0.0  17apr2023}{...}
{viewerdialog "gsdesign onemean" "dialog gsdesign_onemean"}{...} 
{vieweralsosee "[ADAPT] gsdesign onemean" "mansection ADAPT gsdesign onemean"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...} 
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...} 
{vieweralsosee "[ADAPT] gsdesign twomeans" "help gsdesign twomeans"}{...} 
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power onemean" "help power onemean"}{...}
{vieweralsosee "[R] ttest" "help ttest"}{...}
{vieweralsosee "[R] ztest" "help ztest"}{...}
{viewerjumpto "Syntax" "gsdesign_onemean##syntax"}{...}
{viewerjumpto "Menu" "gsdesign_onemean##menu"}{...}
{viewerjumpto "Description" "gsdesign_onemean##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign_onemean##linkspdf"}{...} 
{viewerjumpto "Options" "gsdesign_onemean##options"}{...}
{viewerjumpto "Examples" "gsdesign_onemean##examples"}{...}
{viewerjumpto "Stored results" "gsdesign_onemean##stored_results"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[ADAPT] gsdesign onemean} {hline 2}}Group sequential design for a
one-sample mean test{p_end}
{p2col:}({mansection ADAPT gsdesignonemean:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 24 2}
{cmd:gsdesign onemean} {it:m_0} {it:m_a}
[{cmd:,} {help gsdesign_onemean##sntx_onemeanopts:{it:onemeanopts}}
{help gsdesign_onemean##sntx_boundopts:{it:boundopts}}]

{phang}
where {it:m_0} is the value of the mean under the null hypothesis and {it:m_a}
is the value of the mean under the alternative hypothesis.

{marker sntx_onemeanopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:onemeanopts}
{synoptline}
{syntab:Main}
INCLUDE help gsd_sntx_designopt.ihlp
{synopt :{opt diff(#)}}difference between the alternative mean and the null mean, {it:m_a} - {it:m_0}; specify instead of the alternative mean {it:m_a}{p_end}
{synopt :{opt sd(#)}}standard deviation; default is {cmd:sd(1)}{p_end}
{synopt :{cmd:knownsd}}request computation assuming known standard deviation; default is to assume an unknown standard deviation{p_end}

{synopt :{cmd:force}}allow calculation with unsupported {helpb power onemean} options{p_end}
{synopt :{cmdab:powerit:eration(}{help gsdesign##sntx_powiteropts:{it:powiteropts}}{cmd:)}}iteration options for the calculation of fixed-study sample size; seldom used{p_end}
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
{cmd:gsdesign onemean} computes stopping boundaries and sample sizes for
interim analyses of clinical trials using a one-sample mean test with a group
sequential design.  Stopping can be for efficacy, futility, or both.  For
stopping boundary calculations without sample sizes, see
{manhelp gsbounds ADAPT}.  For sample-size calculations for a fixed-sample
test of one mean, see {manhelp power_onemean PSS-2:power onemean}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesignonemeanQuickstart:Quick start}

        {mansection ADAPT gsdesignonemeanRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsdesignonemeanMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

INCLUDE help gsd_opt_designopt.ihlp

{phang}
{opt diff(#)} specifies the difference between the alternative mean and the
null mean, {it:m_a} - {it:m_0}.  You can either specify the alternative mean
{it:m_a} as a command argument or specify the difference between the two means
in {cmd:diff()}.  If you specify {opt diff(#)}, the alternative mean is
computed as {it:m_a} = {it:m_0} + {it:#}.

{phang}
{opt sd(#)} specifies the sample standard deviation or the population standard
deviation.  The default is {cmd:sd(1)}.  By default, {cmd:sd()} specifies the
sample standard deviation.  If {cmd:knownsd} is specified, {cmd:sd()}
specifies the population standard deviation.

{phang}
{cmd:knownsd} requests that the standard deviation be treated as known in the
computation.  By default, the standard deviation is treated as unknown and the
computation is based on a {it:t} test, which uses a Student's {it:t}
distribution as a sampling distribution of the test statistic.  If
{cmd:knownsd} is specified, the computation is based on a {it:z} test, which
uses a normal distribution as the sampling distribution of the test statistic.
In either case, critical values for efficacy and futility boundaries
calculated by {cmd:gsdesign onemean} are reported on the standardized {it:z}
scale.  When a {it:t} test is performed, you can use the
{help adapt_glossary##def_siglevapproach:significance level approach} and
compare the {it:p}-value from the {it:t} test to the {it:p}-value boundaries
reported by {cmd:gsdesign onemean}, as demonstrated in
{mansection ADAPT gsdesignonemeanRemarksandexamplesex2:example 2}.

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
The following options are available with {cmd:gsdesign onemean} but are not
shown in the dialog box:

{phang}
{cmd:force} indicates that {cmd:gsdesign onemean} should allow unsupported
{helpb power onemean} options, such as options specifying a finite population
correction or a cluster randomized design.  Even with option {cmd:force}, the
{cmd:power onemean} options specified must be compatible with sample-size
determination, not effect size or power calculation.  In addition,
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
Compute sample size and efficacy boundaries for a two-sided test, with 80%
power to detect a mean of 15 given a mean of 10 under the null hypothesis; use
the default O'Brien–Fleming design with two analyses; assume that the standard
deviation is 12{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12)}

{pstd}
Same as above, but for a one-sided test with 90% power{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) onesided power(0.9)}

{pstd}
Compute sample size and stopping boundaries for a two-sided test,
with 80% power to detect a mean of 15 given a mean of 10 under the
null hypothesis; use an error-spending O'Brien–Fleming-style efficacy
bound and a nonbinding error-spending Pocock-style futility bound; perform
four analyses (three interim, one final){p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) efficacy(errobfleming) futility(errpocock) nlooks(4)}

{pstd}
Same as above, and graph the boundaries{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) efficacy(errobfleming) futility(errpocock) nlooks(4) graphbounds}

{pstd}
Perform three analyses, timing the looks to occur with 50%, 75%, and 100% of
the data{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) efficacy(errobfleming) futility(errpocock) information(0.5 0.75 1)}


{marker stored_results}{...}
{title:Stored results}

{pstd}
{cmd:gsdesign onemean} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for nonbinding{p_end}
{synopt:{cmd:r(delta)}}effect size{p_end}
{synopt:{cmd:r(diff)}}difference between the alternative and null means{p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(ESS0)}}expected sample size under null hypothesis{p_end}
{synopt:{cmd:r(ESS1)}}expected sample size under alternative hypothesis{p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a fixed study design{p_end}
{synopt:{cmd:r(knownsd)}}{cmd:1} if option {cmd:knownsd} is specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(m0)}}mean under the null hypothesis{p_end}
{synopt:{cmd:r(ma)}}mean under the alternative hypothesis{p_end}
{synopt:{cmd:r(N_fixed)}}sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_fixedfrac)}}fractional sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_max)}}maximum sample size if the study continues to completion{p_end}
{synopt:{cmd:r(nfractional)}}{cmd:1} if {cmd:nfractional} is specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(nlooks)}}number of analyses{p_end}
{synopt:{cmd:r(onesided)}}{cmd:1} for a one-sided test, {cmd:0} otherwise{p_end}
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
{synopt:{cmd:r(sd)}}standard deviation{p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy bounds, {cmd:2} for both{p_end}
{synopt:{cmd:r(z_fixed)}}critical value for an equivalent fixed study design{p_end}

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:gsdesign}{p_end}
{synopt:{cmd:r(cmdline)}}command as typed{p_end}
{synopt:{cmd:r(direction)}}{cmd:upper}, {cmd:lower}, or {cmd:two-sided}{p_end}
{synopt:{cmd:r(effbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(futbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(method)}}{cmd:onemean}{p_end}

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
