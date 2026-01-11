{smcl}
{* *! version 2.1.0  14jan2023}{...}
{viewerdialog table "dialog table"}{...}
{vieweralsosee "[R] table" "mansection R table"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] table hypothesis tests" "help table hypothesis tests"}{...}
{vieweralsosee "[R] table multiway" "help table multiway"}{...}
{vieweralsosee "[R] table oneway" "help table oneway"}{...}
{vieweralsosee "[R] table regression" "help table regression"}{...}
{vieweralsosee "[R] table summary" "help table summary"}{...}
{vieweralsosee "[R] table twoway" "help table twoway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "table##syntax"}{...}
{viewerjumpto "Menu" "table##menu"}{...}
{viewerjumpto "Description" "table##description"}{...}
{viewerjumpto "Links to PDF documentation" "table##linkspdf"}{...}
{viewerjumpto "Options" "table##options"}{...}
{viewerjumpto "Examples" "table##examples"}{...}
{viewerjumpto "Stored results" "table##results"}{...}
{p2colset 1 14 16 2}{...}
{p2col:{bf:[R] table} {hline 2}}Table of frequencies, summaries, and command results{p_end}
{p2col:}({mansection R table:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Basic syntax for a one-way table

{p 8 16 2}
{cmd:table} {it:rowvar}

{p 8 16 2}
{cmd:table} {cmd:()} {it:colvar}


{pstd}
Basic syntax for a two-way table

{p 8 16 2}
{cmd:table} {it:rowvar} {it:colvar}


{pstd}
Basic syntax for an n-way table

{p 8 16 2}
{cmd:table} {it:rowvars} {it:colvar}

{p 8 16 2}
{cmd:table} {it:rowvar} {cmd:(}{it:colvars}{cmd:)}

{p 8 16 2}
{cmd:table} {cmd:(}{it:rowvars}{cmd:)} {cmd:(}{it:colvars}{cmd:)}


{pstd}
Basic syntax for multiple n-way tables

{p 8 16 2}
{cmd:table} {cmd:(}{it:rowvars}{cmd:)}
            {cmd:(}{it:colvars}{cmd:)}
            {cmd:(}{it:tabvars}{cmd:)}


{pstd}
Full syntax

{p 8 16 2}
{cmd:table}
{cmd:(}{it:rowspec}{cmd:)}
{cmd:(}{it:colspec}{cmd:)}
[{cmd:(}{it:tabspec}{cmd:)}]
{ifin}
[{help table##weight:{it:weight}}]
[{cmd:,} {help table##opts_table:{it:options}}]


{phang}
{it:rowspec}, {it:colspec}, and {it:tabspec} may be empty or
may include variable names or any of the following keywords:

{marker keyword}{...}
{p2col 11 28 30 2:{it:keyword}}Description{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt result}}requested statistics{p_end}
{p2col 11 28 30 2:{opt stars}}stars denoting statistical significance{p_end}
{p2col 11 28 30 2:{opt var}}variables from {cmd:statistic()} option{p_end}
{p2col 11 28 30 2:{opt across}}index {cmd:across()} specifications{p_end}
{p2col 11 28 30 2:{opt colname}}column names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt rowname}}row names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt coleq}}column equation names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt roweq}}row equation names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt command}}index option {cmd:command()}{p_end}
{p2col 11 28 30 2:{opt statcmd}}index options {cmd:statistic()} and {cmd:command()}{p_end}
{p2line 10 2}

{marker opts_table}{...}
{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt:{opt totals(totals)}}report only the specified totals{p_end}
{synopt:{opt nototals}}suppress the marginal totals{p_end}

