{smcl}
{* *! version 1.0.4  21jun2022}{...}
{viewerdialog table "dialog table"}{...}
{vieweralsosee "[R] table oneway" "mansection R tableoneway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table" "help table"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] table multiway" "help table multiway"}{...}
{vieweralsosee "[R] table twoway" "help table twoway"}{...}
{vieweralsosee "[R] tabulate oneway" "help tabulate_oneway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "table_oneway##syntax"}{...}
{viewerjumpto "Menu" "table_oneway##menu"}{...}
{viewerjumpto "Description" "table_oneway##description"}{...}
{viewerjumpto "Links to PDF documentation" "table_oneway##linkspdf"}{...}
{viewerjumpto "Options" "table_oneway##options"}{...}
{viewerjumpto "Examples" "table_oneway##examples"}{...}
{viewerjumpto "Stored results" "table_oneway##results"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[R] table oneway} {hline 2}}One-way tabulation{p_end}
{p2col:}({mansection R tableoneway:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Basic one-way tabulation

{p 8 16 2}
{cmd:table}
{varname}
{ifin}
[{help table_oneway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{pstd}
Customized one-way tabulation

{p 8 16 2}
{cmd:table}
[{cmd:(}{it:rowspec}{cmd:)}] [{cmd:(}{it:colspec}{cmd:)}]
{ifin}
[{help table_oneway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{phang}
{it:rowspec} and {it:colspec} may be empty or may include {it:varname}, 
{cmd:result}, or {it:varname} and {cmd:result}, where
{cmd:result} refers to the requested statistics.  

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt:{opt nototals}}suppress the marginal totals{p_end}

{syntab:Statistics}
{synopt:{opth stat:istic(table_oneway##stat:stat)}}statistic to be reported; default is {cmd:statistic(frequency)} when no weights are specified and {cmd:statistic(sumw)} otherwise{p_end}

{syntab:Formats}
{synopt:{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)}}specify numeric format{p_end}
{synopt:{cmd:sformat(}{help table_oneway##sformat:{it:sfmt}} [{it:results}]{cmd:)}}specify string format{p_end}

{syntab:Options}
{synopt:{opt miss:ing}}treat numeric missing values of {it:varname} like other values{p_end}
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
In this entry, we discuss how to use {cmd:table} to create a one-way
tabulation, including frequencies, percentages, and proportions.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R tableonewayQuickstart:Quick start}

        {mansection R tableonewayRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:nototals} prevents {cmd:table} from displaying the row or 
column totals.

{dlgtab:Statistics}

{phang}
{opt statistic(stat)} specifies the statistic to be displayed.  
{cmd:statistic()} may be repeated to request multiple statistics.  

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
{cmd:missing} specifies that numeric missing values of {it:varname} be treated
as valid categories.  By default, observations with a numeric missing value in
{it:varname} are omitted.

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

{pstd}One-way table of frequencies{p_end}
{phang2}{cmd:. table hlthstat}

{pstd}Include frequency of missing values{p_end}
{phang2}{cmd:. table hlthstat, missing}

{pstd}One-way table of frequencies without totals{p_end}
{phang2}{cmd:. table hlthstat, nototals}

{pstd}One-way table of percentages{p_end}
{phang2}{cmd:. table hlthstat, stat(percent)}

{pstd}Add formatting{p_end}
{phang2}{cmd:. table hlthstat, stat(percent) nformat(%5.2f)}

{pstd}One-way table of frequencies and percentages{p_end}
{phang2}{cmd:. table hlthstat, stat(frequency) stat(percent)}
{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:table} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{p2colreset}{...}
