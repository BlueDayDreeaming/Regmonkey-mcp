{smcl}
{* *! version 1.1.0  14jan2023}{...}
{viewerdialog table "dialog table"}{...}
{vieweralsosee "[R] table summary" "mansection R tablesummary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] dtable" "help dtable"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] tabstat" "help tabstat"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "table_summary##syntax"}{...}
{viewerjumpto "Menu" "table_summary##menu"}{...}
{viewerjumpto "Description" "table_summary##description"}{...}
{viewerjumpto "Links to PDF documentation" "table_summary##linkspdf"}{...}
{viewerjumpto "Options" "table_summary##options"}{...}
{viewerjumpto "Examples" "table_summary##examples"}{...}
{viewerjumpto "Stored results" "table_summary##results"}{...}
{p2colset 1 22 23 2}{...}
{p2col:{bf:[R] table summary} {hline 2}}Table of summary statistics{p_end}
{p2col:}({mansection R tablesummary:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Basic table of summary statistics

{p 8 16 2}
{cmd:table}
[{it:rowvar}]
[{it:colvar}]
{ifin}
[{help table_oneway##weight:{it:weight}}]{cmd:,}
{opt statistic(statspec)}
[{opt statistic(statspec)} [...]] [{it:options}]


{pstd}
Customized table of summary statistics

{p 8 16 2}
{cmd:table}
[{cmd:(}{it:rowspec}{cmd:)}] [{cmd:(}{it:colspec}{cmd:)}]
[{cmd:(}{it:tabspec}{cmd:)}]
{ifin}
[{help table_oneway##weight:{it:weight}}]{cmd:,}
{opt statistic(statspec)}
[{opt statistic(statspec)} [...]] [{it:options}]


{phang}
{it:rowspec}, {it:colspec}, and {it:tabspec} may be empty or
may include variable names or any of the following keywords:

{marker keyword}{...}
{p2col 11 28 30 2:{it:keyword}}Description{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt result}}requested statistics{p_end}
{p2col 11 28 30 2:{opt var}}variables from {cmd:statistic()} option{p_end}
{p2col 11 28 30 2:{opt across}}index {cmd:across()} specifications{p_end}
{p2line 10 2}

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt totals(totals)}}report only the specified totals{p_end}
{synopt :{opt nototals}}suppress the marginal totals{p_end}

{syntab:Statistics}
{synopt :{opth stat:istic(table_summary##stat:statspec)}}statistic to be reported; default is {cmd:statistic(frequency)} when no weights are specified and {cmd:statistic(sumw)} otherwise{p_end}

{syntab:Formats}
{synopt:{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)}}specify numeric format{p_end}
{synopt:{cmd:sformat(}{help table_summary##sformat:{it:sfmt}} [{it:results}]{cmd:)}}specify string format{p_end}

{syntab:Options}
{synopt:{opt listwise}}use listwise deletion to handle missing values{p_end}
{synopt:{opt miss:ing}}treat numeric missing values of variables in {it:rowspec}, {it:colspec}, and {it:tabspec} like other values{p_end}
{synopt:{opt showcounts}}show sample size for all variables in {cmd:statistic()} option{p_end}
{synopt:{opt zero:counts}}report 0 for empty cell counts{p_end}
{synopt:{opt name(cname)}}collect results into a collection named {it:cname}{p_end}
{synopt:{opt append}}append results to an existing collection{p_end}
{synopt:{opt replace}}replace results of an existing collection{p_end}
{synopt:{opth label(filename)}}specify the collection labels{p_end}
{synopt:{opt style}{cmd:(}{it:filename} [{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt :{opth markvar(newvar)}}create {it:newvar} that identifies observations used in the tabulation{p_end}
{synoptline}
{p2colreset}{...}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:aweight}s, {cmd:iweight}s, and {cmd:pweight}s are
allowed; see {help syntax}.{p_end}
INCLUDE help not_strl
{p 4 6 2}
{cmd:markvar()} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables of frequencies, summaries, and command results}


{marker description}{...}
{title:Description}

{pstd}
In this entry, we discuss how to use {cmd:table} to create a table of 
summary statistics.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R tablesummaryQuickstart:Quick start}

        {mansection R tablesummaryRemarksandexamples:Remarks and examples}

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
{it:tabspec}, and their interaction. Interactions can be specified by using the
{cmd:#} operator.

{phang2}
{opt nototals} prevents {opt table} from displaying any totals.

{dlgtab:Statistics}

{marker stat}{...}
{phang}
{opt statistic(statspec)} specifies the statistic to be displayed.  
{cmd:statistic()} may be repeated to request multiple statistics. 
Frequency statistics, summary statistics, and ratio statistics are 
available by specifying 
{opth statistic:(table_summary##freqstat:freqstat)},
{cmd:statistic(}{help table_summary##sumstat:{it:sumstat}} {it:varlist}{cmd:)},
and 
{cmd:statistic(}{help table_summary##ratiostat:{it:ratiostat}} [{varlist}]
[{cmd:,} {it:ratio_options}]{cmd:)}, respectively.  

{phang2}
{cmd:statistic()} may be repeated to request multiple statistics.
  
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

{p2col 11 28 30 2:{opt fvfrequency}}frequency of each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvrawfrequency}}unweighted frequency of each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvproportion}}proportion within each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvrawproportion}}unweighted proportion within each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvpercent}}percentage within each factor-variable level{p_end}
{p2col 11 28 30 2:{opt fvrawpercent}}unweighted percentage within each factor-variable level{p_end}
{p2line 10 2}

{phang2}
{cmd:statistic(}{it:ratiostat} [{varlist}] [{cmd:,} {it:ratio_options}]{cmd:)}
specifies that ratio statistic {it:ratiostat} be computed.  If {it:varlist} is
specified, ratios are computed based on the totals of the specified variables.
If {it:varlist} is not specified, ratios are computed based on frequencies.

{marker ratiostat}{...}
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
{it:cellspec} may contain any variables in {it:rowspec}, {it:colspec},
{it:tabspec}, or an interaction between any of these variables. Interactions
can be specified by using the {cmd:#} operator.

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

{dlgtab:Options}

{phang}
{opt listwise} handles missing values through listwise deletion, meaning
that the entire observation is omitted from the sample if any
variable specified in a {cmd:statistic()} option is missing for that
observation. By default, {cmd:table} will omit an observation only if all
variables specified in all {cmd:statistic()} options are missing for
that observation.

{phang}
{opt missing} specifies that numeric missing values of any variables specified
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
The following option is available with {cmd:table} but is
not shown in the dialog box:

{phang}
{opth markvar(newvar)} generates an indicator variable that identifies the
observations used in the tabulation.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}

{pstd}One-way table with means of {cmd:bmi}{p_end}
{phang2}{cmd:. table region, stat(mean bmi)}

{pstd}One-way table with means and standard deviations of {cmd:bmi}{p_end}
{phang2}{cmd:. table region, stat(mean bmi) stat(sd bmi)}

{pstd}One-way table with statistics placed on rows and categories of
{cmd:region} placed on columns{p_end}
{phang2}{cmd:. table (result) (region), stat(mean bmi) stat(sd bmi)}

{pstd}Table with number of observations in each category of sex and
race, for each category of region{p_end}
{phang2}{cmd:. table region, stat(fvfrequency sex race)}

{pstd}Table with percentage of observations in each category of sex
and race, for each category of region{p_end}
{phang2}{cmd:. table region, stat(fvpercent sex race) nformat(%5.2f)}
{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:table} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{p2colreset}{...}
