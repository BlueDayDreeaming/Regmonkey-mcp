{smcl}
{* *! version 1.0.4  21jun2022}{...}
{viewerdialog table "dialog table"}{...}
{vieweralsosee "[R] table twoway" "mansection R tabletwoway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table" "help table"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] table multiway" "help table multiway"}{...}
{vieweralsosee "[R] table oneway" "help table oneway"}{...}
{vieweralsosee "[R] tabulate twoway" "help tabulate_twoway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "table_twoway##syntax"}{...}
{viewerjumpto "Menu" "table_twoway##menu"}{...}
{viewerjumpto "Description" "table_twoway##description"}{...}
{viewerjumpto "Links to PDF documentation" "table_twoway##linkspdf"}{...}
{viewerjumpto "Options" "table_twoway##options"}{...}
{viewerjumpto "Examples" "table_twoway##examples"}{...}
{viewerjumpto "Stored results" "table_twoway##results"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[R] table twoway} {hline 2}}Two-way tabulation{p_end}
{p2col:}({mansection R tabletwoway:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Basic two-way tabulation

{p 8 16 2}
{cmd:table}
{it:rowvar}
{it:colvar}
{ifin}
[{help table_twoway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{pstd}
Customized two-way tabulation

{p 8 16 2}
{cmd:table}
[{cmd:(}{it:rowspec}{cmd:)}] [{cmd:(}{it:colspec}{cmd:)}]
{ifin}
[{help table_twoway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{phang}
{it:rowspec} may be empty or may include {it:rowvar}, {cmd:result}, or 
{it:rowvar} and {cmd:result}, where
{cmd:result} refers to the requested statistics.  

{phang}
{it:colspec} may be empty or may include {it:colvar}, {cmd:result}, or
{it:colvar} and {cmd:result}, where
{cmd:result} refers to the requested statistics.  

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt:{opt totals(totals)}}report only the specified totals{p_end}
{synopt:{opt nototals}}suppress the marginal totals{p_end}

{syntab:Statistics}
{synopt:{opt stat:istic}{cmd:(}{help table_twoway##stat:{it:stat}}[{cmd:,} {help table_twoway##statopts:{it:statopts}}]{cmd:)}}statistic to be reported; default is {cmd:statistic(frequency)} when no weights are specified and
{cmd:statistic(sumw)} otherwise{p_end}

{syntab:Formats}
{synopt:{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)}}specify numeric format{p_end}
{synopt:{cmd:sformat(}{help table_twoway##sformat:{it:sfmt}} [{it:results}]{cmd:)}}specify string format{p_end}

{syntab:Options}
{synopt:{opt miss:ing}}treat numeric missing values of {it:rowvar} and {it:colvar} like other values{p_end}
{synopt:{opt zero:counts}}report 0 for empty cell counts{p_end}
{synopt:{opt name(cname)}}collect results into a collection named {it:cname}{p_end}
{synopt:{opt append}}append results to an existing collection{p_end}
{synopt:{opt replace}}replace results of an existing collection{p_end}
{synopt:{opth label(filename)}}specify the collection labels{p_end}
{synopt:{cmd:style(}{it:filename} [{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt:{opth markvar(newvar)}}create {it:newvar} that identifies observations used in the tabulation{p_end}
{synoptline}
{p2colreset}{...}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:aweight}s, {cmd:iweight}s, and {cmd:pweight}s are
allowed; see {help weight}.{p_end}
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
In this entry, we discuss how to use {cmd:table} to create a two-way
tabulation, including frequencies, percentages, and proportions.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R tabletwowayQuickstart:Quick start}

        {mansection R tabletwowayRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt totals(totals)} and {opt nototals} control which totals
are to be displayed in the table. By default, all totals are reported.

{phang2}
{opt totals(totals)} specifies which margin totals to display in the
reported table. {it:totals} can contain {it:rowvar}, {it:colvar},
and their interaction. Interactions can be specified by using the
{cmd:#} operator.

{phang2}
{opt nototals} prevents {opt table} from displaying any totals.

{dlgtab:Statistics}

{phang}
{cmd:statistic(}{it:stat}[{cmd:,} {it:statopts}]{cmd:)} specifies the
statistic to be displayed.  {cmd:statistic()} may be repeated to request
multiple statistics.  

{pmore}
Available statistics are

{marker stat}{...}
{p2col 11 27 29 2:{it:stat}}Definition{p_end}
{p2line 10 2}
{p2col 11 27 29 2:{opt freq:uency}}frequency{p_end}
{p2col 11 27 29 2:{opt sumw}}sum of weights{p_end}
{p2col 11 27 29 2:{opt prop:ortion}}proportion{p_end}
{p2col 11 27 29 2:{opt perc:ent}}percentage{p_end}
{p2col 11 27 29 2:{opt rawprop:ortion}}proportion ignoring optionally specified weights{p_end}
{p2col 11 27 29 2:{opt rawperc:ent}}percentage ignoring optionally specified weights{p_end}
{p2line 10 2}

{pmore}
The following options may be specified in combination with statistics
{cmd:proportion}, {cmd:percent}, {cmd:rawproportion}, and {cmd:rawpercent}: 

{marker statopts}{...}
{p2col 11 27 29 2:{it:statopts}}Definition{p_end}
{p2line 10 2}
{p2col 11 27 29 2:{opt across(rowvar)}}percentages or proportions across rows{p_end}
{p2col 11 27 29 2:{opt across(colvar)}}percentages or proportions across columns{p_end}
{p2col 11 27 29 2:{opt total}}compute overall percentages or proportions{p_end}
{p2line 10 2}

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
({it:rowspec} and {it:colspec}).  The default format of these variables is
taken from the dataset.

INCLUDE help tab_fmt

{dlgtab:Options}

{phang}
{cmd:missing} specifies that numeric missing values of {it:rowvar} or
{it:colvar} be treated as valid categories.  By default, observations with a
numeric missing value in {it:rowvar} or {it:colvar} are omitted.

{phang}
{cmd:zerocounts} specifies that {cmd:table} report a 0 in empty cells for the
{cmd:frequency} statistic.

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
The following option is available with {cmd:table} but is not shown in the
dialog box:

{phang}
{opth markvar(newvar)} generates an indicator variable that identifies the
observations used in the tabulation.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}

{pstd}Two-way table of frequencies{p_end}
{phang2}{cmd:. table hlthstat sex}

{pstd}Two-way table with percentage of observations in each cell{p_end}
{phang2}{cmd:. table hlthstat sex, stat(percent)}

{pstd}Add formatting{p_end}
{phang2}{cmd:. table hlthstat sex, stat(percent) nformat(%5.2f) sformat("%s%%")}

{pstd}Two-way table of frequencies and percentages{p_end}
{phang2}{cmd:. table hlthstat sex, stat(percent) stat(frequency)}

{pstd}Include only the totals for each category of sex{p_end}
{phang2}{cmd:. table hlthstat sex, stat(percent) stat(frequency) totals(sex)}

{pstd}Table with percentage of observations across categories of hlthstat for
each category of sex{p_end}
{phang2}{cmd:. table hlthstat sex, stat(percent, across(hlthstat))}
{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:table} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{p2colreset}{...}
