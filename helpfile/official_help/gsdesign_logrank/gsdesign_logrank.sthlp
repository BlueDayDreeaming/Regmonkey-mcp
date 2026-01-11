{smcl}
{* *! version 1.0.0  17apr2023}{...}
{viewerdialog "gsdesign logrank" "dialog gsdesign_logrank"}{...}
{vieweralsosee "[ADAPT] gsdesign logrank" "mansection ADAPT gsdesign logrank"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...}
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power logrank" "help power logrank"}{...}
{vieweralsosee "[ST] sts test" "help sts_test"}{...}
{viewerjumpto "Syntax" "gsdesign_logrank##syntax"}{...}
{viewerjumpto "Menu" "gsdesign_logrank##menu"}{...}
{viewerjumpto "Description" "gsdesign_logrank##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign_logrank##linkspdf"}{...}
{viewerjumpto "Options" "gsdesign_logrank##options"}{...}
{viewerjumpto "Examples" "gsdesign_logrank##examples"}{...}
{viewerjumpto "Stored results" "gsdesign_logrank##stored_results"}{...}
{viewerjumpto "References" "gsdesign_logrank##references"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[ADAPT] gsdesign logrank} {hline 2}}Group sequential design for a
log-rank test{p_end}
{p2col:}({mansection ADAPT gsdesignlogrank:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 24 2}
{cmd:gsdesign} {cmdab:log:rank} [{it:surv_1} [{it:surv_2}]]
[{cmd:,} {help gsdesign_logrank##sntx_logrankopts:{it:logrankopts}}
{help gsdesign_logrank##sntx_boundopts:{it:boundopts}}]

{phang}
where {it:surv_1} is the survival probability in the control (reference) group at 
the end of the study, and {it:surv_2} is the survival probability in the 
experimental (treatment) group at the end of the study.


{marker sntx_logrankopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:logrankopts}
{synoptline}
{syntab:Main}
INCLUDE help gsd_sntx_designopt.ihlp
{synopt :{opt nrat:io(#)}}ratio of sample sizes of experimental to control groups; default is {cmd:nratio(1)}, meaning equal group sizes{p_end}
{synopt :{opt hr:atio(#)}}hazard ratio of the experimental to the control group; default is {cmd:hratio(0.5)}; may not be combined with {cmd:lnhratio()}{p_end}
{synopt :{opt lnhr:atio(#)}}log hazard-ratio of the experimental to the control group; may not be combined with {cmd:hratio()}{p_end}
{synopt :{opt sch:oenfeld}}use the formula based on the log hazard-ratio in calculations; default is to use the formula based on the hazard ratio{p_end}
{synopt :{cmd:effect(}{help gsdesign_logrank##sntx_effectspec:{it:effect}}{cmd:)}}type of effect to display; default is {cmd:effect(hratio)} unless option {cmd:schoenfeld} is specified, in which case it is {cmd:effect(lnhratio)}{p_end}

{syntab:Censoring}
{synopt :{cmdab:simp:son(}{it:# # #}|{it:matname}{cmd:)}}survival probabilities in the control group at three specific time points to compute the probability of an event (failure), using Simpson's rule under uniform accrual{p_end}
{synopt :{cmd:st1(}{help varname:{it:varname_s}} {help varname:{it:varname_t}}{cmd:)}}variables
{it:varname_s}, containing survival
probabilities in the control group, and {it:varname_t}, containing respective
time points, to compute the probability of an event (failure), using numerical
integration under uniform accrual{p_end}
{synopt :{opt wdp:rob(#)}}proportion of subjects anticipated to withdraw from the study; default is {cmd:wdprob(0)}{p_end}

{synopt :{opt force}}allow calculation with unsupported {helpb power logrank} options{p_end}
{synoptline}
{p 4 6 2}
{cmd:force} does not appear in the dialog box.

{marker sntx_effectspec}{...}
{synoptset 35}{...}
{synopthdr:effect}
{synoptline}
{synopt :{opt hr:atio}}hazard ratio{p_end}
{synopt :{opt lnhr:atio}}log hazard-ratio{p_end}
{synoptline}

INCLUDE help gsd_sntx_boundopt.ihlp

INCLUDE help gs_sntx_boundclass.ihlp

{marker sntx_graphopts}{...}
{synoptset 35}{...}
{synopthdr:graphopts}
{synoptline}
{synopt :{opt xdimsamp:size}}label the {it:x} axis with the sample size
collected (default){p_end}
{synopt :{opt xdiminfo:rmation}}label the {it:x} axis with the information
fraction; use information levels if {cmd:information()} specified{p_end}
INCLUDE help gs_sntx_graphopt.ihlp

INCLUDE help gs_sntx_optimopt.ihlp


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Power, precision, and sample size}


{marker description}{...}
{title:Description}

{pstd}
{cmd:gsdesign logrank} computes stopping boundaries and sample sizes for
interim analyses of group sequential clinical trials performing survival
analysis by using a log-rank test to compare survivor functions.  Stopping can
be for efficacy, futility, or both.  For stopping boundary calculations
without sample sizes, see {manhelp gsbounds ADAPT}.  For sample-size
calculations for a fixed-sample study using a log-rank test, see 
{manhelp power_logrank PSS-2:power logrank}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesignlogrankQuickstart:Quick start}

        {mansection ADAPT gsdesignlogrankRemarksandexamples:Remarks and examples}

        {mansection ADAPT gsdesignlogrankMethodsandformulas:Methods and formulas}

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
{opt hratio(#)} specifies the hazard ratio (effect size) of the experimental
group to the control group.  The default is {cmd:hratio(0.5)}.  This value
typically defines the clinically significant improvement of the experimental
procedure over the control procedure desired to be detected by the log-rank
test with a certain power.

{pmore}
You can specify an effect size either as a hazard ratio in {cmd:hratio()} or
as a log hazard-ratio in {cmd:lnhratio()}.  The default is {cmd:hratio(0.5)}.
If both arguments {it:surv_1} and {it:surv_2} are specified, {cmd:hratio()} is
not allowed and the hazard ratio is instead computed as
ln({it:surv_2})/ln({it:surv_1}).

{pmore}
This option may not be combined with {cmd:lnhratio()}.

{phang}
{opt lnhratio(#)} specifies the log hazard-ratio (effect size) of the
experimental group to the control group.  This value typically defines the
clinically significant improvement of the experimental procedure over the
control procedure desired to be detected by the log-rank test with a certain
power.

{pmore}
You can specify an effect size either as a hazard ratio in {cmd:hratio()} or
as a log hazard-ratio in {cmd:lnhratio()}.  The default is {cmd:hratio(0.5)}.
If both arguments {it:surv_1} and {it:surv_2} are specified, {cmd:lnhratio()}
is not allowed and the log hazard-ratio is computed as
ln{ln({it:surv_2})/ln({it:surv_1})}.

{pmore}
This option may not be combined with {cmd:hratio()}.

{phang}
{cmd:schoenfeld} requests calculations using the formula based on the log
hazard-ratio, according to
{help gsdesign_logrank##schoenfeld1981:Schoenfeld (1981)}.  The default is to
use the formula based on the hazard ratio, according to 
{help gsdesign_logrank##freedman1982:Freedman (1982)}.  See the
{mansection PSS-2 powerlogrankRemarksandexamplesex2:technical note} in
{manlink PSS-2 power logrank} for a comparison of the two formulas.

{phang}
{opt effect(effect)} specifies the type of effect size to be reported in the
output as {cmd:delta}.  {it:effect} is one of {cmd:hratio} or {cmd:lnhratio}.
By default, the effect size {cmd:delta} is a hazard ratio,
{cmd:effect(hratio)}, for a hazard-ratio test and a log hazard-ratio,
{cmd:effect(lnhratio)}, for a log hazard-ratio test (when {cmd:schoenfeld} is
specified).

{dlgtab:Censoring}

{phang}
{cmd:simpson(}{it:#} {it:#} {it:#}|{it:matname}{cmd:)} specifies survival
probabilities in the control group at three specific time points to compute
the probability of an event (failure) using Simpson's rule under the
assumption of uniform accrual.  Either the actual values or a 1 x 3
matrix, {it:matname}, containing these values can be specified.  By default,
the probability of an event is approximated as an average of the failure
probabilities 1 - s_1 and 1 - s_2; see
{mansection PSS-2 powerlogrankMethodsandformulas:{it:Methods and formulas}} in 
{manhelp power_logrank PSS-2:power logrank}.  {cmd:simpson()} may not be combined with {cmd:st1()} and may not be
used if command argument {it:surv_1} or {it:surv_2} is specified.

{phang}
{cmd:st1(}{help varname:{it:varname_s}} {it:varname_t}{cmd:)} specifies
variables {it:varname_s}, containing survival probabilities in the control
group, and {it:varname_t}, containing respective time points, to compute the
probability of an event (failure) using numerical integration under the
assumption of uniform accrual; see {manhelp dydx R}.  The minimum and the maximum
values of {it:varname_t} must be the length of the follow-up period and the
duration of the study, respectively.  By default, the probability of an event
is approximated as an average of the failure probabilities 1 - s_1 and 1 -
s_2; see 
{mansection PSS-2 powerlogrankMethodsandformulas:{it:Methods and formulas}}
in {manhelp power_logrank PSS-2:power logrank}.  {cmd:st1()} may not be combined
with {cmd:simpson()} and may not be used if command argument {it:surv_1} or
{it:surv_2} is specified.

{phang}
{opt wdprob(#)} specifies the proportion of subjects anticipated to withdraw
from the study.  The default is {cmd:wdprob(0)}.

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
The following options are available with {cmd:gsdesign logrank} but are not shown in the dialog box:

{phang}
{cmd:force} indicates that {cmd:gsdesign logrank} should allow unsupported
{manhelp power_logrank PSS-2:power logrank} options, such as options
specifying a cluster randomized design.  Even with option {cmd:force}, the
{manhelp power_logrank PSS-2:power logrank} options specified must be
compatible with sample-size determination, not effect size or power
calculation.  In addition, {it:numlist}s are not supported in options or in
arguments as they are with {cmd:power}, even when {cmd:force} is specified.

INCLUDE help gs_opt_matlistopt.ihlp

INCLUDE help gs_opt_optimopt.ihlp

{it:{ul:boundary}}

INCLUDE help gs_opt_boundclass.ihlp


{marker examples}{...}
{title:Examples}

{pstd}
Compute number of events and stopping boundaries for a two-sided test, with
80% power to detect a hazard ratio of 0.67 without censoring, using default
group sequential specifications of O'Brien–Fleming efficacy boundaries with
two analyses (one interim, one final){p_end}
{phang2}
{cmd:. gsdesign logrank, hratio(0.67)}

{pstd}
Compute number of events and stopping boundaries for a two-sided test, with
80% power to detect a hazard ratio of 0.67, assuming a survival probability of
0.05 for the control group at the end of the study, and a withdrawal rate of
10%{p_end}
{phang2}
{cmd:. gsdesign logrank 0.05, hratio(0.67) wdprob(0.1)}

{pstd}
Same as above, but perform three analyses, timing the looks to occur with 50%,
75%, and 100% of the data; and graph the boundaries{p_end}
{phang2}
{cmd:. gsdesign logrank 0.05, hratio(0.67) wdprob(0.1) information(50 75 100) graphbounds}

{pstd}
Compute number of events and stopping boundaries for a two-sided test, with
80% power to detect a hazard ratio of 0.67, assuming a survival probability of
0.05 for the control group at the end of the study; use a Kim–DeMets efficacy
boundary with power parameter rho set to 3 and a binding O'Brien–Fleming-style
futility bound{p_end}
{phang2}
{cmd:. gsdesign logrank 0.05, hratio(0.67) efficacy(kdemets(3)) futility(errobfleming, binding)}


{marker stored_results}{...}
{title:Stored results}

{pstd}
{cmd:gsdesign logrank} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(alpha)}}overall significance level (familywise type I error){p_end}
{synopt:{cmd:r(beta)}}overall probability of a type II error{p_end}
{synopt:{cmd:r(binding)}}{cmd:1} for binding futility bounds, {cmd:0} for nonbinding{p_end}
{synopt:{cmd:r(delta)}}effect size{p_end}
{synopt:{cmd:r(E_fixed)}}number of events in a fixed study design{p_end}
{synopt:{cmd:r(E_fixedfrac)}}fractional number of events in a fixed study design{p_end}
{synopt:{cmd:r(E_max)}}maximum number of events if the study continues to completion{p_end}
{synopt:{cmd:r(effparam)}}efficacy parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(ESS0)}}expected sample size under null hypothesis{p_end}
{synopt:{cmd:r(ESS1)}}expected sample size under alternative hypothesis{p_end}
{synopt:{cmd:r(futparam)}}futility parameter (if {cmd:wtsiatis()}, {cmd:kdemets()}, or {cmd:hsdecani()} specified){p_end}
{synopt:{cmd:r(hratio)}}hazard ratio (unless {cmd:lnhratio()} specified){p_end}
{synopt:{cmd:r(info_ratio)}}ratio of maximum information required to that of a fixed study design{p_end}
{synopt:{cmd:r(lnhratio)}}log hazard-ratio (if {cmd:lnhratio()} specified){p_end}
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
{synopt:{cmd:r(power)}}specified overall power{p_end}
{synopt:{cmd:r(power_a)}}attained overall power{p_end}
{synopt:{cmd:r(Pr_E)}}probability of an event (failure){p_end}
{synopt:{cmd:r(Pr_w)}}proportion of withdrawals{p_end}
{synopt:{cmd:r(s1)}}survival probability in the control group (if specified){p_end}
{synopt:{cmd:r(s2)}}survival probability in the experimental group (if specified){p_end}
{synopt:{cmd:r(stop)}}{cmd:0} for futility bounds, {cmd:1} for efficacy bounds, {cmd:2} for both{p_end}
{synopt:{cmd:r(t_min)}}minimum time (if {cmd:st1()} specified){p_end}
{synopt:{cmd:r(t_max)}}maximum time (if {cmd:st1()} specified){p_end}
{synopt:{cmd:r(z_fixed)}}critical value for an equivalent fixed study design{p_end}

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:gsdesign}{p_end}
{synopt:{cmd:r(cmdline)}}command as typed{p_end}
{synopt:{cmd:r(direction)}}{cmd:upper}, {cmd:lower}, or {cmd:two-sided}{p_end}
{synopt:{cmd:r(effbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(effect)}}{cmd:hratio} or {cmd:lnhratio}{p_end}
{synopt:{cmd:r(futbnd)}}{cmd:pocock}, {cmd:obfleming}, {cmd:wtsiatis}, {cmd:errpocock}, {cmd:errobfleming}, {cmd:kdemets}, or {cmd:hsdecani}{p_end}
{synopt:{cmd:r(method)}}{cmd:logrank}{p_end}
{synopt:{cmd:r(survvar)}} name of the variable containing survival probabilities (if {cmd:st1()} specified){p_end}
{synopt:{cmd:r(test)}}{cmd:Freedman} or {cmd:Schoenfeld}{p_end}
{synopt:{cmd:r(timevar)}}name of the variable containing time points (if {cmd:st1()} specified){p_end}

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
{synopt:{cmd:r(simpmat)}}control-group survival probabilities (if {cmd:simpson()} is specified){p_end}


{marker references}{...}
{title:References}

{marker freedman1982}{...}
{phang}
Freedman, L. S. 1982. Tables of the number of patients required in clinical
trials using the logrank test. {it:Statistics in Medicine} 1: 121–129.
{browse "https://doi.org/10.1002/sim.4780010204"}.

{marker schoenfeld1981}
{phang}
Schoenfeld, D. A. 1981. The asymptotic properties of nonparametric tests for
comparing survival distributions.  {it:Biometrika} 68: 316–319.
{browse "https://doi.org/10.2307/2335833"}.{p_end}
