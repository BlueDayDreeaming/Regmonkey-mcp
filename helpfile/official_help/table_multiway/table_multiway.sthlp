{smcl}
{* *! version 1.0.4  21jun2022}{...}
{viewerdialog table "dialog table"}{...}
{vieweralsosee "[R] table multiway" "mansection R tablemultiway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table" "help table"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] table oneway" "help table oneway"}{...}
{vieweralsosee "[R] table twoway" "help table twoway"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "table_multiway##syntax"}{...}
{viewerjumpto "Menu" "table_multiway##menu"}{...}
{viewerjumpto "Description" "table_multiway##description"}{...}
{viewerjumpto "Links to PDF documentation" "table_multiway##linkspdf"}{...}
{viewerjumpto "Options" "table_multiway##options"}{...}
{viewerjumpto "Examples" "table_multiway##examples"}{...}
{viewerjumpto "Stored results" "table_multiway##results"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[R] table multiway} {hline 2}}Multiway tables{p_end}
{p2col:}({mansection R tablemultiway:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Table with rows defined by multiple variables

{p 8 16 2}
{cmd:table}
{it:rowvars}
{it:colvar}
{ifin}
[{help table_multiway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{pstd}
Table with columns defined by multiple variables

{p 8 16 2}
{cmd:table}
{it:rowvar}
{cmd:(}{it:colvars}{cmd:)}
{ifin}
[{help table_multiway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{pstd}
Table with rows and columns defined by multiple variables

{p 8 16 2}
{cmd:table}
{cmd:(}{it:rowvars}{cmd:)} {cmd:(}{it:colvars}{cmd:)}
{ifin}
[{help table_multiway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{pstd}
Multiple multiway tables

{p 8 16 2}
{cmd:table}
{cmd:(}{it:rowvars}{cmd:)} {cmd:(}{it:colvars}{cmd:)}
{cmd:(}{it:tabvars}{cmd:)}
{ifin}
[{help table_multiway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{pstd}
Customized multiway tables

{p 8 16 2}
{cmd:table}
{cmd:(}{it:rowspec}{cmd:)} {cmd:(}{it:colspec}{cmd:)}
[{cmd:(}{it:tabspec}{cmd:)}]
{ifin}
[{help table_multiway##weight:{it:weight}}]
[{cmd:,} {it:options}]


{phang}
{it:rowspec}, {it:colspec}, and {it:tabspec} may be empty or
may include variable names or any of the following keywords:

{marker keyword}{...}
{p2col 11 28 30 2:{it:keyword}}Description{p_end}
{p2line 10 2}
{p2col 11 28 30 2: {opt result}}requested statistics{p_end}
{p2col 11 28 30 2: {opt across}}index {opt across()} specifications{p_end}
{p2line 10 2}

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt:{opt totals(totals)}}report only the specified totals{p_end}
{synopt:{opt nototals}}suppress the marginal totals{p_end}

{syntab:Statistics}
{synopt:{opt stat:istic}{cmd:(}{help table_multiway##stat:{it:stat}}[{cmd:,} {help table_multiway##statopts:{it:statopts}}]{cmd:)}}statistic to be reported;
default is {cmd:statistic(frequency)} when no weights are specified and {cmd:statistic(sumw)} otherwise{p_end}

{syntab:Formats}
{synopt:{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)}}specify numeric format{p_end}
{synopt:{cmd:sformat(}{help table_multiway##sformat:{it:sfmt}} [{it:results}]{cmd:)}}specify string format{p_end}

{syntab:Options}
{synopt:{opt listwise}}use listwise deletion to handle missing values{p_end}
{synopt:{opt miss:ing}}treat numeric missing values like other values{p_end}
{synopt:{opt showcounts}}show sample size for all variables in {opt statistic()} option{p_end}
{synopt:{opt zero:counts}}report 0 for empty cell counts{p_end}
{synopt:{opt name(cname)}}collect results into a collection named {it:cname}{p_end}
{synopt:{opt append}}append results to an existing collection{p_end}
{synopt:{opt replace}}replace results of an existing collection{p_end}
{synopt:{opth label(filename)}}specify the collection labels{p_end}
{synopt:{cmd:style(}{it:filename} [{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt:{opth markvar(newvar)}}create {it:newvar} to identify observations used to compute the statistics{p_end}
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
In this entry, we discuss how to use the {cmd:table} command to create tables
displaying frequencies, percentages, and proportions across levels of three or
more variables.  Additionally, we demonstrate how a single {cmd:table} command
can create multiple tables corresponding to levels of variables or different
statistics.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R tablemultiwayQuickstart:Quick start}

        {mansection R tablemultiwayRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt totals(totals)} and {cmd:nototals} control which totals
are to be displayed in the table. By default, all totals are reported.

{phang2}
{opt totals(totals)} specifies that totals be displayed only
for the variables or interactions specified. {it:totals} can contain
{it:rowvars}, {it:colvars}, {it:tabvars}, and interactions between 
any of these variables. Interactions can be specified by using the 
{cmd:#} operator.

{phang2}
{cmd:nototals} prevents {cmd:table} from displaying any totals.

{dlgtab:Statistics}

{phang}
{cmd:statistic(}{it:stat}[{cmd:,} {it:statopts}]{cmd:)} specifies the statistic
to be displayed.  {cmd:statistic()} may be repeated to request multiple
statistics.

{pmore}
Available statistics are

{marker stat}{...}
{p2col 11 28 30 2:{it:stat}}Definition{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt freq:uency}}frequency{p_end}
{p2col 11 28 30 2:{opt sumw}}sum of weights{p_end}
{p2col 11 28 30 2:{opt prop:ortion}}proportion{p_end}
{p2col 11 28 30 2:{opt perc:ent}}percentage{p_end}
{p2col 11 28 30 2:{opt rawprop:ortion}}proportion ignoring optionally specified weights{p_end}
{p2col 11 28 30 2:{opt rawperc:ent}}percentage ignoring optionally specified weights{p_end}
{p2line 10 2}

{pmore}
The following options may be specified in combination with statistics
{cmd:proportion}, {cmd:percent}, {cmd:rawproportion}, and {cmd:rawpercent}:

{marker statopts}{...}
{p2col 11 28 30 2:{it:statopts}}Definition{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt across(cellspec)}}percentages or proportions across levels of variables or interactions{p_end}
{p2col 11 28 30 2:{opt total}}compute overall percentages or proportions{p_end}
{p2line 10 2}

{phang3}
{it:cellspec} may contain {it:rowvars}, {it:colvars}, {it:tabvars}, or an
interaction between any of these variables. Interactions can be specified by
using the {cmd:#} operator.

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
({it:rowspec}, {it:colspec}, and {it:tabspec}).  The default format of these
variables is taken from the dataset.

INCLUDE help tab_fmt

{dlgtab:Options}

{phang}
{cmd:listwise} handles missing values through listwise deletion, meaning that
the entire observation is omitted from the sample if any variable specified in
a {cmd:statistic()} option is missing for that observation. By default,
{cmd:table} will omit an observation only if all variables specified in all
{cmd:statistic()} options are missing for that observation.

{phang}
{cmd:missing} specifies that numeric missing values of any {it:rowvars},
{it:colvars}, or {it:tabvars} be treated as valid categories.  By default,
observations with a numeric missing value in {it:rowvars}, {it:colvars}, or
{it:tabvars} are omitted.

{phang}
{cmd:showcounts} specifies that {cmd:table} report the sample size for
each variable specified in option {cmd:statistic()}.

{phang}
{cmd:zerocounts} specifies that {cmd:table} report a 0 in empty cells
for the {cmd:frequency} statistic.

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

{pstd}Three-way table of frequencies{p_end}
{phang2}{cmd:. table (agegrp) (sex race)}

{pstd}Three-way table of frequencies without totals{p_end}
{phang2}{cmd:. table (agegrp) (sex race), nototals}

{pstd}Table with percentage of observations in each category of race for each
combination of age group and sex{p_end}
{phang2}{cmd:. table (agegrp) (sex race), stat(percent, across(race))}

{pstd}Without totals{p_end}
{phang2}{cmd:. table (agegrp) (sex race), stat(percent, across(race)) nototals}

{pstd}Two-way tables for each level of sex{p_end}
{phang2}{cmd:. table (agegrp) (race) (sex), nototals}

{pstd}Add row and column totals to each table{p_end}
{phang2}{cmd:. table (agegrp) (race) (sex), totals(agegrp#sex sex#race sex)}
{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:table} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{p2colreset}{...}