{syntab:Statistics}
{synopt:{opt stat:istic}{cmd:(}{help table##stat:{it:statspec}}{cmd:)}}statistic to be reported; default is
 {cmd:statistic(frequency)} when no weights are specified and {cmd:statistic(sumw)} otherwise{p_end}

{syntab:Commands}
{synopt:{opth command:(table##cmdspec:cmdspec)}}collect results from the specified Stata command{p_end}

{syntab:Formats}
{synopt:{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)}}specify numeric format{p_end}
{synopt:{cmd:sformat(}{help table##sformat:{it:sfmt}} [{it:results}]{cmd:)}}specify string format{p_end}
{synopt:{opt cidelimiter(char)}}use character as delimiter for confidence interval limits{p_end}
{synopt:{opt cridelimiter(char)}}use character as delimiter for credible interval limits{p_end}

{syntab:Stars}
{synopt:{opth stars:(table##starspec:starspec)}}add stars to denote statistical significance{p_end}

{syntab:Options}
{synopt:{opt listwise}}use listwise deletion to handle missing values{p_end}
{synopt:{opt miss:ing}}treat numeric missing values like other values{p_end}
{synopt:{opt showcounts}}show sample size for all variables in {cmd:statistic()} option{p_end}
{synopt:{opt zero:counts}}report 0 for empty cell counts{p_end}
{synopt:{opt name(cname)}}collect results into a collection named {it:cname}{p_end}
{synopt:{opt append}}append results to an existing collection{p_end}
{synopt:{opt replace}}replace results of an existing collection{p_end}
{synopt:{opth label(filename)}}specify the collection labels{p_end}
{synopt:{cmd:style(}{it:filename} [{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt:{opth markvar(newvar)}}create {it:newvar} that identifies observations
used in the tabulation{p_end}
{synopt:{opt noisily}}display output from each command{p_end}
{synoptline}
{p2colreset}{...}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:aweight}s, {cmd:iweight}s, and {cmd:pweight}s are
allowed; see {help weight}.{p_end}
INCLUDE help not_strl
{p 4 6 2}
{cmd:markvar()} and {cmd:noisily} do not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables of frequencies, summaries, and command results}


{marker description}{...}
{title:Description}

{pstd}
{cmd:table} is a flexible command for creating tables of many types --
tabulations, tables of summary statistics, tables of regression results, and
more.  {cmd:table} can calculate summary statistics to display in the table.
{cmd:table} can also include results from other Stata commands.  


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R tableQuickstart:Quick start}

        {mansection R tableRemarksandexamples:Remarks and examples}

        {mansection R tableMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt totals(totals)} and {opt nototals} control which totals
are to be displayed in the table. By default, all totals are reported.

{phang2}
{opt totals(totals)} specifies which margin totals to display in the reported
table. {it:totals} can contain variables in {it:rowspec}, {it:colspec},
{it:tabspec}, and their interaction.  Interactions can be specified by using
the {cmd:#} operator.

{phang2}
{opt nototals} prevents {opt table} from displaying any totals.

{dlgtab:Statistics}

{marker stat}{...}
{phang}
{opt statistic(statspec)} specifies the statistic to be displayed.  
Frequency statistics, summary statistics, and ratio statistics are 
available by specifying 
{opth statistic:(table##freqstat:freqstat)},
{cmd:statistic(}{help table##sumstat:{it:sumstat}} {it:varlist}{cmd:)}, and 
{cmd:statistic(}{help table##ratiostat:{it:ratiostat}} [{varlist}]
[{cmd:,} {it:ratio_options}]{cmd:)}, respectively.  

{phang2}
{opt statistic()} may be repeated to request multiple statistics.
  
{phang2}
{opt statistic(freqstat)} specifies that frequencies be computed.

{marker freqstat}{...}
{p2col 11 28 30 2:{it:freqstat}}Definition{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt freq:uency}}frequency{p_end}
{p2col 11 28 30 2:{opt sumw}}sum of weights{p_end}
{p2line 10 2}

{phang2}
{cmd:statistic(}{it:sumstat} {varlist}{cmd:)} specifies that summary statistic
{it:sumstat} be computed for the variables in {it:varlist}.

{marker sumstat}{...}
{p2col 11 28 30 2:{it:sumstat}}Definition{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt mean}}mean{p_end}
{p2col 11 28 30 2:{opt semean}}standard error of the mean{p_end}
{p2col 11 28 30 2:{opt sebinomial}}standard error of the mean, binomial{p_end}
{p2col 11 28 30 2:{opt sepoisson}}standard error of the mean, Poisson{p_end}

{p2col 11 28 30 2:{opt variance}}variance{p_end}
{p2col 11 28 30 2:{opt sd}}standard deviation{p_end}
{p2col 11 28 30 2:{opt skewness}}skewness{p_end}
{p2col 11 28 30 2:{opt kurtosis}}kurtosis{p_end}
{p2col 11 28 30 2:{opt cv}}coefficient of variation{p_end}
{p2col 11 28 30 2:{opt svycv}}coefficient of variation (svy){p_end}

{p2col 11 28 30 2:{opt geomean}}geometric mean{p_end}
{p2col 11 28 30 2:{opt geosd}}geometric standard deviation{p_end}

{p2col 11 28 30 2:{opt count}}number of nonmissing values{p_end}

{p2col 11 28 30 2:{opt median}}median{p_end}
{p2col 11 28 30 2:{opt p}{it:#}}{it:#}th percentile{p_end}
{p2col 11 28 30 2:{opt q1}}first quartile{p_end}
{p2col 11 28 30 2:{opt q2}}second quartile{p_end}
{p2col 11 28 30 2:{opt q3}}third quartile{p_end}
{p2col 11 28 30 2:{opt iqr}}interquartile range{p_end}

{p2col 11 28 30 2:{opt min}}minimum value{p_end}
{p2col 11 28 30 2:{opt max}}maximum value{p_end}
{p2col 11 28 30 2:{opt range}}range{p_end}

{p2col 11 28 30 2:{opt first}}first value{p_end}
{p2col 11 28 30 2:{opt last}}last value{p_end}
{p2col 11 28 30 2:{opt firstnm}}first nonmissing value{p_end}
{p2col 11 28 30 2:{opt lastnm}}last nonmissing value{p_end}

{p2col 11 28 30 2:{opt total}}total{p_end}
{p2col 11 28 30 2:{opt rawtotal}}unweighted total{p_end}

{p2col 11 28 30 2:{opt fvfreq:uency}}frequency of each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvrawfreq:uency}}unweighted frequency of each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvprop:ortion}}proportion within each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvrawprop:ortion}}unweighted proportion within each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvperc:ent}}percentage within each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvrawperc:ent}}unweighted percentage within each factor-variable level{p_end}
{p2line 10 2}

{phang2}
{cmd:statistic(}{it:ratiostat} [{varlist}] [{cmd:,} {it:ratio_options}]{cmd:)}
specifies that ratio statistic {it:ratiostat} be computed.  If {it:varlist} is
specified, ratios are computed based on the totals of the specified variables.
If {it:varlist} is not specified, ratios are computed based on frequencies.

{marker ratiostat}{...}
{marker ratio_options}{...}
{p2col 11 28 30 2:{it:ratiostat}}Definition{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt prop:ortion}}proportion{p_end}
{p2col 11 28 30 2:{opt perc:ent}}percentage{p_end}
{p2col 11 28 30 2:{opt rawprop:ortion}}proportion ignoring optionally specified weights{p_end}
{p2col 11 28 30 2:{opt rawperc:ent}}percentage ignoring optionally specified weights{p_end}
{p2line 10 2}

{marker ratio_options}{...}
{p2col 11 28 30 2:{it:ratio_options}}Definition{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt across(cellspec)}}percentages or proportions across levels of variables or interactions{p_end}
{p2col 11 28 30 2:{opt total}}compute overall percentages or proportions{p_end}
{p2line 10 2}

{phang3}
{it:cellspec} may contain {it:rowvars}, {it:colvars}, {it:tabvars},
or an interaction between any of these variables. Interactions can be specified
by using the {cmd:#} operator.

{dlgtab:Commands}

{marker cmdspec}{...}
{phang}
{opt command(cmdspec)} specifies the Stata commands from which to collect
results. {opt command()} may be repeated to collect results from multiple
commands.

{phang2}
{it:cmdspec} is
[{it:explist}{cmd::}] {it:command} [{it:arguments}] [{cmd:,} {it:cmdoptions}]

{phang3}
{it:explist} specifies which results to collect and report in the table.
{it:explist} may include {it:result identifiers} and {it:named expressions}.

{p 16 18 2}
{it:result identifiers} are results stored in {cmd:r()} and {cmd:e()} by the
{it:command}.  For instance, {it:result identifiers} could be {cmd:r(mean)},
{cmd:r(C)}, or {cmd:e(chi2)}.
After estimation commands, {it:result identifiers} also include the following:

{p2col 11 28 30 2:Identifier}Result{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt _r_b}}coefficients or transformed coefficients reported by {it:command}{p_end}
{p2col 11 28 30 2:{opt _r_se}}standard errors of {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z}}test statistics for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z_abs}}absolute value of {opt _r_z}{p_end}
{p2col 11 28 30 2:{opt _r_p}}{it:p}-values for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_lb}}lower bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ub}}upper bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ci}}confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_crlb}}lower bounds of credible intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_crub}}upper bounds of credible intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_cri}}credible intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_df}}degrees of freedom for {opt _r_b}{p_end}
{p2line 10 2}

