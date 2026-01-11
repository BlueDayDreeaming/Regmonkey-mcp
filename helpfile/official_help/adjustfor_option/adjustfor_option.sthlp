{smcl}
{* *! version 1.1.1  28feb2023}{...}
{vieweralsosee "[ST] adjustfor_option" "mansection ST adjustfor_option"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ST] stcox PH-assumption tests" "help stcox diagnostics"}{...}
{vieweralsosee "[ST] stcurve" "help stcurve"}{...}
{vieweralsosee "[ST] stcox" "help stcox"}{...}
{vieweralsosee "[ST] sts" "help sts"}{...}
{vieweralsosee "[ST] sts generate" "help sts_generate"}{...}
{vieweralsosee "[ST] sts graph" "help sts_graph"}{...}
{vieweralsosee "[ST] sts list" "help sts_list"}{...}
{viewerjumpto "Syntax" "adjustfor_option##syntax"}{...}
{viewerjumpto "Description" "adjustfor_option##description"}{...}
{viewerjumpto "Options" "adjustfor_option##options"}{...}
{viewerjumpto "Remarks and examples" "adjustfor_option##remarks"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[ST]} {it:adjustfor_option} {hline 2}}Adjust survivor and related functions for covariates at specific values{p_end}
{p2col:}({mansection ST adjustfor_option:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Adjust for covariates in {cmd:sts} commands, {cmd:stphplot}, and
{cmd:stintphplot}

{p 8 21 2}
{it:st_command} ... [{cmd:,}
... {cmdab:adj:ustfor(}{varlist}[{cmd:,} {it:suboptions}]{cmd:)} ...]

{pstd}
where {it:st_command} is one of {cmd:sts graph}, {cmd:sts list},
{cmd:sts generate}, {cmd:stphplot}, or {cmd:stintphplot}.


{pstd}
Adjust for specific covariate values in {cmd:stcurve}

{p 8 21 2}
{cmd:stcurve} ... [{cmd:,}
... {opth at:(adjustfor_option##atspec:atspec)} ...]


{synoptset 15}{...}
{synopthdr:suboptions}
{synoptline}
{synopt :{opt atmeans}}adjust for {varlist} at group-specific means{p_end}
{synopt :{opt atomeans}}adjust for {varlist} at overall means{p_end}
{synopt :{opt atzeros}}adjust for {varlist} at zeros{p_end}
{synopt :{opt atbase}}adjust for factor variables in {varlist} at base levels{p_end}
{synopt :{opth at:(adjustfor_option##atspec:atspec)}}adjust for {varlist} at specified values{p_end}
{synoptline}
{p 4 6 2}
{p2colreset}{...}
{cmd:at()} overrides {cmd:atmeans}, {cmd:atomeans}, {cmd:atzeros}, and
{cmd:atbase}; see {help adjustfor_option##syntaxat:{it:Syntax of at()}}.{p_end}
{p 4 6 2}
{cmd:atomeans} is the default for {cmd:stphplot} and {cmd:stintphplot}, and
{cmd:atzeros} is the default for {cmd:sts graph}, {cmd:sts list}, and
{cmd:sts generate}.{p_end}
{p 4 6 2}
For {cmd:stcurve}, {cmd:at()} is a standalone option and can be repeated.


{marker description}{...}
{title:Description}

{pstd}
The {helpb sts}, {helpb stphplot}, and {helpb stintphplot} commands support the
{opth adjustfor(varlist)} option to adjust the estimates of the survivor and
related functions for covariates in {it:varlist} at specific values.  You
can adjust the functions to overall means, group-specific means, and zero
covariate values.  And you can use the {cmd:at()} option, specified within
{cmd:adjustfor()} with {cmd:sts}, {cmd:stphplot}, or {cmd:stintphplot} and
directly with {helpb stcurve}, to adjust for specific covariate values and
other summary statistics.


{marker options}{...}
{title:Options}

{phang}
{cmd:atmeans} adjusts the estimates of the survivor and related functions to
group-specific means of {it:varlist}.  It may not be combined with 
{cmd:atomeans} or {cmd:atzeros}.  {cmd:atmeans} is equivalent to 
{cmd:atomeans} when option {cmd:by()} is not specified with {it:st_command}.

{phang}
{cmd:atomeans} adjusts the estimates of the survivor and related functions to 
the overall means of {it:varlist}.  It may not be combined with 
{cmd:atmeans} or {cmd:atzeros}.

{phang}
{cmd:atzeros} adjusts the estimates of the survivor and related functions to
zero values of continuous variables in {it:varlist} and base levels of factor
variables.  It may not be combined with {cmd:atomeans} or {cmd:atmeans}.

{phang}
{cmd:atbase} adjusts the estimates of the survivor and related functions to
the base levels of the factor variables in {it:varlist}.  Without this option,
the factor variables are set to their mean values, unless {cmd:atzeros} is
specified or assumed by the command.

{marker at()}{...}
{phang}
{opth at:(adjustfor_option##atspec:atspec)} adjusts the estimates of the
survivor and related functions to the specified values of covariates in
{it:varlist}.  {cmd:at()} may be used for continuous or factor covariates.
With {cmd:stcurve}, multiple {cmd:at()} options can be specified, and each
will produce a different set of estimates.

{phang2}
    {cmd:at(x1=20)} uses the specified value of covariate {cmd:x1}.

{phang2}
    {cmd:at(x1=20 x2=1)} uses the specified values of covariates {cmd:x1} 
    and {cmd:x2}.

{phang2}
    {cmd:at(x1=(20 30 40 50))} ({cmd:stcurve} only) first uses the value of 20
    for {cmd:x1}, then the value of 30, and so on.
    {cmd:stcurve} produces separate results for each specified value.

{phang2}
    {cmd:at(x1=(20(10)50))} ({cmd:stcurve} only) does the same as 
    {cmd:at(x1=(20 30 40 50))}; that is, you may specify a 
    numlist.

{phang2}
    {cmd:at((mean) x1 (median) x2)} uses the specified summary statistics as
    the values for {cmd:x1} and {cmd:x2}.
    {cmd:at((p25) _all)} uses the respective 25th percentile values for all
    covariates.
    See
     {help adjustfor_option##syntaxat:{it:Syntax of at()}}
    for the full list of summary-statistic modifiers.

{phang2}
    {cmd:at((mean) _all  (median)  x x2=1.2  z=(1 2 3))}
    is processed from general to specific, with settings for named
    covariates overriding general settings specified via {cmd:_all}.
    Thus, all covariates are set to their means except for 
    {cmd:x} (set to its median), {cmd:x2} (set to 1.2), and 
    {cmd:z} (set to 1, then to 2, and finally to 3).

{pmore}
    See {help adjustfor_option##syntaxat:{it:Syntax of at()}}
    for more information.


{marker remarks}{...}
{title:Remarks and examples}

{pstd}
Remarks are presented under the following headings:

        {help adjustfor_option##adjustforsts:Using adjustfor() with sts, stphplot, and stintphplot}
        {help adjustfor_option##syntaxat:Syntax of at()}

{pstd}
For examples of using the {cmd:adjustfor()} option, see 
{mansection ST stsRemarksandexamplesCovariate-adjustedestimates:{it:Covariate-adjusted estimates}}
in {bf:[ST] sts},
{mansection ST stcoxPH-assumptiontestsRemarksandexamplesex_stcoxdiag_leukemia:example 1}
in {bf:[ST] stcox PH-assumption tests}, and
{mansection ST stintcoxPH-assumptionplotsRemarksandexamplesex3:example 3} 
in {bf:[ST] stintcox PH-assumption plots}.
For examples of specifying {cmd:at()}, see
{mansection ST stcurveRemarksandexamplesUsingat()withstcurve:{it:Using at() with stcurve}}
in {bf:[ST] stcurve}.


{marker adjustforsts}{...}
{title:Using adjustfor() with sts, stphplot, and stintphplot}

{pstd}
When you specify the {opth adjustfor(varlist)} option with {helpb sts},
{helpb stphplot}, or {helpb stintphplot}, the command fits a Cox model with
{it:varlist} as predictors and computes the survivor (or related) function for
the specified values of {it:varlist}.  By default, {cmd:sts} adjusts to zero
covariate values (computes the baseline functions), and {cmd:stphplot} and
{cmd:stintphplot} adjust to overall means.  That is, when
{opt adjustfor(varlist)} is specified, {cmd:sts} assumes
{cmd:adjustfor(}{it:varlist}{cmd:, atzeros)}, and {cmd:stphplot} and
{cmd:stintphplot} assume {cmd:adjustfor(}{it:varlist}{cmd:, atomeans)}.

{pstd}
For instance, the following two commands are producing the same "log-log"
plots.

        {cmd:. stphplot, by(group) adjustfor(x1 x2)}
        {cmd:. stphplot, by(group) adjustfor(x1 x2, atomeans)}

{pstd}
To use group-specific means instead of the overall means, we could specify

        {cmd:. stphplot, by(group) adjustfor(x1 x2, atmeans)}

{pstd}
To use zero values, we could specify

        {cmd:. stphplot, by(group) adjustfor(x1 x2, atzeros)}

{pstd}
As we mentioned earlier, {cmd:sts} or, more specifically, {helpb sts graph},
{helpb sts list}, and {helpb sts generate} adjust the function estimates to
zero covariate values by default.  For instance, the following two commands
plot the same baseline survivor function.

        {cmd:. sts graph, by(drug) adjustfor(age)}
        {cmd:. sts graph, by(drug) adjustfor(age, atzeros)}

{pstd}
If we wanted the survivor curves adjusted for age and scaled to age 50, we
could generate a new variable centered at 50 and adjust the baseline survivor
curve to that new variable:

        {cmd:. generate double age50 = age-50}
        {cmd:. sts graph, by(drug) adjustfor(age50)}

{pstd}
More conveniently, we could simply use the {cmd:at()} suboption of the
{cmd:adjustfor()} option to adjust for age 50:

        {cmd:. sts graph, by(drug) adjustfor(age, at(age=50))}


{marker syntaxat}{...}
{title:Syntax of at()}

{pstd}
The {cmd:at()} option can be specified within the {cmd:adjustfor()} option with
the {cmd:sts}, {cmd:stphplot}, and {cmd:stintphplot} commands.  It can also be
used directly with {helpb stcurve}.

{marker atspec}{...}
{pstd}
In {opt at(atspec)}, {it:atspec} may contain one or more of the following
specifications,

        {it:varname} {cmd:=} {it:#} 

        {it:varname} {cmd:=} {cmd:(}{it:numlist}{cmd:)}     ({cmd:stcurve} only) 

	{cmd:_frailty} {cmd:=} {cmd:(}{it:numlist}{cmd:)}    ({cmd:stcurve} only)

        {cmd:(}{it:stat}{cmd:)} {it:varlist} 

{pstd}
where

{p 8 11 2}
1. {it:varname} and {it:varlist} must contain covariates from 
	 {it:varlist} specified in {cmd:adjustfor()} or, for {cmd:stcurve},
	 {it:varlist} specified with the survival regression model.

{p 8 11 2}
2. variables (whether in {it:varname} or {it:varlist}) 
       may be continuous variables, factor variables, or specific-level
       variables, such as {cmd:age}, {cmd:group}, or {cmd:3.group}.

{p 8 11 2}
3. {it:varlist} may also be one of three standard lists:

{p 12 15 2}a. {cmd:_all} (all covariates);

{p 12 15 2}b. {cmd:_}{cmdab:f:actor} (all factor-variable covariates); or

{p 12 15 2}c. {cmd:_}{cmdab:c:ontinuous} (all continuous covariates).

{p 8 11 2}
4. {it:stat} can be any of the following:

                                                      Variables
            {it:stat}    Description	                   allowed
	    {hline 52}
            {cmd:mean}    means 		   	    all
            {cmd:median}  medians			    continuous
            {cmd:p1}      1st percentile		    continuous
            {cmd:p2}      2nd percentile		    continuous
            ...     3rd-49th percentiles 	      continuous
            {cmd:p50}     50th percentile (same as {cmd:median})  continuous
            ...     51st-97th percentiles	      continuous
            {cmd:p98}     98th percentile		    continuous
            {cmd:p99}     99th percentile		    continuous
            {cmd:min}     minimums			    continuous
            {cmd:max}     maximums			    continuous
            {cmd:zero}    zeros     		            all
            {cmd:base}    base level 		            factors
            {hline 52} 

{p 11 11 2}
Any {it:stat} except {cmd:zero} and {cmd:base} may be prefixed with an {cmd:o}
to get the overall statistic such as {cmd:omean}, {cmd:omedian}, and
{cmd:op25}.  Overall statistics differ from their correspondingly named
statistics only when the {cmd:by()} option is specified.  For factor
variables, {cmd:zero} is a synonym for {cmd:base}.  If {it:stat} is not
followed by a varlist, {it:stat} is ignored.

{p 8 11 2}
5. {cmd:_frailty} is allowed only in the {cmd:at()} option with {cmd:stcurve}
after fitting a shared-frailty model with {cmd:stcox}.  When {cmd:_frailty} is
specified, frailties are set to the values in the corresponding numlist. When
{cmd:_frailty} is not specified, frailties are set to 1.

{pstd}
{it:atspec} can involve settings for multiple covariates and, with
{cmd:stcurve}, multiple settings for one covariate.  The following rules are
applied when more than one covariate or value is included:

{p 8 11 2}
1. When more than one covariate is referenced in {it:atspec} but
        each covariate is set to only one value, all settings are applied
        in combination.  For example, {cmd:at(x1=5 x2=0)} results in one
        scenario, with {cmd:x1} set to 5, {cmd:x2} set to 0, and all other
        covariates set to their defaults.

{p 8 11 2}
2. When multiple values are specified for a covariate, the 
       	covariate will be set to each of the values in turn.  For example,
	{cmd:at(x1=5 x1=10)} or, equivalently, {cmd:at(x1=(5 10))} specifies
	that {cmd:x1} be set first to 5 and then to 10.  This is allowed
        only with the {cmd:stcurve} command.

{p 8 11 2}
3. When multiple values are specified for more than one covariate,
      	all possible combinations of settings are applied in turn.  For 
	example, {cmd:at(x1=(5 10) x2=(0 1))} results in four scenarios:
	{cmd:x1}=5 and {cmd:x2}=0;
	{cmd:x1}=5 and {cmd:x2}=1;
	{cmd:x1}=10 and {cmd:x2}=0; and
	{cmd:x1}=10 and {cmd:x2}=1.  This is allowed only
        with the {cmd:stcurve} command.

{p 8 11 2}
4. Settings may be specified for groups of covariates using three
	general varlists -- {cmd:_all}, {cmd:_factor}, and {cmd:_continuous}.
	When {it:atspec} includes both specifications with general varlists
	and specifications with named covariates, the specifications for named
	covariates take precedence over general ones.  For example,
	{cmd:at(x1=10 (means) _all)} sets {cmd:x1} to 10 while setting all other
	covariates to their means.

{p 8 11 2}
5. Only one {cmd:(}{it:stat}{cmd:)} {it:varlist} specification can
	be applied to a covariate.  If more than one is specified, the
	rightmost specification is respected.  For example,
	{cmd:at((means) x1 x2 (medians) x1 x2)} sets both
	{cmd:x1} and {cmd:x2} to their medians.

{p 8 11 2}
6. When both a {cmd:(}{it:stat}{cmd:)} specification and another
	specification are included for a named covariate, the other
	specification takes precedence.  For example,
	{cmd:at(x1=5 (means) x1)} sets {cmd:x1} to 5.

{pstd}
In addition, with the {cmd:stcurve} command, {cmd:at()} can be repeated.  When
multiple {cmd:at()} options are specified, {it:atspec}s are processed
sequentially.  For instance, {cmd:at(x1=5)} {cmd:at(x2=0)} results in
{cmd:stcurve} producing two curves.  The first sets {cmd:x1} to 5 and all other
covariates, including {cmd:x2}, to their means.  The second sets {cmd:x2} to 0
and all other covariates to their means.  Note that this is different from the
single {cmd:at(x1=5 x2=0)} specification, which sets {cmd:x1} and {cmd:x2} to
the specified values simultaneously.
{p_end}
