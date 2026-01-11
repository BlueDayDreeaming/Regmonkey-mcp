{smcl}
{* *! version 1.0.0  22mar2023}{...}
{viewerdialog hdidregress "dialog hdidregress"}{...}
{vieweralsosee "[CAUSAL] hdidregress" "mansection CAUSAL hdidregress"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] hdidregress postestimation" "help hdidregress postestimation"}{...}
{vieweralsosee "[CAUSAL] xthdidregress" "help xthdidregress"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[CAUSAL] didregress" "help didregress"}{...}
{vieweralsosee "[CAUSAL] DID intro" "mansection CAUSAL DIDintro"}{...}
{vieweralsosee "[CAUSAL] teffects intro" "mansection CAUSAL teffectsintro"}{...}
{vieweralsosee "[CAUSAL] teffects intro advanced" "mansection CAUSAL teffectsintroadvanced"}{...}
{viewerjumpto "Syntax" "hdidregress##syntax"}{...}
{viewerjumpto "Menu" "hdidregress##menu"}{...}
{viewerjumpto "Description" "hdidregress##description"}{...}
{viewerjumpto "Links to PDF documentation" "hdidregress##linkspdf"}{...}
{viewerjumpto "Options" "hdidregress##options"}{...}
{viewerjumpto "Examples" "hdidregress##examples"}{...}
{viewerjumpto "Stored results" "hdidregress##results"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[CAUSAL] hdidregress} {hline 2}}Heterogeneous difference in
differences{p_end}
{p2col:}({mansection CAUSAL hdidregress:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Two-way fixed effects

{p 8 16 2}
{cmd:hdidregress} {cmd:twfe}
        {cmd:(}{help varlist:{it:ovar}}
        [{help varlist:{it:omvarlist}}]{cmd:)}
        {cmd:(}{help varlist:{it:tvar}}{cmd:)}
        {ifin}
        [{help hdidregress##weight:{it:weight}}]{cmd:,}
         {opth g:roup(varlist:groupvar)}
         {opth t:ime(varlist:timevar)}
         [{help hdidregress##optstbl:{it:options}}]


{pstd}
Regression adjustment

{p 8 16 2}
{cmd:hdidregress} {cmd:ra}
        {cmd:(}{help varlist:{it:ovar}}
        [{help varlist:{it:omvarlist}}]{cmd:)}
        {cmd:(}{help varlist:{it:tvar}}{cmd:)}
        {ifin}
        [{help hdidregress##weight:{it:weight}}]{cmd:,}
        {opth g:roup(varlist:groupvar)}
        {opth t:ime(varlist:timevar)}
        [{help hdidregress##optstbl:{it:options}}]


{pstd}
Inverse-probability weighting

{p 8 16 2}
{cmd:hdidregress} {cmd:ipw}
        {cmd:(}{help varlist:{it:ovar}}{cmd:)}
        {cmd:(}{help varlist:{it:tvar}}
        [{help varlist:{it:tmvarlist}}]{cmd:)}
        {ifin}
        [{help hdidregress##weight:{it:weight}}]{cmd:,}
        {opth g:roup(varlist:groupvar)}
        {opth t:ime(varlist:timevar)}
        [{help hdidregress##optstbl:{it:options}}]


{pstd}
Augmented inverse-probability weighting 

{p 8 16 2}
{cmd:hdidregress} {cmd:aipw}
	{cmd:(}{help varlist:{it:ovar}}
	[{help varlist:{it:omvarlist}}]{cmd:)}
	{cmd:(}{help varlist:{it:tvar}} 
	[{help varlist:{it:tmvarlist}}]{cmd:)}
        {ifin}
        [{help hdidregress##weight:{it:weight}}]{cmd:,}
        {opth g:roup(varlist:groupvar)}
        {opth t:ime(varlist:timevar)}
        [{help hdidregress##optstbl:{it:options}}]


{phang}
{it:ovar} is a continuous outcome of interest.{p_end}
{phang}
{it:omvarlist} specifies the covariates in the outcome model and may contain
factor variables; see {help fvvarlist}.{p_end}
{phang}
{it:tvar} must be a binary variable indicating observations subject to
treatment.{p_end}
{phang}
{it:tmvarlist} specifies the covariates in the treatment model and may contain
factor variables; see {help fvvarlist}.{p_end}
{phang}
{it:groupvar} is a categorical variable that indicates the group level at
which the treatment occurs.{p_end}
{phang}
{it:timevar} is a time variable.{p_end}

{marker optstbl}{...}
{synoptset 28 tabbed}{...}
{synopthdr} 
{synoptline}
{syntab:Model}
{p2coldent :* {opth g:roup(varlist:groupvar)}}specify group variable{p_end}
{p2coldent :* {opth t:ime(varlist:timevar)}}specify time variable{p_end}
{synopt :{opth controlg:roup(hdidregress##cgtype:cgtype)}}specify the type of control group; default is {cmd:never}{p_end}
{synopt :{cmdab:cohort:var}{cmd:(}{it:{help varlist:cvar}}[{cmd:,} {cmd:replace}]{cmd:)}}specify the variable name for the generated cohort{p_end}
{p2coldent :+ {opth hettype:(hdidregress##hetspec:hetspec)}}type of heterogeneity; default is {cmd:timecohort}{p_end}

{syntab:SE/Robust}
{synopt :{opth vce:(vcetype)}}{it:vcetype} may be 
         {opt cl:uster} {it:clustvar}, {opt r:obust},
{opt boot:strap}, or {opt jack:knife}{p_end}

{syntab:Reporting}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :[{cmd:no}]{cmd:log}}suppress iteration log{p_end}
{synopt :{opt nodots}}suppress replication dots{p_end}
{synopt :{it:{help hdidregress##display_options:display_options}}}control
INCLUDE help shortdes-displayoptall

INCLUDE help shortdes-coeflegend
{synoptline}
{p 4 6 2}
* {opt group(groupvar)} and {opt time(timevar)} are required.{p_end}
{p 4 6 2}
+ This option may be specified only when {cmd:twfe} is specified.{p_end}

{marker cgtype}{...}
{synoptset 28}{...}
{synopthdr:cgtype}
{synoptline}
{synopt :{opt never}}use the never-treated group as the control group; the default{p_end}
{synopt :{opt notyet}}use the not-yet-treated group as the control group{p_end}
{synoptline}

{marker hetspec}{...}
{synopthdr:hetspec}
{synoptline}
{synopt :{opt timecohort}}heterogeneous  treatment effects over time and cohort; the default{p_end}
{synopt :{opt time}}heterogeneous  treatment effects over time{p_end}
{synopt :{opt cohort}}heterogeneous  treatment effects over cohort{p_end}
{synoptline}

{p 4 6 2}
{cmd:by}, {cmd:collect}, and {cmd:statsby} are allowed; see
{help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:aweight}s, and {cmd:pweight}s are allowed;
see {help weight}.{p_end}
{p 4 6 2}
{cmd:coeflegend} does not appear in the dialog box.{p_end}
{p 4 6 2}
See {manhelp hdidregress_postestimation CAUSAL:hdidregress postestimation} for
features available after estimation.{p_end}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes >}
  {bf:Heterogeneous DID > Heterogeneous DID (TWFE)}

{phang}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes >}
  {bf:Heterogeneous DID > Heterogeneous DID (RA)}

{phang}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes >}
  {bf:Heterogeneous DID > Heterogeneous DID (IPW)}

{phang}
{bf:Statistics > Causal inference/treatment effects > Continuous outcomes >}
  {bf:Heterogeneous DID > Heterogeneous DID (AIPW)}


{marker description}{...}
{title:Description}

{pstd}
{cmd:hdidregress} estimates average treatment effects on the treated (ATETs)
that may vary over time and over treatment cohorts. Treatment cohorts are
groups subject to treatment at different points in time.  {cmd:hdidregress}
provides four estimators: extended two-way fixed effects (TWFE), regression
adjustment (RA), inverse-probability weighting (IPW), and augmented
inverse-probability weighting (AIPW). See
{mansection CAUSAL teffectsintro:[CAUSAL] teffects intro} for a
discussion of RA, IPW, and AIPW estimators.

{pstd}
{cmd:hdidregress} is for repeated cross-sectional data. For panel data, see
{manhelp xthdidregress CAUSAL}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL hdidregressQuickstart:Quick start}

        {mansection CAUSAL hdidregressRemarksandexamples:Remarks and examples}

        {mansection CAUSAL hdidregressMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{phang}
{opth group:(varlist:groupvar)} specifies a group variable that indicates the
group level at which the treatment occurs.  {it:groupvar} may be, for example,
states, counties, or hospitals.  {cmd:group()} also defines the level
clustering for the default cluster-robust standard errors.  {cmd:group()} is
required.  You may specify only one group variable.

{phang}
{opth time:(varlist:timevar)} specifies the time variable used
to define treatment-time cohorts.  {cmd:time()} is required.

{phang}
{opt controlgroup(cgtype)} specifies the type of control group. A control group
can be either a never-treated group or a not-yet-treated group. A never-treated
group refers to the units that are untreated from the first to the last period.
A not-yet-treated group refers to the units that are untreated up to a specific
period. {it:cgtype} can be one of {cmd:never}, referring to the never-treated
group, or {cmd:notyet}, referring to the not-yet-treated group. By default,
{it:cgtype} is {cmd:never}.

{phang}
{cmd:cohortvar(}{it:{help varlist:cvar}}[{cmd:,} {cmd:replace}]{cmd:)}
specifies the variable name {it:cvar} for the generated cohort variable.  The
cohort variable is a categorical variable indicating the period when the unit
is first treated.  By default, {cmd:_did_cohort} is used as the name of the
cohort variable.  If {cmd:_did_cohort} already exists in the dataset, it is
replaced if option {cmd:cohortvar()} is not specified.

{pmore}
If suboption {cmd:replace} is specified, {help varlist:{it:cvar}} is
replaced.

{phang}
{opt hettype(hetspec)}
specifies time or cohort heterogeneity for the {cmd:twfe} estimator. By
default, treatment is interacted with time and cohort. You may choose to keep
one of time or cohort interactions using {it:hetspec}.

{pmore}
{it:hetspec} may be one of {cmd:timecohort} for heterogeneous
treatment effects over both time and cohort, {cmd:time} for heterogeneous
treatment effects over time only, or {cmd:cohort} for heterogeneous treatment
effects over cohort only. By default, {it:hetspec} is {cmd:timecohort}.

{dlgtab:SE/Robust}

{marker vcetype}{...}
{phang}
{opt vce(vcetype)} specifies the type of standard error reported, which
includes types that allow for intragroup correlation ({cmd:cluster}
{it:clustvar}), that are robust to intragroup correlation among group variable
({cmd:robust}), and that use bootstrap or jackknife sampling done at the
individual level ({cmd:bootstrap}, {cmd:jackknife}); see
{manhelpi vce_option R}.

{pmore}
{cmd:vce(cluster} {it:clustvar}{cmd:)}, the default, uses the variable
specified in {opt group(groupvar)}.

{dlgtab:Reporting}

{phang}
{opt level(#)}; see {helpb estimation options:[R] Estimation options}.

{phang}
INCLUDE help lognolog

{phang}
{cmd:nodots} suppresses display of the replication dots.

{marker display_options}{...}
{phang}
{it:display_options}:
{opt noci},
{opt nopv:alues},
{opth cformat(%fmt)},
{opt pformat(%fmt)},
{opt sformat(%fmt)}, and
{opt nolstretch};
see {helpb estimation options:[R] Estimation options}.

{pstd}
The following option is available with {cmd:hdidregress} but is not shown in
the dialog box:

{phang}
{cmd:coeflegend}; see {helpb estimation_options:[R] Estimation options}.



{marker examples}{...}
{title:Examples}

{pstd}
Setup{p_end}
{phang2}{cmd:.  webuse hhabits}

{pstd}
Estimate ATETs of treatment {cmd:hhabit} on outcome body mass index, {cmd:bmi}
for school districts over year; use AIPW estimator and model {cmd:bmi} using
{cmd:medu}, {cmd:girl}, {cmd:sports}, and model treatment {cmd:hhabit} using
{cmd:parksd}{p_end}
{phang2}{cmd:. hdidregress aipw (bmi medu i.girl i.sports) (hhabit parksd),}
        {cmd:group(schools) time(year)}

{pstd}
As above but only model the treatment using the RA estimator{p_end}
{phang2}{cmd:. hdidregress ra (bmi medu i.girl i.sports) (hhabit),}
        {cmd: group(schools) time(year)}

{pstd}
Fit the same model but instead use the TWFE estimator{p_end}
{phang2}{cmd:. hdidregress twfe (bmi medu i.girl i.sports) (hhabit),}
        {cmd:group(schools) time(year)}

{pstd}
Fit a TWFE without only cohort and treatment interactions using
{cmd:hettype(cohort)}{p_end}
{phang2}{cmd:. hdidregress twfe (bmi medu i.girl i.sports) (hhabit),} 
        {cmd:group(schools) time(year) hettype(cohort)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:hdidregress} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(N)}}number of observations{p_end}
{synopt :{cmd:e(N_clust)}}number of clusters{p_end}
{synopt :{cmd:e(tmin)}}first time period{p_end}
{synopt :{cmd:e(tmax)}}last time period {p_end}
{synopt :{cmd:e(rank)}}rank of {cmd:e(V)}{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmd)}}{cmd:hdidregress}{p_end}
{synopt :{cmd:e(cmdline)}}command as typed{p_end}
{synopt :{cmd:e(clustvar)}}name of cluster variable{p_end}
{synopt :{cmd:e(control_group)}}control group{p_end}
{synopt :{cmd:e(het_type)}}heterogeneity type for {cmd:twfe} estimator{p_end}
{synopt :{cmd:e(cohortvar)}}name of cohort variable{p_end}
{synopt :{cmd:e(ovar)}}name of outcome variable{p_end}
{synopt :{cmd:e(wtype)}}weight type{p_end}
{synopt :{cmd:e(wexp)}}weight expression{p_end}
{synopt :{cmd:e(marginsnotok)}}predictions disallowed by {cmd:margins}{p_end}
{synopt :{cmd:e(timevar)}}time variable{p_end}
{synopt :{cmd:e(treatname)}}name of treatment variable{p_end}
{synopt :{cmd:e(estat_cmd)}}program used to implement {cmd:estat}{p_end}
{synopt :{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt :{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt :{cmd:e(method)}}estimator method{p_end}
{synopt :{cmd:e(properties)}}{cmd:b V}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:e(b)}}coefficient vector{p_end}
{synopt :{cmd:e(V)}}variance-covariance matrix of the estimators{p_end}
{synopt :{cmd:e(cohort_count)}}matrix with cohort count information{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt :{cmd:e(sample)}}marks estimation sample{p_end}

INCLUDE help rtable
