{smcl}
{* *! version 1.0.0  14apr2023}{...}
{vieweralsosee "[ADAPT] Glossary" "mansection ADAPT Glossary"}{...}
{viewerjumpto "Description" "adapt_glossary##description"}{...}
{viewerjumpto "Glossary" "adapt_glossary##glossary"}{...}
{viewerjumpto "Reference" "adapt_glossary##ref"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[ADAPT] Glossary}}{p_end}
{p2col:({mansection ADAPT Glossary:View complete PDF manual entry})}{p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{p 4 4 2}
The terms commonly used in the {bf:ADAPT} manual entry are defined here.


{marker glossary}{...}
{title:Glossary}

{marker def_2x2table}{...}
{phang}
{bf:2 x 2} {bf:contingency table}.
A 2 x 2 contingency table is used to describe the association between a binary
independent variable and a binary response variable.  See
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}.

{marker def_acceptregion}{...}
{phang}
{bf:acceptance region}.
In classical {help adapt_glossary##def_hyptesting:hypothesis testing}, an an
acceptance region is the complement of the rejection region and is defined as
a set of values of a of values of a
{help adapt_glossary##def_teststat:test statistic} for which the
{help adapt_glossary##def_nullhyp:null hypothesis} cannot be rejected.
{help adapt_glossary##def_groupseq:Group sequential designs} further
differentiate between the acceptance region, where the null hypothesis is
accepted and the trial is terminated early for futility, and the continuation
region, where the trial is continued due to insufficient evidence to accept or
reject the null hypothesis.  Also see 
{help adapt_glossary##def_rejregion:{it:rejection region}} and 
{help adapt_glossary##def_continregion:{it:continuation region}}.

{marker accrual_period}{...}
{phang}
{bf:accrual period} or {bf:recruitment period} or {bf:accrual}.  The accrual
period (or recruitment period) is the period during which participants are
being enrolled (recruited) into a study.  Also see
{help adapt_glossary##followupperiod:{it:follow-up period}}.

{marker def_activecontrol}{...}
{phang}
{bf:active control} or {bf:active comparator}.
In a {help adapt_glossary##def_clinicaltrial:clinical trial} of an
{help adapt_glossary##def_exptrt:experimental treatment} for a condition where
there is an existing {help adapt_glossary##def_soc:standard of care}, there is
often an ethical argument against giving study participants a
{help adapt_glossary##def_placebo:placebo}, so the control group is given
the standard of care and the experimental treatment is compared with the
active control.  Also see
{help adapt_glossary##def_placebocontrol:{it:placebo control}}.

{marker def_adaptdesign}{...}
{phang}
{bf:adaptive design}.
As defined by the
{help adapt_glossary##us19:U.S. Food and Drug Administration (2019)},
an adaptive design is a
"{help adapt_glossary##def_clinicaltrial:clinical trial} design that
allows for prospectively planned modifications to one or more aspects of the
design based on accumulating data from subjects in the trial."

{marker admincensoring}{...}
{phang}
{bf:administrative censoring}.
Administrative censoring is the right-censoring that occurs when the study
observation period ends.  All {help adapt_glossary##def_particip:participants}
complete the course of the study and are known to have experienced one of two
outcomes at the end of the study: survival or failure.  This type of censoring
should not be confused with {help adapt_glossary##withdrawal:withdrawal} or
{help adapt_glossary##losstofollowup:loss to follow-up}.  Also see
{help adapt_glossary##def_censored:{it:censored, uncensored, left-censored, and right-censored}}.

{marker def_adverseevent}{...}
{phang}
{bf:adverse event}.
Adverse events are harmful side effects of a treatment and negative medical
outcomes not associated with an underlying disease.
{help adapt_glossary##def_clinicaltrial:Clinical trials} must closely track
the incidence and severity of adverse events to ensure that a treatment is
safe as well as effective.

{marker def_allocationratio}{...}
{phang}
{bf:allocation ratio}.
The allocation ratio, n_2/n_1, is the number of study participants in the
{help adapt_glossary##def_expgroup:experimental (treatment) group} divided by
the number of participants in the
{help adapt_glossary##def_controlgroup:control (reference) group}.

{marker def_alpha}{...}
{phang}
{bf:alpha}.
Alpha denotes the
{help adapt_glossary##def_siglevel:significance level}.
Also see
{help adapt_glossary##def_famwisesig:{it:familywise significance level}}.

{marker def_althyp}{...}
{phang}
{bf:alternative hypothesis}.
In {help adapt_glossary##def_hyptesting:hypothesis testing}, the alternative
hypothesis represents the counterpoint to which the null hypothesis is
compared.  When the parameter being tested is a scalar, the alternative
hypothesis can be either {help adapt_glossary##def_onesided:one-sided} or
{help adapt_glossary##def_twosided:two-sided}.  Also see
{help adapt_glossary##def_nullhyp:{it:null hypothesis}}.

{marker def_arm}{...}
{phang}
{bf:arm}.
In the context of a {help adapt_glossary##def_clinicaltrial:clinical trial},
groups of study participants given the same treatment are often called arms.
In a classic two-arm
{help adapt_glossary##def_rct:randomized controlled trial}, the experimental
arm is given the {help adapt_glossary##def_exptrt:experimental treatment} and
the control arm is given the
{help adapt_glossary##def_controltrt:control treatment}.  Also see
{help adapt_glossary##def_singlearm:{it:single-arm trial}} and
{help adapt_glossary##def_twoarm:{it:two-arm trial}}.

{marker def_attpower}{...}
{phang}
{bf:attained power}.
When calculating the required {help adapt_glossary##def_samplesize:sample size}
for a specified {help adapt_glossary##def_siglevel:significance level} and
power, the resulting sample size is often
{help adapt_glossary##def_nfraction:fractional} and must be rounded up to
a whole number.  This causes the attained power to be slightly greater than
the requested power.  Also see {help adapt_glossary##def_power:{it:power}}.

{marker def_attainedssratio}{...}
{phang}
{bf:attained sample-size ratio}.
When specifying a sample-size ratio that results in noninteger sample sizes,
{cmd:gsdesign} will round up the computed sample sizes to the nearest
integers.  The attained sample-size ratio is computed using the rounded sample
sizes.  Also see {help adapt_glossary##def_sampsiratio:sample-size ratio}.

{marker def_balanced}{...}
{phang}
{bf:balanced design}.
A balanced design represents an experiment in which the numbers of treated and
untreated study participants are equal.  For many types of two-sample
hypothesis tests, the {help adapt_glossary##def_power:power} of the test is
maximized with balanced designs.  Balanced designs may also be called
equal-allocation designs.

{marker def_bernoullitrial}{...}
{phang}
{bf:Bernoulli trial}.
A Bernoulli trial is an experiment with only two possible outcomes, "success"
or "failure", recorded as 0 and 1, respectively.  In a
{help adapt_glossary##def_clinicaltrial:clinical trial} with a
{help adapt_glossary##def_binoutcome:binary outcome}, each participant's
response is viewed as an independent Bernoulli trial with a fixed probability
of success.  See {manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion}
and {manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}.

{marker def_beta}{...}
{phang}
{bf:beta}.
Beta denotes the 
{help adapt_glossary##def_prtypeIIerr:probability of committing a type II error}, namely,
failing to reject the {help adapt_glossary##def_nullhyp:null hypothesis} even
though it is false.  Also see  {help adapt_glossary##def_typeIIerr:{it:type II error}}.

{marker def_bindfut}{...}
{phang}
{bf:binding futility boundaries} or {bf:binding futility bounds}.
In a {help adapt_glossary##def_gst:group sequential clinical trial} with
binding futility bounds, if the test statistic at an
{help adapt_glossary##def_interimanalysis:interim analysis} crosses the
{help adapt_glossary##def_futbound:futility boundary}, the trial must be
stopped for futility; otherwise, it risks overrunning the specified
significance level.  Group sequential designs with binding futility bounds
require smaller {help adapt_glossary##def_effcritval:efficacy critical values}
than equivalent group sequential designs with nonbinding futility boundaries.
Also see 
{help adapt_glossary##def_nobindfut:{it:nonbinding futility boundaries}}.

{marker def_binoutcome}{...}
{phang}
{bf:binary outcome}.
When the response of each participant in a clinical trial is either "success"
or "failure", we say the trial has a binary outcome.  Analysis of binary
clinical trial data treats each response as a
{help adapt_glossary##def_bernoullitrial:Bernoulli trial} with a fixed
probability of success.  A test of proportions, such as a
{help adapt_glossary##def_bintest:binomial test} or
{help adapt_glossary##def_pchi2:Pearson's chi-squared test}, is conducted to
determine if the data are compatible with the null hypothesis.  See
{manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion} and
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}.  Also see
{help adapt_glossary##def_compendpoint:{it:composite endpoint}}.

{marker def_bintest}{...}
{phang}
{bf:binomial test}.
A binomial test is a test for which the exact sampling distribution of the
test statistic is binomial.  See {manhelp bitest R}.  Also see
{manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion}.

{marker def_biomarker}{...}
{phang}
{bf:biomarker}.
A biomarker is a characteristic of the body that can be measured objectively
and that serves as an indicator of healthy biological processes, disease
status, or response to a therapeutic treatment.

{pmore}
Response biomarkers are frequently used as
{help adapt_glossary##def_surendpoint:surrogate endpoints} for
clinical trials where the
{help adapt_glossary##def_clinoutcome:clinical outcome} of interest is too
difficult, time consuming, or expensive to measure.  For example, instead of
relying on autopsy to diagnose Alzheimer's disease, we can use medical imaging
to measure brain glucose metabolism as a response biomarker.

{pmore}
Biomarkers can also serve as
{help adapt_glossary##def_riskfactor:risk factors} used to define a population
of interest.  For example, the APOE epsilon4 gene is a known risk factor for
Alzheimer's disease, and it can be used as a biomarker to define the target
population of a clinical trial.

{marker def_bisection}{...}
{phang}
{bf:bisection method}.
This method finds a root x of a function f(x) such that f(x) = 0 by repeatedly
subdividing an interval on which f(x) is defined until the change in
successive root estimates is within the requested tolerance and function f(.)
evaluated at the current estimate is sufficiently close to 0.

{marker def_blinding}{...}
{phang}
{bf:blinding}.
Blinding refers to clinical trials where the identity of the treatment is
hidden.  In an open-label trial, participants are told which treatment they
are receiving.  In a single-blinded trial, participants do not know which
treatment they receive, but the researchers administering the treatments and
the data analysts are unblinded, meaning they know which treatment each
participant receives.  If the study design of a blinded trial calls for the
{help adapt_glossary##def_exptrt:experimental treatment} to be compared with
no intervention, then the
{help adapt_glossary##def_controlgroup:control group} is given a
{help adapt_glossary##def_placebo:placebo} so that they do not know they are
members of the control group.  In a double-blinded trial, both the
participants and the researchers administering the treatments are blinded to
the identity of the treatments, and in a triple-blinded trial, even the data
analysts are blinded.

{marker def_boundary}{...}
{phang}
{bf:boundary} or {bf:bound}.
See {help adapt_glossary##def_stopbound:{it:stopping boundary}}.

{marker def_boundproc}{...}
{phang}
{bf:boundary-calculation procedure} or {bf:boundary-calculation method}.  In
the context of a {help adapt_glossary##def_groupseq:group sequential design},
the boundary-calculation procedure refers to the method used to create a
{help adapt_glossary##def_stopbound:stopping boundary}.  Boundary-calculation
procedures fall into two broad categories: classical stopping bounds and
{help adapt_glossary##def_errspend:error-spending} bounds.  Classical stopping
boundary critical values directly, while error-spending bounds define an
error-spending function that partitions type I or type II error between the
planned looks.  Also see
{help adapt_glossary##def_wt:{it:classical Wang–Tsiatis bounds}},
{help adapt_glossary##def_pocock:{it:classical Pocock bounds}},
{help adapt_glossary##def_obf:{it:classical O'Brien–Fleming bounds}},
{help adapt_glossary##def_errpocock:{it:error-spending Pocock bounds}},
{help adapt_glossary##def_errobf:{it:error-spending O'Brien–Fleming bounds}},
{help adapt_glossary##def_kd:{it:error-spending Kim–DeMets bounds}}, and
{help adapt_glossary##def_hsd:{it:error-spending Hwang–Shih–de Cani bounds}}.

{marker def_censored}{...}
{phang}
{bf:censored}, {bf:uncensored}, {bf:left-censored}, and {bf:right-censored}.
An observation is censored when the exact time of failure is not known, and it
is uncensored when the exact time of failure is known.

{pmore}
An observation is left-censored when the exact time of failure is not known;
it is merely known that the failure occurred before t_l.  Suppose that the
event of interest is becoming employed.  If a subject is already employed when
first interviewed, his outcome is left-censored.

{pmore}
An observation is right-censored when the time of failure is not known; it is
merely known that the failure occurred after t_r.  If a patient survives until
the end of a study, the patient's time of death is right-censored.

{pmore}
Also see {help adapt_glossary##admincensoring:{it:administrative censoring}}.

{marker def_clinicaltrial}{...}
{phang}
{bf:clinical trial}.
A clinical trial is an experiment testing the effect of a
{help adapt_glossary##def_exptrt:treatment} or procedure on human
{help adapt_glossary##def_particip:participants}.

{marker def_clinicaldiff}{...}
{phang}
{bf:clinically meaningful difference} or {bf:clinically meaningful effect} or
{bf:clinically significant difference}.
Clinically meaningful difference represents the magnitude of an effect of
interest that is of clinical importance.  What is meant by "clinically
meaningful" may vary from study to study.

{marker def_clinoutcome}{...}
{phang}
{bf:clinical outcome}.
The clinical outcome is an outcome that confers direct clinical benefit, such
as overall survival.  In practice, clinical outcomes are often expensive or
time consuming to measure, so
{help adapt_glossary##def_surendpoint:surrogate endpoints} are frequently
measured instead.  Also see {help adapt_glossary##def_endpoint:{it:endpoint}}
and {help adapt_glossary##def_target:{it:target parameter}}.

{marker def_compendpoint}{...}
{phang}
{bf:composite endpoint}.
Sometimes, when designing a
{help adapt_glossary##def_clinicaltrial:clinical trial}, there are multiple
{help adapt_glossary##def_endpoint:endpoints} of interest.  One solution is to
combine multiple endpoints into a single composite endpoint.  For example, a
clinical trial of a treatment for COVID-19 might use a composite endpoint such
as "death or intubation", where each participant's response is an indicator of
whether they died or were intubated.  Also see
{help adapt_glossary##def_binoutcome:{it:binary outcome}}.

{marker def_continregion}{...}
{phang}
{bf:continuation region}.
In {help adapt_glossary##def_groupseq:group sequential designs}, a
continuation region is defined as a set of values of a test statistic that
provide insufficient evidence to accept or reject the null hypothesis.  If the
test statistic from an
{help adapt_glossary##def_interimanalysis:interim analysis} of
{help adapt_glossary##def_clinicaltrial:clinical trial} data lies within the
continuation region, the trial will continue as planned (as opposed to
stopping early if the test statistic lies within the acceptance region or the
rejection region).  There is no continuation region at the final analysis,
because at this stage, the null hypothesis must be either accepted or
rejected.  Also see
{help adapt_glossary##def_acceptregion:{it:acceptance region}} and
{help adapt_glossary##def_rejregion:{it:rejection region}}.

{marker def_controlarm}{...}
{phang}
{bf:control arm}.
See {help adapt_glossary##def_controlgroup:{it:control group}}.

{marker def_controlgroup}{...}
{phang}
{bf:control group}.
A control group (or arm) comprises
{help adapt_glossary##def_particip:study participants} who are randomly
assigned to a group where they receive the
{help adapt_glossary##def_controltrt:control treatment}, which is either no
treatment or a standard treatment.  In
{help adapt_glossary##def_hyptesting:hypothesis testing}, this is usually the
reference group.  Also see
{help adapt_glossary##def_expgroup:{it:experimental group}}.

{marker def_controltrt}{...}
{phang}
{bf:control treatment}.
In a {help adapt_glossary##def_clinicaltrial:clinical trial}, the control
treatment is the reference treatment against which an experimental treatment
is judged.  If there are no existing treatments that are comparable with the
experimental treatment, then the
{help adapt_glossary##def_controlgroup:control group} will typically receive a
{help adapt_glossary##def_placebo:placebo}.  When a
{help adapt_glossary##def_soc:standard of care} exists, there is often an
ethical argument against using a placebo; in this case, an
{help adapt_glossary##def_activecontrol:active control} is used, in which
control-group participants receive the existing standard of care.  Also see
{help adapt_glossary##def_exptrt:{it:experimental treatment}}.

{marker def_critval}{...}
{phang}
{bf:critical value}.
In classical {help adapt_glossary##def_hyptesting:hypothesis testing}, a
critical value is a boundary of the rejection region.  In the context of a
{help adapt_glossary##def_groupseq:group sequential design}, there are two
types of critical values: efficacy critical values, which are boundaries of
the rejection region, and futility critical values, which are boundaries of
the acceptance region.  Also see 
{help adapt_glossary##def_effcritval:{it:efficacy critical values}} and
{help adapt_glossary##def_futcritval:{it:futility critical values}}.

{marker def_dmc}{...}
{phang}
{bf:Data Monitoring Committee (DMC)} or
{bf:Data and Safety Monitoring Committee (DSMC)} or
{bf:Data and Safety Monitoring Board (DSMB)}.
In the context of a {help adapt_glossary##def_clinicaltrial:clinical trial}, a
DMC is a panel of experts that is tasked with periodically reviewing data
collected by the trial.  The DMC will analyze data on safety concerns, such as
adverse events suffered by study participants, and the DMC will advise the
sponsor of the trial if the study is believed to pose unnecessary risk to
participants.  In
{help adapt_glossary##def_adaptdesign:adaptive clinical trials} that allow
stopping for efficacy or futility, the DMC will perform interim analyses of
incomplete trial data to evaluate the effectiveness of the
{help adapt_glossary##def_exptrt:experimental treatment}.  Not all clinical
trials require the use of a DMC.

{marker def_delta}{...}
{phang}
{bf:delta}.
Delta in the context of power and sample-size calculations, denotes the
effect size.  In the context of a
{help adapt_glossary##def_wt:Wang–Tsiatis efficacy or futility boundary},
capital Greek letter Delta represents the parameter of the boundary
calculation.  See
{mansection ADAPT gsboundsMethodsandformulasClassicalWTbounds:{it:Classical (Wang–Tsiatis) bounds}}
in {it:Methods and formulas} of {manhelp gsbounds ADAPT} for the formula.
Also see {help adapt_glossary##def_esize:{it:effect size}}.

{phang}
{bf:directional test}.
See {help adapt_glossary##def_onesided:{it:one-sided test}}.

{marker def_dropout}{...}
{phang}
{bf:dropout}.
Dropout is the withdrawal of {help adapt_glossary##def_particip:participants}
before the end of a study and leads to incomplete or missing data.
Also see {help adapt_glossary##withdrawal:{it:withdrawal}}.

{marker def_esize}{...}
{phang}
{bf:effect size}.
The effect size is the size of the
{help adapt_glossary##def_clinicaldiff:clinically meaningful difference}
between the treatments being compared, typically expressed as a quantity that
is independent of the unit of measure.  For example, in a
one-sample mean test, the effect size
is a standardized difference between the mean and its reference value.  In
other cases, the effect size may be measured as an
{help adapt_glossary##def_oddsratio:odds ratio} or a
{help adapt_glossary##def_riskratio:risk ratio}.  Also see
{help adapt_glossary##def_delta:{it:delta}}.

{marker def_efficacy}{...}
{phang}
{bf:efficacy} or {bf:clinical efficacy}.
Efficacy, the capacity to produce a desired result, is an important concept in
{help adapt_glossary##def_clinicaltrial:clinical trials}.  In the context of a
clinical trial, efficacy is quantified by measuring one or more
{help adapt_glossary##def_endpoint:endpoints}.  The efficacy of an
{help adapt_glossary##def_exptrt:experimental treatment} is most commonly
established by demonstrating that the experimental treatment compares
favorably against a {help adapt_glossary##def_controltrt:control treatment},
but in the case of single-arm clinical trials, the endpoint
from the group receiving the experimental treatment is compared against a
prespecified reference value.  In a clinical trial designed to demonstrate
efficacy, the null hypothesis is that the
experimental treatment lacks efficacy, and efficacy is established by
rejecting H_0.  Also see {help adapt_glossary##def_effbound:{it:efficacy boundaries}},
{help adapt_glossary##def_effstop:{it:efficacy stopping}}, and
{help adapt_glossary##def_futility:{it:futility}}.

{marker def_effbound}{...}
{phang}
{bf:efficacy boundaries} or {bf:efficacy bounds}.
In the context of {help adapt_glossary##def_groupseq:group sequential designs}
for clinical trials, efficacy bounds
are boundaries of the
{help adapt_glossary##def_rejregion:rejection region}.  If a
test statistic is equal to or more extreme
than the efficacy critical value, the
test statistic is within the rejection region and the
null hypothesis is rejected, allowing the
trial to be terminated for treatment efficacy.
Also see {help adapt_glossary##def_futbound:{it:futility boundaries}},
{help adapt_glossary##def_efficacy:{it:efficacy}}, and
{help adapt_glossary##def_effcritval:{it:efficacy critical values}}.

{marker def_effcritval}{...}
{phang}
{bf:efficacy critical values}.
Efficacy critical values define efficacy boundaries in a
{help adapt_glossary##def_groupseq:group sequential design}.  At each
look, a hypothesis test is conducted.  If the test statistic is a
{it:z} statistic, it is compared directly with the efficacy critical value; if
not, the {help adapt_glossary##def_siglevapproach:significance level approach} is used
to compare the {help adapt_glossary##def_siglevel:significance level} of the
test statistic with the significance level of the efficacy critical value.
Also see
{help adapt_glossary##def_effbound:{it:efficacy boundaries}}
and {help adapt_glossary##def_futcritval:{it:futility critical values}}.

{marker def_effstop}{...}
{phang}
{bf:efficacy stopping}.
In the context of
{help adapt_glossary##def_groupseq:group sequential designs} for
clinical trials, efficacy
stopping refers to the early termination of a clinical trial due to treatment
efficacy.  This occurs when the
test statistic calculated at an
{help adapt_glossary##def_interimanalysis:interim analysis} lies within
the {help adapt_glossary##def_rejregion:rejection region}, so the
null hypothesis is rejected.  Also see
{help adapt_glossary##def_efficacy:{it:efficacy}} and
{help adapt_glossary##def_futstop:{it:futility stopping}}.

{marker def_endpoint}{...}
{phang}
{bf:endpoint}.
The endpoint of a {help adapt_glossary##def_clinicaltrial:clinical trial} is
the target parameter that is used for hypothesis testing.  Often, the 
{help adapt_glossary##def_clinoutcome:clinical outcome} of interest is
difficult, time consuming, or expensive to measure, so a surrogate endpoint is
measured instead.  If there are multiple endpoints of interest, it is common
to combine them into a single composite endpoint or to designate a primary
endpoint that is used for sample-size determination.  Also see
{help adapt_glossary##def_surendpoint:{it:surrogate endpoint}} and
{help adapt_glossary##def_compendpoint:{it:composite endpoint}}.

{phang}
{bf:equal-allocation design}.
See {help adapt_glossary##def_balanced:{it:balanced design}}.

{marker def_errspend}{...}
{phang}
{bf:error-spending approach} or {bf:error-spending function}.
Instead of calculating
{help adapt_glossary##def_critval:boundary critical values}
directly, the error-spending approach to
{help adapt_glossary##def_groupseq:group sequential designs}
defines an error-spending function that partitions the
{help adapt_glossary##def_alpha:alpha} (for efficacy bounds) or
{help adapt_glossary##def_beta:beta} (for futility bounds) into per-look
probabilities of committing a :type I or type II error.  The critical value at
each look is calculated based on the error spent, and the critical value at a
look does not depend on critical values of future looks.

{marker def_errobf}{...}
{phang}
{bf:error-spending O'Brien–Fleming-style bound}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, one
technique for calculating efficacy or futility boundaries is to use an
error-spending O'Brien–Fleming-style bound.  Boundary critical values from an
error-spending O'Brien–Fleming-style bound are very similar to those of
classical O'Brien–Fleming bounds, but they are obtained using an
error-spending function.  Also see
{help adapt_glossary##def_obf:{it:O'Brien–Fleming bounds}} and
{help adapt_glossary##def_errspend:{it:error-spending approach}}.

{marker def_errpocock}{...}
{phang}
{bf:error-spending Pocock-style bound}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, one
technique for calculating efficacy or futility boundaries is to use an
error-spending Pocock-style bound.  Boundary critical values from an
error-spending Pocock-style bound are very similar to those of classical
Pocock bounds, but they are obtained using an error-spending function.  Also
see {help adapt_glossary##def_pocock:{it:Pocock bounds}} and
{help adapt_glossary##def_errspend:{it:error-spending approach}}.

{phang}
{bf:ESS}.
See {help adapt_glossary##def_ess:{it:expected sample size}}.

{marker def_exacttest}{...}
{phang}
{bf:exact test}.
An exact test is one for which the probability of observing the data under the
{help adapt_glossary##def_nullhyp:null hypothesis} is calculated directly,
often by enumeration.  Exact tests do not rely on any asymptotic approximations
and are therefore widely used with small datasets.  See
{manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion} and
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}.

{marker def_ess}{...}
{phang}
{bf:expected sample size (ESS)} or {bf:average sample number}.
In the context of a
{help adapt_glossary##def_groupseq:group sequential design}, the ESS is the
average sample size that would be required if the trial were to be repeated
many times with the same design and with a given
{help adapt_glossary##def_esize:effect size}.  The ESSs under the null and
alternative hypotheses are denoted ESS_0 and ESS_1, respectively.  Also see
{help adapt_glossary##def_maxss:{it:maximum sample size}}.

{marker def_exparm}{...}
{phang}
{bf:experimental arm}.
See {help adapt_glossary##def_expgroup:{it:experimental group}}.

{marker def_expgroup}{...}
{phang}
{bf:experimental group}.
An experimental group (or arm) is a group of
{help adapt_glossary##def_particip:participants} that receives a
{help adapt_glossary##def_exptrt:treatment} or procedure of interest defined
in a controlled experiment.  In
{help adapt_glossary##def_hyptesting:hypothesis testing}, this is usually a
comparison group.  Also see
{help adapt_glossary##def_controlgroup:{it:control group}}.

{marker def_expstudy}{...}
{phang}
{bf:experimental study}.
In an experimental study, as opposed to an observational study, the assignment
of participants to treatments is controlled by investigators.  For example, a
study that compares a new treatment with a standard treatment by assigning
each treatment to a group of participants is an experimental study.  Also see
{help adapt_glossary##def_obsstudy:{it:observational study}}.

{marker def_exptrt}{...}
{phang}
{bf:experimental treatment}.
In a {help adapt_glossary##def_clinicaltrial:clinical trial}, an experimental
treatment is a new treatment, such as a drug, medical device, or medical
procedure, that is being tested.  Typically, the experimental treatment is
compared with a {help adapt_glossary##def_controltrt:control treatment}, but
in the case of single-arm clinical trials, the
{help adapt_glossary##def_endpoint:endpoint} from the group receiving the
experimental treatment is compared with a prespecified reference value.  Also
see {help adapt_glossary##def_controltrt:{it:control treatment}}.

{marker def_failfun}{...}
{phang}
{bf:failure function}.
When analyzing {help adapt_glossary##def_tte:time-to-event data}, the failure
function is the probability of experiencing a failure event at or before time
t.  If we denote the time of failure as T, we can define the failure function
as the cumulative distribution function of T, where F(t) = Pr(T <= t).  The
probability density function of T is the derivative of the failure function
with respect to time, written as f(t) = partial F(t) / partial t.  Also see
{help adapt_glossary##def_hazfun:{it:hazard function}} and
{help adapt_glossary##def_survfun:{it:survivor function}}.

{marker def_famwise}{...}
{phang}
{bf:familywise error rate} or {bf:familywise type I error}.
When multiple  hypothesis tests are conducted, the familywise error rate is
the probability of committing a type I error during at least one test.  Also
see {help adapt_glossary##def_typeIerr:{it:type I error}} and 
{help adapt_glossary##def_famwisesig:{it:familywise significance level}}.

{marker def_famwisesig}{...}
{phang}
{bf:familywise significance level}.
When multiple hypothesis tests are conducted, the familywise significance
level is an upper bound to the familywise error rate.  Also see
{help adapt_glossary##def_siglevel:{it:significance level}} and
{help adapt_glossary##def_famwise:{it:familywise error rate}}.

{marker def_finitepopcorr}{...}
{phang}
{bf:finite population correction}.
When sampling is performed without replacement from a finite population, a
finite population correction is applied to the standard error of the estimator
to reduce sampling variance.

{phang}
{bf:Fisher–Irwin exact test}.
See {help adapt_glossary##def_fisher:{it:Fisher's exact test}}.

{marker def_fisher}{...}
{phang}
{bf:Fisher's exact test}.
Fisher's exact test is an
{help adapt_glossary##def_exacttest:exact small-sample test} of independence
between rows and columns in a
{help adapt_glossary##def_2x2table:2 x 2 contingency table}.  Conditional on
the marginal totals, the test statistic has a hypergeometric distribution
under the null hypothesis.  See
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions} and
{manhelp tabulate_twoway R:tabulate twoway}.

{marker def_fisherinfo}{...}
{phang}
{bf:Fisher information} or {bf:information}.
When estimating parameters from data, the Fisher information for those
parameters is a matrix that quantifies the precision with which the parameters
can be estimated from the data.  Technically, the Fisher information is the
expected value of the negative Hessian matrix of the log likelihood.  In the
context of {help adapt_glossary##def_clinicaltrial:clinical trials}, it is
common to conduct a {help adapt_glossary##def_hyptesting:hypothesis test} of a
single parameter, in which case the Fisher information is a scalar.  In this
case, a larger value of the Fisher information indicates that more is known
about the parameter (typically due to a larger sample size).  Also see
{help adapt_glossary##def_inforatio:{it:information ratio}}.

{marker def_fixdesign}{...}
{phang}
{bf:fixed-sample design (FSD)} or {bf:fixed study design} or
{bf:fixed-sample study design} or {bf:fixed design}.
A FSD is an experimental design where the sample size is
fixed.  See {manlink ADAPT GSD intro} for a comparison of FSD versus
{help adapt_glossary##def_groupseq:group sequential designs}.

{marker followupperiod}{...}
{phang}
{bf:follow-up period} or {bf:follow-up}.
The (minimum) follow-up period is the period after the last
{help adapt_glossary##def_particip:participant} entered the study until the
end of the study.  During the follow-up period, existing participants are under
observation and no new participants enter the study.  If T is the total
duration of a study and r is the accrual period of the study, then follow-up
period f is equal to T-r.  Also see
{help adapt_glossary##accrual_period:{it:accrual period}}.

{marker def_nfraction}{...}
{phang}
{bf:fractional sample size}.
Sample-size calculations that compute
sample size as a continuous quantity will often produce noninteger sample
sizes.  In practice, a fractional sample size must be rounded up to a whole
number of participants.  This rounding can cause
the {help adapt_glossary##def_attpower:attained power} to exceed the
requested power.  Also see
{help adapt_glossary##def_samplesize:{it:sample size}}.

{marker def_futility}{...}
{phang}
{bf:futility}.
Futility, defined as a lack of the ability to produce a desired result, has
particular importance in the context of a
{help adapt_glossary##def_clinicaltrial:clinical trial} designed to
demonstrate treatment {help adapt_glossary##def_efficacy:efficacy}.  In this
case, futility refers to the inability of the clinical trial to reject the
null hypothesis and demonstrate efficacy.  Clinical trials allowing for
futility stopping may be terminated early for futility if the result of an
interim analysis supports accepting the null hypothesis.  Also see
{help adapt_glossary##def_futbound:{it:futility boundaries}},
{help adapt_glossary##def_futstop:{it:futility stopping}}, and
{help adapt_glossary##def_efficacy:{it:efficacy}}.

{marker def_futbound}{...}
{phang}
{bf:futility boundaries} or {bf:futility bounds}.
In the context of
{help adapt_glossary##def_groupseq:group sequential designs} for
clinical trials, futility bounds are boundaries of the
{help adapt_glossary##def_acceptregion:acceptance region}.  If a test
statistic is less extreme than the futility critical value, the test statistic
is within the acceptance region and the null hypothesis can be accepted,
allowing the trial to be terminated for treatment futility.

{pmore}
There are two types of futility boundaries,
{help adapt_glossary##def_bindfut:binding futility boundaries} and
{help adapt_glossary##def_nobindfut:nonbinding futility boundaries}.  If the
test statistic at an
{help adapt_glossary##def_interimanalysis:interim analysis} crosses a binding
futility boundary, the trial must be stopped for futility; otherwise, it risks
overrunning the specified
{help adapt_glossary##def_siglevel:significance level}.  If a nonbinding
futility boundary is used, the
{help adapt_glossary##def_famwise:familywise type I error} is controlled even
if the trial continues after crossing the futility boundary.  Also see
{help adapt_glossary##def_effbound:{it:efficacy boundaries}}.

{marker def_futcritval}{...}
{phang}
{bf:futility critical values}.
Futility critical values define
{help adapt_glossary##def_futbound:futility boundaries} in a
{help adapt_glossary##def_groupseq:group sequential design}.  At each
{help adapt_glossary##def_look:look}, a 
{help adapt_glossary##def_hyptesting:hypothesis test} is conducted.  If the
{help adapt_glossary##def_teststat:test statistic} is a
{help adapt_glossary##def_zstat:{it:z} statistic}, it is compared directly
with the futility critical value; if not, the
{help adapt_glossary##def_siglevapproach:significance level approach} is used
to compare the {help adapt_glossary##def_siglevel:significance level} of the
test statistic to the significance level of the futility critical value.  Also
see {help adapt_glossary##def_futbound:{it:futility boundaries}} and
{help adapt_glossary##def_effcritval:{it:efficacy critical values}}.

{marker def_futstop}{...}
{phang}
{bf:futility stopping}.
In the context of
{help adapt_glossary##def_groupseq:group sequential designs} for
clinical trials, futility
stopping refers to the early termination of a clinical trial due to treatment
futility, often described as "abandoning a lost cause".  This occurs when the
test statistic calculated at an
{help adapt_glossary##def_interimanalysis:interim analysis} lies within
the {help adapt_glossary##def_acceptregion:acceptance region}
and the null hypothesis is accepted.
Also see {help adapt_glossary##def_futility:{it:futility}} and
{help adapt_glossary##def_effstop:{it:efficacy stopping}}.

{marker def_gst}{...}
{phang}
{bf:group sequential clinical trial} or {bf:group sequential trial}.
A group sequential clinical trial is a 
{help adapt_glossary##def_clinicaltrial:clinical trial} that uses a group
sequential design.  Also see
{help adapt_glossary##def_groupseq:{it:group sequential design (GSD)}}.

{marker def_groupseq}{...}
{phang}
{bf:group sequential design (GSD)}.
A GSD is an experimental design where the sample size is not fixed in
advance, and preplanned interim analyses of the partial dataset are conducted
(typically during the accrual period) to allow early stopping for
{help adapt_glossary##def_effstop:efficacy} or
{help adapt_glossary##def_futstop:futility}.  GSDs are
frequently used in
{help adapt_glossary##def_clinicaltrial:clinical trials}.

{phang}
{bf:GSD}.
See {help adapt_glossary##def_groupseq:{it:group sequential design (GSD)}}.

{marker def_hazfun}{...}
{phang}
{bf:hazard function}.
When analyzing {help adapt_glossary##def_tte:time-to-event data}, the hazard
function at time t is the instantaneous rate of failure at time t, conditional
on survival until time t.  The hazard function is written as h(t) = f(t)/S(t),
where f(t) is the derivative of the
failure function with respect to time,
written as f(t) = partial F(t) / partial t, and S(t) is the
survivor function.  Also see
{help adapt_glossary##def_failfun:{it:failure function}} and
{help adapt_glossary##def_survfun:{it:survivor function}}.

{marker def_hazratio}{...}
{phang}
{bf:hazard ratio} and {bf:log hazard-ratio}.
The hazard ratio is the ratio of the hazard functions of two different
populations.  If the hazard functions are proportional, then h_2(t) = Delta
h_1(t) for all t or, equivalently, S_2(t) = {S_1(t)}^Delta.  Here h_1(t) and
h_2(t) are the hazard functions for the control group and the experimental
group, respectively; Delta is the hazard ratio; and S_1(t) and S_2(t) are the
{help adapt_glossary##def_survfun:survivor functions} of the control and the
experimental groups, respectively.

{pmore}
The log hazard-ratio is the natural logarithm of the hazard ratio.  If a
{mansection ST ststestRemarksandexamplesThelog-ranktest:log-rank test} is used
to compare the survivor functions of the two populations, under the
proportional-hazards assumption the null hypothesis is H_0: Delta = 1 or,
equivalently, H_0: ln(Delta) = 0.  See {helpb gsdesign logrank}.

{pmore}
Also see {help adapt_glossary##def_hazfun:{it:hazard function}} and
{help adapt_glossary##def_tte:{it:time-to-event data}}.

{marker def_hsd}{...}
{phang}
{bf:Hwang–Shih–de Cani bound} or {bf:error-spending Hwang–Shih–de Cani bound}
or {bf:Hwang–Shih–de Cani design}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, one
technique for calculating efficacy or futility boundaries is to use an
error-spending Hwang–Shih–de Cani design.  Hwang–Shih–de Cani bounds are
defined by an error-spending function indexed by parameter gamma, and smaller
values of gamma yield bounds that are more conservative at early looks.  Also
see {help adapt_glossary##def_errspend:{it:error-spending approach}}.

{marker def_hyp}{...}
{phang}
{bf:hypothesis}.
A hypothesis is a statement about a population parameter of interest.

{marker def_hyptesting}{...}
{phang}
{bf:hypothesis testing} or {bf:hypothesis test}.
This method of inference evaluates the validity of a
{help adapt_glossary##def_hyp:hypothesis} based on a sample from the
population.  See
{mansection PSS-2 Intro(power)RemarksandexamplesHypothesistesting:{it:Hypothesis testing}} in
{it:Remarks and examples} of {manlink PSS-2 Intro (power)}.

{marker def_infofrac}{...}
{phang}
{bf:information fraction}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, the
information fraction is the proportion of the
{help adapt_glossary##def_maxinfo:maximum information} that has been collected
at the time of a scheduled look at the
clinical trial data.  In most cases, the information fraction is the
proportion of the {help adapt_glossary##def_maxss:maximum sample size} that
has been collected.  For time-to-event data,
the information fraction is the proportion of the total number of failure
events that have been observed, not the total number of
study participants.

{marker def_inforatio}{...}
{phang}
{bf:information ratio}.
In the context of a
{help adapt_glossary##def_gst:group sequential clinical trial}, the
information ratio is the ratio of the
{help adapt_glossary##def_maxinfo:maximum information} of the group sequential
trial to the {help adapt_glossary##def_fisherinfo:Fisher information} of an
equivalent {help adapt_glossary##def_fixdesign:fixed study design}.  In most
cases, this is the ratio of the
{help adapt_glossary##def_maxss:maximum sample size} of the group sequential
trial to the sample size of the fixed design, but for trials with
time-to-event endpoints, the information ratio corresponds to the ratio of the
maximum number of failure events observed in the group sequential trial to the
number of failures observed in a fixed-design trial.

{marker def_interimanalysis}{...}
{phang}
{bf:interim analysis} or {bf:interim look}.
In the context of an
{help adapt_glossary##def_adaptdesign:adaptive clinical trial}, an interim
look is an analysis of trial data that is conducted while the trial is still
under way and before the {help adapt_glossary##def_maxss:maximum sample size}
has been reached.

{marker def_kd}{...}
{phang}
{bf:Kim–DeMets bound} or {bf:error-spending Kim–DeMets bound} or
{bf:Kim–DeMets design}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, one
technique for calculating efficacy or futility boundaries is to use an
error-spending Kim–DeMets design.  Kim–DeMets bounds are defined by an
error-spending function indexed by parameter rho, and larger values of rho
yield bounds that are more conservative at early looks.  Also see
{help adapt_glossary##def_errspend:{it:error-spending approach}}.

{marker def_lrtest}{...}
{phang}
{bf:likelihood-ratio test}.
The likelihood-ratio test is one of the three classical testing procedures
used to compare the fit of two models, one of which, the constrained model, is
nested within the full (unconstrained) model.  Under the
{help adapt_glossary##def_nullhyp:null hypothesis}, the constrained model fits
the data as well as the full model.  The likelihood-ratio test requires one to
determine the maximal value of the log-likelihood function for both the
constrained and the full models.  See
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions} and
{manhelp lrtest R}.

{marker def_look}{...}
{phang}
{bf:look}.
In the context of a
{help adapt_glossary##def_gst:group sequential clinical trial}, a look is an
analysis of the clinical trial data that has been collected up to that point.
Looks conducted while the trial is still collecting data are called
interim looks, and the final look
is performed when data from the
{help adapt_glossary##def_maxss:maximum sample size} have been collected.
Also see
{help adapt_glossary##def_interimanalysis:{it:interim analysis}}.

{marker losstofollowup}{...}
{phang}
{bf:loss to follow-up}.
{help adapt_glossary##def_particip:Participants} are lost to follow-up if they
do not complete the course of the study for reasons unrelated to the event of
interest.  For example, loss to follow-up occurs if participants move to a
different area or decide to no longer participate in a study.  Loss to
follow-up should not be confused with administrative censoring.  If
participants are lost to follow-up, the information about the outcome those
participants would have experienced at the end of the study, had they
completed the study, is unavailable.  Also see
{help adapt_glossary##withdrawal:{it:withdrawal}},
{help adapt_glossary##admincensoring:{it:administrative censoring}}, and
{help adapt_glossary##followupperiod:{it:follow-up period}}.

{phang}
{bf:lower one-sided test} or {bf:lower one-tailed test}.
A lower one-sided test is a one-sided test of a scalar parameter in which the
alternative hypothesis is lower one-sided, meaning that the alternative
hypothesis states that the parameter is less than the value conjectured under
the null hypothesis.  Also see
{mansection PSS-2 Intro(power)Remarksandexamplesonevstwo:{it:One-sided test versus two-sided test}}
in {it:Remarks and examples} of {manlink PSS-2 Intro (power)}.

{marker def_maxinfo}{...}
{phang}
{bf:maximum information}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, the
maximum information is the
{help adapt_glossary##def_fisherinfo:Fisher information} of the parameter
estimated during the hypothesis test,
calculated at the {help adapt_glossary##def_maxss:maximum sample size}.  Also
see {help adapt_glossary##def_infofrac:{it:information fraction}}.

{marker def_maxss}{...}
{phang}
{bf:maximum sample size}.
In a clinical trial following an
{help adapt_glossary##def_adaptdesign:adaptive design}, the
sample size of the trial is often
not fixed in advance.  However, in many adaptive designs, such as
{help adapt_glossary##def_groupseq:group sequential designs}, the
maximum possible sample size can be calculated before the study begins.
Also see {help adapt_glossary##def_ess:{it:expected sample size}} and
{help adapt_glossary##def_samplesize:{it:sample size}}.

{phang}
{bf:nominal alpha} or {bf:nominal significance level}.
This is a desired or requested significance level.  Also see
{help adapt_glossary##def_famwisesig:{it:familywise significance level}}.

{marker def_nobindfut}{...}
{phang}
{bf:nonbinding futility boundaries} or {bf:nonbinding futility bounds}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}
with nonbinding futility bounds, if the test statistic at an 
{help adapt_glossary##def_interimanalysis:interim analysis} crosses the
{help adapt_glossary##def_futbound:futility boundary}, the trial may be
stopped for futility or continued without risk of overrunning the specified
significance level.  Group sequential designs with nonbinding futility bounds
use the same {help adapt_glossary##def_effcritval:efficacy critical values} as
equivalent group sequential designs without futility stopping.  Also see
{help adapt_glossary##def_bindfut:{it:binding futility boundaries}}.

{marker def_noninferior}{...}
{phang}
{bf:noninferiority trial}.
A noninferiority trial is a
{help adapt_glossary##def_clinicaltrial:clinical trial} where the goal is to
determine whether the experimental treatment is unacceptably inferior to the
control (or comparator) treatment, which is almost always an
{help adapt_glossary##def_activecontrol:active control}.  If the experimental
treatment has some advantageous characteristics (for example, it produces
fewer side effects than the control, is less expensive, or is easier to
administer), practitioners might prefer the experimental treatment even if it
is not more efficacious than the control.

{pmore}
When designing a noninferiority trial, researchers define a noninferiority
margin, denoted as {help adapt_glossary##def_delta:delta}, to
quantify an acceptable reduction in
{help adapt_glossary##def_efficacy:efficacy}.  The null hypothesis in a
noninferiority trial is that the effect of the control treatment beats the
effect of the experimental treatment by a margin of delta or more; the
one-sided alternative hypothesis is that the effect of the control treatment
does not beat the effect of the experimental treatment by a margin of at least
delta.  For example, if the endpoint is a population mean and an upper
one-sided test is desired, delta will be < 0 and the null and
alternative hypotheses can be written as H_0: mu_e - mu_c <= delta
and H_a: mu_e - mu_c > delta, where mu_e is the mean response of the
experimental group and mu_c is the mean response of the control group.
Also see the related {help adapt_glossary##def_ssuperior:{it:substantial superiority trial}}.

{marker def_nullhyp}{...}
{phang}
{bf:null hypothesis}.
In {help adapt_glossary##def_hyptesting:hypothesis testing}, the null
hypothesis typically represents the conjecture that one is attempting to
disprove.  Often, the null hypothesis is that a treatment has no effect or
that a statistic is equal across populations.

{marker def_obf}{...}
{phang}
{bf:O'Brien–Fleming bounds} or {bf:classical O'Brien–Fleming bounds} or
{bf:O'Brien–Fleming design}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, one
technique for calculating efficacy or futility boundaries is to use an
O'Brien–Fleming design.  O'Brien–Fleming efficacy bounds are characterized by
being extremely conservative at early looks.  O'Brien–Fleming bounds are a
special case of classical Wang–Tsiatis bounds with parameter Delta = 0.  Also
see {help adapt_glossary##def_wt:{it:Wang–Tsiatis bounds}}.

{marker def_obsstudy}{...}
{phang}
{bf:observational study.}
In an observational study, as opposed to an experimental study, the assignment
of participants to treatments happens naturally and is thus beyond the control
of investigators.  Investigators can only observe participants and measure
their characteristics.  For example, a study that evaluates the effect of
exposure of children to household pesticides is an observational study.  Also
see {help adapt_glossary##def_expstudy:{it:experimental study}}.

{phang}
{bf:observed level of significance}.
See {help adapt_glossary##def_pvalue:{it:p-value}}.

{marker def_oddsratio}{...}
{phang}
{bf:odds} and {bf:odds ratio}.
The odds in favor of an event are Odds = p/(1-p), where p is the probability
of the event.  Thus, if p = 0.2, the odds are 0.25, and if p = 0.8, the odds are
4.

{pmore}
The log of the odds is ln(Odds) = logit(p) = ln{p/(1-p)}, and logistic
regression models, for instance, fit ln(Odds) as a linear function of the
covariates.

{pmore}
The odds ratio is a ratio of two odds:  Odds_2 /Odds_1.  The individual odds
that appear in the ratio are usually for an
{help adapt_glossary##def_expgroup:experimental group} and a
{help adapt_glossary##def_controlgroup:control group} or for two different
demographic groups.

{marker def_onesampletest}{...}
{phang}
{bf:one-sample test}.
A one-sample test compares a parameter of interest from one sample to a
reference value.  For example, a one-sample mean test compares a mean of the
sample against a reference value.

{marker def_onesided}{...}
{phang}
{bf:one-sided test} or {bf:one-tailed test}.
A one-sided test is a hypothesis test of a scalar parameter in which the
alternative hypothesis is one-sided, meaning that the alternative hypothesis
states that the parameter is either less than or greater than the value
conjectured under the null hypothesis, but not both.  Also see
{mansection PSS-2 Intro(power)Remarksandexamplesonevstwo:{it:One-sided test versus two-sided test}}
in {it:Remarks and examples} of {manlink PSS-2 Intro (power)}.

{marker def_overallsig}{...}
{phang}
{bf:overall significance level}.
See {help adapt_glossary##def_famwisesig:{it:familywise significance level}}.

{marker def_pchi2}{...}
{phang}
{bf:Pearson's chi-squared test}.
In the context of a {help adapt_glossary##def_clinicaltrial:clinical trial},
Pearson's chi-squared test is commonly used to test whether the observed event
counts in a contingency table are consistent with the null hypothesis.  See
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}.  Also see
{help adapt_glossary##def_2x2table:{it: 2 x 2 contingency tables}}.

{marker def_placebo}{...}
{phang}
{bf:placebo} or {bf:sham treatment}.
In a {help adapt_glossary##def_clinicaltrial:clinical trial}, a placebo is an
inactive treatment, such as a sugar pill, that is designed to look like the
{help adapt_glossary##def_exptrt:experimental treatment}.  In studies of
medical procedures, the term {it:sham treatment} is often used.  Typically,
study participants receiving a placebo are
{help adapt_glossary##def_blinding:blinded}, meaning that they are not told
whether they are receiving the placebo or the experimental treatment.  Also
see {help adapt_glossary##def_soc:{it:standard of care}}.

{marker def_placebocontrol}{...}
{phang}
{bf:placebo control}.
In a {help adapt_glossary##def_clinicaltrial:clinical trial}, a placebo
control is a control group that
receives a {help adapt_glossary##def_placebo:placebo} instead of an
{help adapt_glossary##def_activecontrol:active control}.

{marker def_pocock}{...}
{phang}
{bf:Pocock bounds} or {bf:classical Pocock bounds} or {bf:Pocock design}.
In a {help adapt_glossary##def_gst:group sequential clinical trial},
one technique for calculating efficacy or futility boundaries is to use a
Pocock design.  Pocock efficacy bounds are characterized by using the same
critical value at all looks.  Pocock bounds are a special case of classical
Wang–Tsiatis bounds with parameter Delta = 0.5.  Also see
{help adapt_glossary##def_wt:{it:Wang–Tsiatis bounds}}.

{phang}
{bf:population parameter}.
See {help adapt_glossary##def_target:{it:target parameter}}.

{marker def_power}{...}
{phang}
{bf:power}.
The power of a test is the probability of correctly rejecting the
{help adapt_glossary##def_nullhyp:null hypothesis} when it is false.  It is
often denoted as 1-beta in the statistical literature, where beta is the
{help adapt_glossary##def_prtypeIIerr:type II error probability}.  Commonly
used values for power are 80% and 90%.  See {manlink PSS-2 Intro (power)} for
more details about power.

{marker def_pss}{...}
{phang}
{bf:power and sample-size (PSS) analysis}.
Power and sample-size analysis investigates the optimal allocation of study
resources to increase the likelihood of the successful achievement of a study
objective.  The focus of power and sample-size analysis is on studies that use
{help adapt_glossary##def_hyptesting:hypothesis testing} for inference.  Power
and sample-size analysis provides an estimate of the
{help adapt_glossary##def_samplesize:sample size} required to achieve the
desired {help adapt_glossary##def_power:power} of a test in a future study.
See {manlink PSS-2 Intro (power)}.

{marker def_prtypeIerr}{...}
{phang}
{bf:probability of a type I error}.
This is the probability of committing a type I error and incorrectly rejecting
the null hypothesis.  Also see
{help adapt_glossary##def_typeIerr:{it:type I error}} and
{help adapt_glossary##def_siglevel:{it:significance level}}.

{marker def_prtypeIIerr}{...}
{phang}
{bf:probability of a type II error}.
This is the probability of committing a type II error and incorrectly
accepting the null hypothesis.  Common values for the probability of a type II
error are 0.1 and 0.2 or, equivalently, 10% and 20%.  Also see
{help adapt_glossary##def_typeIIerr:{it:type II error}},
{help adapt_glossary##def_beta:{it:beta}}, and
{help adapt_glossary##def_power:{it:power}}.

{phang}
{bf:PSS analysis}.
See {help adapt_glossary##def_pss:{it:power and sample-size (PSS) analysis}}.

{marker def_pvalue}{...}
{phang}
{bf:p-value}.
The {it:p}-value is the probability of obtaining a test statistic as extreme
as or more extreme than the one observed in a sample assuming the null
hypothesis is true.

{marker def_rct}{...}
{phang}
{bf:randomized controlled trial (RCT)}.
In this {help adapt_glossary##def_expstudy:experimental study}, treatments are
randomly assigned to two or more groups of participants, one of which is a
{help adapt_glossary##def_controlgroup:control group}.

{marker def_recruitment}{...}
{phang}
{bf:recruitment period} or {bf:recruitment}.
See {help adapt_glossary##accrual_period:{it:accrual period}}.

{marker def_rejregion}{...}
{phang}
{bf:rejection region}.
In {help adapt_glossary##def_hyptesting:hypothesis testing},
a rejection region is a set of values of a test statistic for which the null
hypothesis can be rejected.  In the context of a
{help adapt_glossary##def_groupseq:group sequential design}, a trial can be
terminated early for {help adapt_glossary##def_efficacy:efficacy} if the test
statistic falls within the rejection region during an interim analysis.  Also
see {help adapt_glossary##def_acceptregion:{it:acceptance region}} and
{help adapt_glossary##def_continregion:{it:continuation region}}.

{phang}
{bf:relative risk}.
See {help adapt_glossary##def_riskratio:{it:risk ratio}}.

{marker def_riskdiff}{...}
{phang}
{bf:risk difference}.
A risk difference is defined as the probability of an event occurring when a
{help adapt_glossary##def_riskfactor:risk factor} is increased by one unit
minus the probability of the event occurring without the increase in the risk
factor.

{pmore}
When the risk factor is binary, the risk difference is the probability of the
outcome when the risk factor is present minus the probability when the risk
factor is not present.

{pmore}
When one compares two populations, a risk difference is defined as a
difference between the probabilities of an event in the two groups.  It is
typically a difference between the probability in the comparison group or
{help adapt_glossary##def_expgroup:experimental group} and the probability in
the reference group or {help adapt_glossary##def_controlgroup:control group}.

{marker def_riskfactor}{...}
{phang}
{bf:risk factor}.
A risk factor is a variable that is associated with an increased or decreased
probability of an outcome.

{marker def_riskratio}{...}
{phang}
{bf:risk ratio} or {bf:relative risk}.
A risk ratio, also called a relative risk, measures the increase in the
likelihood of an event occurring when a
{help adapt_glossary##def_riskfactor:risk factor} is increased by one unit.
It is the ratio of the probability of the event when the risk factor is
increased by one unit over the probability without that increase.

{pmore}
When the risk factor is binary, the risk ratio is the ratio of the probability
of the event when the risk factor occurs over the probability when the risk
factor does not occur.

{pmore}
When one compares two populations, a risk ratio is defined as a ratio of the
probabilities of an event in the two groups.  It is typically a ratio of the
probability in the comparison group or
{help adapt_glossary##def_expgroup:experimental group} to the probability in
the reference group or {help adapt_glossary##def_controlgroup:control group}.

{marker def_samplesize}{...}
{phang}
{bf:sample size}.
This is the number of {help adapt_glossary##def_particip:participants} in a
sample.  In a clinical trial with time-to-event data, the effective sample
size is the number of events observed.  In this case, sample-size calculations
will determine the number of events that must be observed to achieve the
specified {help adapt_glossary##def_power:power}.  If
{help adapt_glossary##admincensoring:administrative censoring}, loss to
follow-up, or withdrawal are expected, the total required sample size can be
estimated and will be larger than the number of events observed.  Also see
{help adapt_glossary##def_ess:{it:expected sample size}},
{help adapt_glossary##def_nfraction:{it:fractional sample size}}, and
{help adapt_glossary##def_maxss:{it:maximum sample size}}.

{marker def_sampsideterm}{...}
{phang}
{bf:sample-size determination}.
This pertains to the computation of a
{help adapt_glossary##def_samplesize:sample size} given
{help adapt_glossary##def_power:power} and
{help adapt_glossary##def_esize:effect size} and any other study
parameters.

{marker def_sampsiratio}{...}
{phang}
{bf:sample-size ratio}.
The ratio of the {help adapt_glossary##def_expgroup:experimental-group} sample
size relative to the {help adapt_glossary##def_controlgroup:control-group}
sample size, n_2/n_1.

{marker def_sattw}{...}
{phang}
{bf:Satterthwaite's t test}.
Satterthwaite's {it:t} test is a modification of the
{help adapt_glossary##def_ttest:two-sample {it:t} test} to account for unequal
variances in the two populations.  See
{manhelp gsdesign_twomeans ADAPT:gsdesign twomeans} for an example and see
{mansection PSS-2 powertwomeansMethodsandformulas:{it:Methods and formulas}}
of {manhelp power_twomeans PSS-2:power twomeans} for formulas.

{marker def_scoretest}{...}
{phang}
{bf:score test}.
A score test, also known as a Lagrange multiplier test, is one of the three
classical testing procedures used to compare the fit of two models, one of
which, the constrained model, is nested within the full (unconstrained) model.
The null hypothesis is that the constrained model fits the data as well as the
full model.  The score test only requires one to fit the constrained model.
See {manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion} and
{manhelp prtest R}.

{marker def_sensanalysis}{...}
{phang}
{bf:sensitivity analysis}.
Sensitivity analysis investigates the effect of varying study parameters on
power, sample size, and other components of a
study.  The true values of study parameters are usually unknown, and
{help adapt_glossary##def_pss:analyses of power and sample size} use best
guesses for these values.  It is therefore important to evaluate the
sensitivity of the computed power or sample size in response to changes in
study parameters.

{marker def_siglevel}{...}
{phang}
{bf:significance level}.
In {help adapt_glossary##def_hyptesting:hypothesis testing}, the significance
level alpha is an upper bound for the probability of a type I error.  Also see
{help adapt_glossary##def_alpha:{it:alpha}},
{help adapt_glossary##def_prtypeIerr:{it:probability of a type I error}}, and
{help adapt_glossary##def_famwisesig:{it:familywise significance level}}.

{marker def_siglevapproach}{...}
{phang}
{bf:significance level approach}.
The efficacy and futility critical values from a
{help adapt_glossary##def_groupseq:group sequential design} are intended to
be compared with {it:z} statistics.  If the test statistic used does not
follow a standard normal distribution under the null hypothesis, the
significance level approach is used to compare the significance level of the
test statistic against the significance level of the efficacy critical value.
This is done by comparing the {it:p}-value of the test statistic against the
{it:p}-value corresponding to the efficacy or futility critical value.  See
{mansection ADAPT gsboundsMethodsandformulasSignificancelevelapproach:{it:Significance level approach}}
in {it:Methods and formulas} of {manhelp gsbounds ADAPT} for
details.

{marker def_singlearm}{...}
{phang}
{bf:single-arm trial}.
A single-arm {help adapt_glossary##def_clinicaltrial:clinical trial} is a
trial where all study participants receive the
{help adapt_glossary##def_exptrt:experimental treatment}.  Because there is no
control group, the endpoint is compared with a prespecified reference value.
Also see {help adapt_glossary##def_twoarm:{it:two-arm trial}}.

{phang}
{bf:size of test}.
See {help adapt_glossary##def_siglevel:{it:significance level}}.

{marker def_soc}{...}
{phang}
{bf:standard of care}.
The standard of care is the medically accepted first-line treatment for a
disease or condition.  In a
{help adapt_glossary##def_clinicaltrial:clinical trial} of a treatment
for a condition where there is a recognized standard of care, it is common to
compare the experimental treatment to an active control consisting of
participants who receive the standard of care.  Also see
{help adapt_glossary##def_activecontrol:{it:active control}} and
{help adapt_glossary##def_placebo:{it:placebo}}.

{marker def_stopbound}{...}
{phang}
{bf:stopping boundary}.
A stopping boundary is a set of
{help adapt_glossary##def_critval:critical values} that define an
efficacy or futility boundary.  Also see
{help adapt_glossary##def_stoprule:{it:stopping rule}},
{help adapt_glossary##def_effbound:{it:efficacy boundaries}}, and
{help adapt_glossary##def_futbound:{it:futility boundaries}}.

{marker def_stoprule}{...}
{phang}
{bf:stopping rule}.
In the context of a
{help adapt_glossary##def_gst:group sequential clinical trial}, a
stopping rule refers to an efficacy or futility boundary that allows the trial
to be terminated before data from the
{help adapt_glossary##def_maxss:maximum sample size} have been
collected.  This occurs when the test statistic at an interim analysis crosses
the efficacy or futility boundary, leading to the rejection or acceptance of
the null hypothesis.  Also see
{help adapt_glossary##def_effstop:{it:efficacy stopping}} and
{help adapt_glossary##def_futstop:{it:futility stopping}}.

{marker def_particip}{...}
{phang}
{bf:study participant}.
Human subjects who volunteer to join a
{help adapt_glossary##def_clinicaltrial:clinical trial} are known as study
participants.

{marker def_ssuperior}{...}
{phang}
{bf:substantial superiority trial} or {bf:superiority trial}.
A substantial superiority trial is a
{help adapt_glossary##def_clinicaltrial:clinical trial} where the goal is to
determine whether the {help adapt_glossary##def_exptrt:experimental treatment}
is substantially superior to the
{help adapt_glossary##def_controlgroup:control treatment}.  This is done by
defining a clinically relevant superiority margin, denoted as
{help adapt_glossary##def_delta:delta}, before the trial begins.  The
one-sided alternative hypothesis is that the effect of the experimental
treatment beats the effect of the control treatment by a margin greater than
delta; the null hypothesis is that it does not.  For example, if the endpoint
is a population mean and an upper one-sided test is desired, delta will be > 0
and the null and alternative hypotheses can be written as H_0: mu_e - mu_c <=
delta and H_a: mu_e - mu_c > delta, where mu_e is the mean response of the
experimental group and mu_c is the mean response of the control (or
comparator) group.  Also see related concept 
{help adapt_glossary##def_noninferior:{it:noninferiority trial}}.

{marker def_surendpoint}{...}
{phang}
{bf:surrogate endpoint}.
When the {help adapt_glossary##def_clinoutcome:clinical outcome} of
interest is too difficult, time consuming, or expensive to measure, clinical
trials often use a surrogate endpoint as their
{help adapt_glossary##def_target:target parameter}.  A surrogate
endpoint is an endpoint that is known to be associated with the clinical
outcome of interest but is easier to measure.  Many clinical trials use
{help adapt_glossary##def_biomarker:biomarkers} as surrogate endpoints.
Also see {help adapt_glossary##def_endpoint:{it:endpoint}}.

{marker def_survfun}{...}
{phang}
{bf:survivor function}.
When analyzing {help adapt_glossary##def_tte:time-to-event data}, the
survivor function is defined as the probability of surviving beyond time t.
If we denote the time of failure as T, we can define the survivor function as
S(t) = Pr(T>t) = 1 - F(t), where F(t) is the failure function.  Also see
{help adapt_glossary##def_hazfun:{it:hazard function}} and 
{help adapt_glossary##def_failfun:{it:failure function}}.

{marker def_ttest}{...}
{phang}
{bf:t test}.
A {it:t} test is a test for which the sampling distribution of the
{help adapt_glossary##def_teststat:test statistic} is a Student's {it:t}
distribution.

{pmore}
A {help adapt_glossary##def_onesampletest:one-sample} {it:t} test is used to
test whether the mean of a population is equal to a specified value when the
variance must also be estimated.  The test statistic follows Student's {it:t}
distribution with N-1 degrees of freedom, where N is the sample size.

{pmore}
A {help adapt_glossary##def_twosample:two-sample} {it:t} test is used to test
whether the means of two populations are equal when the variances of the
populations must also be estimated.  When the two populations' variances are
unequal, a modification to the standard two-sample {it:t} test is used; see
{help adapt_glossary##def_sattw:{it:Satterthwaite's t test}}.

{marker def_target}{...}
{phang}
{bf:target parameter}.
In {help adapt_glossary##def_pss:power and sample-size analysis}, the target
parameter is the parameter of interest or the parameter in the study about
which hypothesis tests are conducted.
Also see {help adapt_glossary##def_endpoint:{it:endpoint}}.

{marker def_teststat}{...}
{phang}
{bf:test statistic}.
In {help adapt_glossary##def_hyptesting:hypothesis testing}, a test statistic
is a function of the sample that does not depend on any unknown parameters.

{marker def_tte}{...}
{phang}
{bf:time-to-event data} or {bf:survival data}.
Time-to-event data, also known as survival data, are collected from
{help adapt_glossary##def_clinicaltrial:clinical trials} where the
endpoint is the amount of time elapsed before a participant experiences a
failure event.  See {manhelp gsdesign_logrank ADAPT:gsdesign logrank}.

{marker def_twoarm}{...}
{phang}
{bf:two-arm trial}.
A two-arm {help adapt_glossary##def_clinicaltrial:clinical trial} is a trial
where participants are assigned to one of two treatment groups.  Typically,
one group is an
{help adapt_glossary##def_expgroup:experimental group} and the other is a
{help adapt_glossary##def_controlgroup:control group}.  Also see
{help adapt_glossary##def_singlearm:{it:single-arm trial}}.

{marker def_twosample}{...}
{phang}
{bf:two-sample test}.
A two-sample test is used to test whether the parameters of interest of the
two independent populations are equal, for example, a two-sample test of
means, proportions, or hazard ratios.  See
{manhelp gsdesign_twomeans ADAPT:gsdesign twomeans},
{manhelp gsdesign_twoproportions ADAPT:gsdesign twoproportions}, and
{manhelp gsdesign_logrank ADAPT:gsdesign logrank}.

{marker def_twosided}{...}
{phang}
{bf:two-sided test} or {bf:two-tailed test}.
A two-sided test is a {help adapt_glossary##def_hyptesting:hypothesis test} of
a parameter in which the alternative hypothesis is the complement of the null
hypothesis.  In the context of a test of a scalar parameter, the alternative
hypothesis states that the parameter is less than or greater than the value
conjectured under the null hypothesis.

{marker def_typeIerr}{...}
{phang}
{bf:type I error}.
The type I error of a test is the error of rejecting the
{help adapt_glossary##def_nullhyp:null hypothesis} when it is true.  Also see
{help adapt_glossary##def_prtypeIerr:{it:probability of a type I error}} and
{help adapt_glossary##def_famwise:{it:familywise type I error}}.

{marker def_typeIIerr}{...}
{phang}
{bf:type II error}.
The type II error of a test is the error of not rejecting the
{help adapt_glossary##def_nullhyp:null hypothesis} when it is false.  Also see
{help adapt_glossary##def_prtypeIIerr:{it:probability of a type II error}}.

{marker def_unbalanced}{...}
{phang}
{bf:unbalanced design} or {bf:unequal-allocation design}.
An unbalanced design indicates an experiment in which the numbers of treated
and untreated participants differ.  Also see
{manhelp Unbalanced_designs PSS-4:Unbalanced designs}.

{phang}
{bf:upper one-sided test} or {bf:upper one-tailed test}.
An upper one-sided test is a one-sided test of a scalar parameter in which the
alternative hypothesis is upper one-sided, meaning that the alternative
hypothesis states that the parameter is greater than the value conjectured
under the null hypothesis.  Also see
{mansection PSS-2 Intro(power)Remarksandexamplesonevstwo:{it:One-sided test versus two-sided test}}
in {it:Remarks and examples} of {manlink PSS-2 Intro (power)}.

{marker def_waldtest}{...}
{phang}
{bf:Wald test}.
A Wald test is one of the three classical testing procedures used to compare
the fit of two models, one of which, the constrained model, is nested within
the full (unconstrained) model.  Under the null hypothesis, the constrained
model fits the data as well as the full model.  The Wald test requires one to
fit the full model but does not require one to fit the constrained model.
Also see {manhelp gsdesign_oneproportion ADAPT:gsdesign oneproportion} and
{manhelp test R}.

{marker def_wt}{...}
{phang}
{bf:Wang–Tsiatis bounds} or {bf:classical Wang–Tsiatis bounds} or
{bf:Wang–Tsiatis design}.
In a {help adapt_glossary##def_gst:group sequential clinical trial}, one
technique for calculating efficacy or futility boundaries is to use a
Wang–Tsiatis design.  Wang–Tsiatis bounds are indexed by parameter Delta, and
smaller values of Delta yield bounds that are more conservative at early
looks.  Classical Pocock bounds and classical O'Brien–Fleming bounds are both
special cases of the Wang–Tsiatis family of bounds.  Also see
{help adapt_glossary##def_pocock:{it:Pocock bounds}} and
{help adapt_glossary##def_obf:{it:O'Brien–Fleming bounds}}.

{marker withdrawal}{...}
{phang}
{bf:withdrawal}.
Withdrawal is the process under which
{help adapt_glossary##def_particip:participants} withdraw from a study for
reasons unrelated to the event of interest.  For example, withdrawal occurs if
participants move to a different area or decide to no longer participate in a
study.  Withdrawal should not be confused with administrative censoring.  If
participants withdraw from the study, the information about the outcome those
participants would have experienced at the end of the study, had they
completed the study, is unavailable.  Also see
{help adapt_glossary##losstofollowup:{it:loss to follow-up}} and
{help adapt_glossary##admincensoring:{it:administrative censoring}}.

{marker def_zstat}{...}
{phang}
{bf:z statistic}.
A {it:z} statistic is a test statistic that follows the standard normal
distribution under the null hypothesis.  Also see
{help adapt_glossary##def_ztest:{it:z test}}.

{marker def_ztest}{...}
{phang}
{bf:z test}.
A {it:z} test is a test for which a potentially asymptotic sampling
distribution of the {help adapt_glossary##def_teststat:test statistic} is a
normal distribution.  For example, a one-sample {it:z} test of means is
used to test whether the mean of a population is equal to a specified value
when the variance is assumed to be known.  The distribution of its test
statistic is normal. See {manhelp gsdesign_onemean ADAPT:gsdesign onemean} and
{manhelp gsdesign_twomeans ADAPT:gsdesign twomeans}.


{marker ref}{...}
{title:Reference}

{marker us19}{...}
{phang}
U.S. Food and Drug Administration. 2019.
{it:Adaptive Designs for Clinical Trials of Drugs and Biologics: Guidance for Industry}. Silver Spring, MD.
{browse "https://www.fda.gov/regulatory-information/search-fda-guidance-documents/adaptive-design-clinical-trials-drugs-and-biologics-guidance-industry"}.
