{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect create" "dialog collect_create"}{...}
{vieweralsosee "[TABLES] collect create" "mansection TABLES collectcreate"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect combine" "help collect combine"}{...}
{vieweralsosee "[TABLES] collect copy" "help collect copy"}{...}
{viewerjumpto "Syntax" "collect_create##syntax"}{...}
{viewerjumpto "Menu" "collect_create##menu"}{...}
{viewerjumpto "Description" "collect_create##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_create##linkspdf"}{...}
{viewerjumpto "Option" "collect_create##option"}{...}
{viewerjumpto "Example" "collect_create##example"}{...}
{viewerjumpto "Stored results" "collect_create##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[TABLES] collect create} {hline 2}}Create a new collection{p_end}
{p2col:}({mansection TABLES collectcreate:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {cmd:create} {it:newcname}
[{cmd:,} {cmd:replace}]


{phang}
where {it:newcname} is the name of the new collection.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Create collection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:create} creates a new, empty collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectcreateRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{cmd:replace} permits {cmd:collect} {cmd:create} to overwrite an existing
collection.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}

{pstd}Create a collection, which will become the current collection, and
store summary statistics and estimation results in this collection{p_end}
{phang2}{cmd:. collect create finaltable}{p_end}
{phang2}{cmd:. collect: summarize mpg price i.foreign trunk}{p_end}
{phang2}{cmd:. collect: logit foreign price c.mpg##c.trunk}{p_end}
{phang2}{cmd:. collect: margins, dydx(*)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:create} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of current collection{p_end}
{p2colreset}{...}

