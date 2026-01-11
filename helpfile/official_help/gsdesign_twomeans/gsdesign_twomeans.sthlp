{smcl}
{* *! version 1.0.0  17apr2023}{...}
{viewerdialog "gsdesign twomeans" "dialog gsdesign_twomeans"}{...}
{vieweralsosee "[ADAPT] gsdesign twomeans" "mansection ADAPT gsdesign twomeans"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...}
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...}
{vieweralsosee "[ADAPT] gsdesign onemean" "help gsdesign_onemean"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power twomeans" "help power twomeans"}{...}
{vieweralsosee "[R] ttest" "help ttest"}{...}
{vieweralsosee "[R] ztest" "help ztest"}{...}
{viewerjumpto "Syntax" "gsdesign_twomeans##syntax"}{...}
{viewerjumpto "Menu" "gsdesign_twomeans##menu"}{...}
{viewerjumpto "Description" "gsdesign_twomeans##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign_twomeans##linkspdf"}{...}
{viewerjumpto "Options" "gsdesign_twomeans##options"}{...}
{viewerjumpto "Examples" "gsdesign_twomeans##examples"}{...}
{viewerjumpto "Stored results" "gsdesign_twomeans##stored_results"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[ADAPT] gsdesign twomeans} {hline 2}}Group sequential design for a
two-sample means test{p_end}
{p2col:}({mansection ADAPT gsdesigntwomeans:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 24 2}
{cmd:gsdesign twomeans} {it:m_1} {it:m_2}
[{cmd:,} {help gsdesign_twomeans##sntx_twomeansopts:{it:twomeansopts}}
	{help gsdesign_twomeans##sntx_boundopts:{it:boundopts}}]

{phang}
where {it:m_1} is the mean of the control (reference) group and {it:m_2} is
the mean of the experimental (treatment) group.

{marker sntx_twomeansopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:twomeansopts}
{synoptline}
{syntab:Main}
INCLUDE help gsd_sntx_designopt.ihlp
{synopt :{opt nrat:io(#)}}ratio of sample sizes of experimental to control groups; default is {cmd:nratio(1)}, meaning equal group sizes{p_end}
{synopt :{opt diff(#)}}difference between the experimental-group mean and the control-group mean, {it:m_2} - {it:m_1}; specify instead of the experimental-group mean {it:m_2}{p_end}
{synopt :{opt sd(#)}}common standard deviation of the control and the experimental groups assuming equal standard deviations in both groups; default is {cmd:sd(1)}{p_end}
{synopt :{opt sd1(#)}}standard deviation of the control group; requires {cmd:sd2()} {p_end}
{synopt :{opt sd2(#)}}standard deviation of the experimental group; requires
{cmd:sd1()} {p_end}
{synopt :{opt knownsds}}request computation assuming known standard deviations for both groups; default is to assume unknown standard deviations{p_end}

{synopt :{cmd:force}}allow calculation with unsupported {helpb power twomeans} options{p_end}
{synopt :{cmdab:powerit:eration(}{help gsdesign_twomeans##sntx_powiteropts:{it:powiteropts}}{cmd:)}}iteration options for the calculation of fixed-study sample size; seldom used{p_end}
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
{cmd:gsdesign twomeans} computes stopping boundaries and sample sizes for
interim analysis of clinical trials using a two-sample mean test with a group
sequential design.  Stopping can be for efficacy, futility, or both.  For
stopping boundary calculations without sample sizes, see
{manhelp gsbounds ADAPT}.  For sample-size calculations for a fixed-sample
test of two means, see {manhelp power_twomeans PSS-2:power twomeans}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesigntwomeansQuickstart:Quick start}

        {mansection ADAPT gsdesigntwomeansRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsdesigntwomeansMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

INCLUDE help gsd_opt_designopt.ihlp

{phang}
{opt nratio(#)} specifies the sample-size ratio of the experimental group
relative to the control group, N2/N1.  The default is {cmd:nratio(1)},
meaning equal allocation between the two groups.

{phang}
{opt diff(#)} specifies the difference between the experimental-group mean and
the control-group mean, {it:m_2} - {it:m_1}.  You can either specify the
experimental-group mean {it:m_2} as a command argument or specify the
difference between the two means in {cmd:diff()}.  If you specify
{opt diff(#)}, the experimental-group mean is computed as {it:m_2} = {it:m_1}
+ {it:#}.

{phang}
{opt sd(#)} specifies the common standard deviation of the control and the
experimental groups assuming equal standard deviations in both groups.  The
default is {cmd:sd(1)}.

{phang}
{opt sd1(#)} specifies the standard deviation of the control group.  If you
specify {cmd:sd1()}, you must also specify {cmd:sd2()}.

{phang}
{opt sd2(#)} specifies the standard deviation of the experimental group.  If
you specify {cmd:sd2()}, you must also specify {cmd:sd1()}.

{phang}
{cmd:knownsds} requests that standard deviations of each group be treated as
known in the computations.  By default, standard deviations are treated as
unknown and the computations are based on a two-sample {it:t} test, which uses
Student's {it:t} distribution as a sampling distribution of the test statistic.
If {cmd:knownsds} is specified, the computation is based on a two-sample
{it:z} test, which uses a normal distribution as the sampling distribution of
the test statistic.  In either case, critical values for efficacy and futility
boundaries calculated by {cmd:gsdesign twomeans} are reported on the
standardized {it:z} scale.  When a {it:t} test is performed, you can use the
{help adapt_glossary##def_siglevapproach:significance level approach} and
compare the {it:p}-value from the {it:t} test to the {it:p}-value boundaries
reported by {cmd:gsdesign twomeans}, as demonstrated in
{mansection ADAPT gsdesigntwomeansRemarksandexamplesex2:example 2}.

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
The following options are available with {cmd:gsdesign twomeans} but are not
shown in the dialog box:

{phang}
{cmd:force} indicates that {cmd:gsdesign twomeans} should allow unsupported
{helpb power twomeans} options, such as options specifying a cluster
randomized design.  Even with option {cmd:force}, the {cmd:power twomeans}
options specified must be compatible with sample-size determination, not
effect size or power calculation.  In addition, {it:numlist}s are not
supported in options or in arguments as they are with {cmd:power}, even when
{cmd:force} is specified.

INCLUDE help gsd_opt_powiteropt.ihlp

INCLUDE help gs_opt_matlistopt.ihlp

INCLUDE help gs_opt_optimopt.ihlp


{it:{ul:boundary}}

INCLUDE help gs_opt_boundclass.ihlp


{marker examples}{...}
{title:Examples}

{pstd}
Compute sample size and stopping boundaries for a two-sided test, with 80%
power to detect the difference between a control-group mean of 50 and an
experimental-group mean of 60, with shared standard deviation of 35, using
default group sequential specifications of O'Brien–Fleming efficacy boundaries
with two analyses (one interim, one final){p_end}
{phang2}
{cmd:. gsdesign twomeans 50 60, sd(35)}

{pstd}
Same as above, but perform three analyses (two interim, one final) and allocate
twice as many subjects to the experimental group as to the control group{p_end}
{phang2}
{cmd:. gsdesign twomeans 50 60, sd(35) nlooks(3) nratio(2)}

{pstd}
Same as above, but specify a control-group standard deviation of 20 and an
experimental-group standard deviation of 30{p_end}
{phang2}
{cmd:. gsdesign twomeans 50 60, sd1(20) sd2(30) nlooks(3) nratio(2)}

{pstd}
Perform two analyses, using an error-spending O'Brien–Fleming-style efficacy
bound and a nonbinding error-spending Kim–DeMets futility bound with
power parameter rho set to 2{p_end}
{phang2}
{cmd:. gsdesign twomeans 50 60, sd(35) efficacy(errobfleming) futility(kdemets(2))}

{pstd}
Same as above, and graph the boundaries{p_end}
{phang2}
{cmd:. gsdesign twomeans 50 60, sd(35) efficacy(errobfleming) futility(kdemets(2)) graphbounds}


{marker stored_results}{...}
{title:Stored results}

{pstd}
{cmd:gsdesign twomeans} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I
error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for
nonbinding{p_end}
{synopt:{cmd:r(delta)}}effect size{p_end}
{synopt:{cmd:r(diff)}}difference between the experimental- and control-group
means{p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()},
{cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(ESS0)}}expected sample size under null hypothesis{p_end}
{synopt:{cmd:r(ESS1)}}expected sample size under alternative hypothesis{p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()},
{cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a
fixed study design{p_end}
{synopt:{cmd:r(knownsds)}}{cmd:1} if option {cmd:knownsds} is specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(m1)}}control-group mean{p_end}
{synopt:{cmd:r(m2)}}experimental-group mean{p_end}
{synopt:{cmd:r(N_fixed)}}sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_fixedfrac)}}fractional sample size of a fixed study
design{p_end}
{synopt:{cmd:r(N_max)}}maximum sample size if the study continues to
completion{p_end}
{synopt:{cmd:r(N1_fixed)}}sample size of the control group in a fixed study
design{p_end}
{synopt:{cmd:r(N1_fixedfrac)}}fractional sample size of the control group in a
fixed study design{p_end}
{synopt:{cmd:r(N1_max)}}maximum sample size of the control group if the study
continues to completion{p_end}
{synopt:{cmd:r(N2_fixed)}}sample size of the experimental group in a fixed
study design{p_end}
{synopt:{cmd:r(N2_fixedfrac)}}fractional sample size of the experimental group
in a fixed study design{p_end}
{synopt:{cmd:r(N2_max)}}maximum sample size of the experimental group if the
study continues to completion{p_end}
{synopt:{cmd:r(nfractional)}}{cmd:1} if {cmd:nfractional} is specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(nlooks)}}number of analyses{p_end}
{synopt:{cmd:r(nratio)}}specified ratio of sample sizes, N2/N1{p_end}
{synopt:{cmd:r(nratio_a)}}attained ratio of sample sizes{p_end}
{synopt:{cmd:r(onesided)}}{cmd:1} for a one-sided test, {cmd:0}
otherwise{p_end}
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
{synopt:{cmd:r(sd)}}common standard deviation of both groups (if {cmd:sd1()}
and {cmd:sd2()} not specified){p_end}
{synopt:{cmd:r(sd1)}}standard deviation of the control group{p_end}
{synopt:{cmd:r(sd2)}}standard deviation of the experimental group{p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy
bounds, {cmd:2} for both{p_end}
{synopt:{cmd:r(unequal)}}{cmd:0} if {cmd:sd1} = {cmd:sd2}, {cmd:1}
otherwise{p_end}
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
{synopt:{cmd:r(method)}}{cmd:twomeans}{p_end}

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
