{smcl}
{* *! version 1.0.1  17apr2023}{...}
{viewerdialog gsdesign "dialog power_gsdesign_dlg"}{...}
{vieweralsosee "[ADAPT] gsdesign" "mansection ADAPT gsdesign"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power" "help power"}{...}
{viewerjumpto "Syntax" "gsdesign##syntax"}{...}
{viewerjumpto "Menu" "gsdesign##menu"}{...}
{viewerjumpto "Description" "gsdesign##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign##linkspdf"}{...}
{viewerjumpto "Options" "gsdesign##options"}{...}
{viewerjumpto "Examples" "gsdesign##examples"}{...}
{viewerjumpto "Stored results" "gsdesign##results"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[ADAPT] gsdesign} {hline 2}}Study design for group sequential
trials{p_end}
{p2col:}({mansection ADAPT gsdesign:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:gsdesign}
{help gsdesign##method:{it:method}} ...
[{cmd:,} {help gsdesign##sntx_designopts:{it:designopts}} 
	{help gsdesign##sntx_boundopts:{it:boundopts}}]

{phang}
where {help gsdesign##method:{it:method} ...} 
refers to a {cmd:power} {it:method} that is used for sample-size calculation, 
{help gsdesign##sntx_designopts:{it:designopts}} are options 
controlling the sample-size calculation, 
and {help gsdesign##sntx_boundopts:{it:boundopts}} are options 
controlling the calculation of the stopping boundaries.


{marker method}{...}
{synoptset 15}{...}
{synopthdr:method}
{synoptline}
{synopt :{helpb gsdesign onemean:{bf:onemean}}}group sequential designs (GSDs) for one-sample mean test{p_end}
{synopt :{helpb gsdesign twomeans:{bf:twomeans}}}GSDs for two-sample means test{p_end}
{synopt :{helpb gsdesign oneproportion:{bf:{ul:oneprop}ortion}}}GSDs for one-sample proportion test{p_end}
{synopt :{helpb gsdesign twoproportions:{bf:{ul:twoprop}ortions}}}GSDs for two-sample proportions test{p_end}
{synopt :{helpb gsdesign logrank:{bf:{ul:log}rank}}}GSDs for a log-rank test{p_end}
{synopt :{help gsdesign_usermethod:{it:usermethod}}}user-defined sample-size calculation{p_end}
{synoptline}
{p 4 6 2}
{cmd:gsdesign} supports the above methods when they are used to calculate
sample size with simple random sampling.  To use an unsupported method,
specify option {cmd:methodok}; see 
{help gsdesign##sntx_designopts:{it:designopts}} table below.

{marker sntx_designopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:designopts}
{synoptline}
{syntab:Main}
{synopt :{help gsdesign##methodopts:{it:methodopts}}}method-specific options{p_end}
INCLUDE help gsd_sntx_designopt.ihlp

{synopt :{cmd:force}}allow calculation with unsupported {it:methodopts}{p_end}
{synopt :{cmd:methodok}}allow calculation with unsupported {help gsdesign##method:{it:method}}{p_end}
{synopt :{cmdab:powerit:eration(}{help gsdesign##sntx_powiteropts:{it:powiteropts}}{cmd:)}}iteration options for the calculation of fixed-study sample size; not available with {it:method} {cmd:logrank}; seldom used{p_end}
{synoptline}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}
{cmd:force}, {cmd:methodok}, and {cmd:poweriteration()} do not appear in
the dialog box.

{marker methodopts}{...}
{p2colset 5 30 32 2}{...}
{p2col:{it:methodopts}}[ADAPT] entry{p_end}
{p2line}
{synopt :{help gsdesign_onemean##sntx_onemeanopts:{it:onemeanopts}}}{manhelp gsdesign_onemean ADAPT:gsdesign onemean}{p_end}
{synopt :{help gsdesign_twomeans##sntx_twomeansopts:{it:twomeansopts}}}{manhelp gsdesign_twomeans ADAPT:gsdesign twomeans}{p_end}
{synopt :{help gsdesign_oneproportion##sntx_onepropopts:{it:onepropopts}}}{manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion}{p_end}
{synopt :{help gsdesign_twoproportions##sntx_twopropopts:{it:twopropopts}}}{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}{p_end}
{synopt :{help gsdesign_logrank##sntx_logrankopts:{it:logrankopts}}}{manhelp gsdesign_logrank ADAPT:gsdesign logrank}{p_end}
{synopt :{help gsdesign_usermethod##sntx_designopts:{it:usermethodopts}}}{manhelpi gsdesign_usermethod ADAPT:gsdesign usermethod}{p_end}
{p2line}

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
{cmd:gsdesign} computes stopping boundaries and sample sizes for interim
analysis of clinical trials using GSDs.  Stopping can be for efficacy,
futility, or both.  {cmd:gsdesign} can be used with sample-size calculations
from a variety of {manhelp power PSS-2} methods, including user-defined
methods.  For stopping boundary calculations without sample sizes, see
{manhelp gsbounds ADAPT}.  For a software-free introduction to GSDs, see
{manlink ADAPT GSD intro}; for an introduction to Stata's gs suite of
commands, see {manlink ADAPT gs}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesignQuickstart:Quick start}

        {mansection ADAPT gsdesignRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsdesignMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

INCLUDE help gsd_opt_designopt.ihlp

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
The following options are available with {cmd:gsdesign} but are not shown in
the dialog box:

{phang}
{cmd:force} indicates that {cmd:gsdesign} should allow unsupported method
options, such as options specifying a finite population correction or a
cluster randomized design.  Even with option {cmd:force}, the method options
specified must be compatible with sample-size determination, not effect size
or power calculation.  In addition, {it:numlist}s are not supported in method
options or in arguments as they are with {cmd:power}, even when {cmd:force} is
specified.

{phang}
{cmd:methodok} indicates that {cmd:gsdesign} should allow unsupported methods.
Option {cmd:methodok} is not required to run {cmd:gsdesign} with user-defined
methods, but it is required to use {cmd:power} methods other than those
described in {help gsdesign##method:{it:method}}.  Option {cmd:methodok}
implies option {cmd:force}.

INCLUDE help gsd_opt_powiteropt.ihlp

{phang}
{cmd:matlistopts({help matlist##general_options_table:{it:general_options}})}
affects the display of the matrix of boundaries and sample sizes.  See
{help matlist##general_options_table:{it:general_options}} in
{manhelp matlist P}.  All of {cmd:matlist}'s {it:general_options} other than
{cmd:names()} and {cmd:nonames} are allowed.  This option is seldom used.

INCLUDE help gs_opt_optimopt.ihlp


{it:{ul:boundary}}

INCLUDE help gs_opt_boundclass.ihlp


{marker examples}{...}
{title:Examples}

    {title:Examples: One-sample mean test}

{pstd}
Compute sample size and efficacy boundaries for a two-sided test, with 80%
power to detect a mean of 15 given a mean of 10 under the null hypothesis; use
the default O'Brien–Fleming design with two analyses (one interim, one final);
assume that the standard deviation is 12{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12)}

{pstd}
Same as above, but for a one-sided test with 90% power{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) onesided power(0.9)}

{pstd}
Same as above, but use an error-spending O'Brien–Fleming-style efficacy bound
and a nonbinding error-spending Pocock-style futility bound{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) onesided power(0.9) efficacy(errobfleming) futility(errpocock)}

{pstd}
Same as above, but perform four analyses (three interim, one final), and graph
the boundaries{p_end}
{phang2}
{cmd:. gsdesign onemean 10 15, sd(12) onesided power(0.9) efficacy(errobfleming) futility(errpocock) nlooks(4) graphbounds}

    {title:Examples: Two-sample means test}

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
bound and a nonbinding error-spending Kim–DeMets futility bound with power
parameter rho set to 2{p_end}
{phang2}
{cmd:. gsdesign twomeans 50 60, sd(35) efficacy(errobfleming) futility(kdemets(2))}

    {title:Examples: Log-rank test}

{pstd}
Compute number of events and stopping boundaries for a two-sided test, with 80%
power to detect a hazard ratio of 0.67 without censoring, using default group
sequential specifications of O'Brien–Fleming efficacy boundaries with two
analyses (one interim, one final){p_end}
{phang2}
{cmd:. gsdesign logrank, hratio(0.67)}

{pstd}
Compute number of events and stopping boundaries for a two-sided test, with 80%
power to detect a hazard ratio of 0.67, assuming a survival probability of 0.05
for the control group at the end of the study, and a withdrawal rate of
10%{p_end}
{phang2}
{cmd:. gsdesign logrank 0.05, hratio(0.67) wdprob(0.1)}

{pstd}
Same as above, but perform three analyses, timing the looks to occur with 50%,
75%, and 100% of the data; and graph the boundaries{p_end}
{phang2}
{cmd:. gsdesign logrank 0.05, hratio(0.67) wdprob(0.1) information(50 75 100) graphbounds}


{marker results}{...}
{title:Stored results}

{pstd}
To calculate the fixed-study sample size, {cmd:gsdesign} {it:method} runs 
{cmd:power} {it:method} and returns all the method-specific stored results 
as well as the following common results in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for nonbinding{p_end}
{synopt:{cmd:r(E_fixed)}}total number of events (failures) in a fixed study design (survival analysis only){p_end}
{synopt:{cmd:r(E_max)}}maximum observed events if the study continues to completion (survival analysis only){p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(Efrac_fixed)}}fractional total number of events (failures) in a fixed study design (survival analysis only){p_end}
{synopt:{cmd:r(ESS0)}}expected sample size under null hypothesis{p_end}
{synopt:{cmd:r(ESS1)}}expected sample size under alternative hypothesis{p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a fixed study design{p_end}
{synopt:{cmd:r(N_fixed)}}sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_fixedfrac)}}fractional sample size of a fixed study design{p_end}
{synopt:{cmd:r(N_max)}}maximum sample size if the study continues to completion{p_end}
{synopt:{cmd:r(N1_fixed)}}sample size of the control group in a fixed study design (multiarm trials only){p_end}
{synopt:{cmd:r(N1_fixedfrac)}}fractional sample size of the control group in a fixed study design (multiarm trials only){p_end}
{synopt:{cmd:r(N1_max)}}maximum sample size of the control group if the study continues to completion (multiarm trials only){p_end}
{synopt:{cmd:r(N2_fixed)}}sample size of the experimental group in a fixed study design (multiarm trials only){p_end}
{synopt:{cmd:r(N2_fixedfrac)}}fractional sample size of the experimental group in a fixed study design (multiarm trials only){p_end}
{synopt:{cmd:r(N2_max)}}maximum sample size of the experimental group if the study continues to completion (multiarm trials only){p_end}
{synopt:{cmd:r(nfractional)}}{cmd:1} if {cmd:nfractional} is specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(nlooks)}}number of analyses{p_end}
{synopt:{cmd:r(onesided)}}{cmd:1} for a one-sided test, {cmd:0} otherwise{p_end}
{synopt:{cmd:r(power)}}specified overall power{p_end}
{synopt:{cmd:r(power_a)}}attained overall power{p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy bounds, {cmd:2} for both{p_end}
{synopt:{cmd:r(z_fixed)}}critical value for an equivalent fixed study design{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:gsdesign}{p_end}
{synopt:{cmd:r(cmdline)}}command as typed{p_end}
{synopt:{cmd:r(direction)}}{cmd:upper}, {cmd:lower}, or {cmd:two-sided}{p_end}
{synopt:{cmd:r(effbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(futbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(method)}}method name{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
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
{p2colreset}{...}