{p 16 18 2}
{it:named expressions} are specified as {it:name} {cmd:=} {it:exp}, where
{it:name} may be any valid Stata name and {it:exp} is an expression, typically
an expression that involves one or more {it:result identifiers}. An example of
a named expressions is {cmd:sd = sqrt(r(variance))}.

{p 16 16 2}
For r-class commands, the default is to include all numeric scalars posted
to {cmd:r()} in the table results. For e-class commands, the default is to
include {cmd:_r_b} in the table results.

{phang3}
{it:command} is any command that follows standard Stata syntax.

{phang3}
{it:arguments} may be anything so long as they do not include an
{cmd:if} clause, {cmd:in} range, or weight specification.

{p 16 16 2}
Any {cmd:if} or {cmd:in} qualifier and weights should be
specified directly with {cmd:table}, not within the {cmd:command()}
option.

{phang3}
{it:cmdoptions} may be anything supported by {it:command}.

{dlgtab:Formats}

{marker nformat}{...}
{phang}
{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)} changes the
numeric format, such as the number of decimal places, for specified results.
If {it:results} are not specified, the numeric format is changed for all
results.

{pmore}
This option is repeatable, and when multiple formats apply to one result,
the rightmost specification is applied.

{pmore}
This option does not affect the format of numeric layout variables
({it:rowspec}, {it:colspec}, and {it:tabspec}) or the format of factor
variables specified in the {cmd:statistic()} option.  The default format of
these variables is taken from the dataset.

INCLUDE help tab_fmt

{phang}
{opt cidelimiter(char)} changes the delimiter between confidence interval
limits to {it:char}. The default is {cmd:cidelimiter(" ")}, that is, two
spaces.

{phang}
{opt cridelimiter(char)} changes the delimiter between credible interval
limits to {it:char}. The default is {cmd:cridelimiter(" ")}, that is, two
spaces.

{dlgtab:Stars}

INCLUDE help tab_star

{dlgtab:Options}

{phang}
{opt listwise} handles missing values through listwise deletion, meaning
that the entire observation is omitted from the sample if any
variable specified in a {cmd:statistic()} option is missing for that
observation. By default, {cmd:table} will omit an observation only if all
variables specified in all {cmd:statistic()} options are missing for
that observation.

{phang}
{cmd:missing} specifies that numeric missing values of any variables specified
in {it:rowspec}, {it:colspec}, or {it:tabspec} be treated as valid categories.
By default, observations with a numeric missing value in any of these
variables are omitted.

{pmore}
This option does not apply to factor variables specified with statistics
{cmd:fvfrequency}, {cmd:fvrawfrequency}, {cmd:fvproportion},
{cmd:fvrawproportion}, {cmd:fvpercent}, or {cmd:fvrawpercent}.

{phang}
{cmd:showcounts} specifies that {cmd:table} report the sample size for
each variable specified in option {cmd:statistic()}.

{phang}
{cmd:zerocounts} specifies that {cmd:table} report a 0 in empty cells
for results {cmd:count}, {cmd:frequency}, {cmd:fvfrequency}, and
{cmd:fvrawfrequency}.

{phang}
{opt name(cname)} specifies that a collection named {it:cname} be
associated with the collected statistics and results.  The default is
{cmd:name(Table)}.

{phang}
{cmd:append} specifies that {cmd:table} append its collection information
into the collection named in {cmd:name()}.

{phang}
{cmd:replace} permits {cmd:table} to overwrite an existing collection.
This option is implied for {cmd:name(Table)} when {cmd:append} is not
specified.

{marker label}{...}
INCLUDE help tab_label

{marker style}{...}
INCLUDE help tab_style

{pstd}
The following options are available with {cmd:table} but are
not shown in the dialog box:

{phang}
{opth markvar(newvar)} generates an indicator variable that identifies the
observations used in the tabulation.

{phang}
{opt noisily} specifies that output from the commands specified in
{cmd:command()} options be displayed. By default, output from commands
is suppressed.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}

{pstd}One-way table of frequencies{p_end}
{phang2}{cmd:. table agegrp}

{pstd}One-way table of percentages{p_end}
{phang2}{cmd:. table agegrp, stat(percent)}

{pstd}Three-way table of frequencies{p_end}
{phang2}{cmd:. table (agegrp) (sex race)}

{pstd}Two-way tables for each level of sex{p_end}
{phang2}{cmd:. table (agegrp) (race) (sex)}

{pstd}Table with percentage of observations in each category of sex
and race, for each category of region{p_end}
{phang2}{cmd:. table region, stat(fvpercent sex race) nformat(%5.2f)}

{pstd}Table with pairwise correlations{p_end}
{phang2}{cmd:. table (rowname) (colname), command(r(C): pwcorr age bmi weight)}

{pstd}Table of regression coefficients{p_end}
{phang2}{cmd:. table colname, command(regress bpsystol age bmi)}
{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:table} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{p2colreset}{...}
