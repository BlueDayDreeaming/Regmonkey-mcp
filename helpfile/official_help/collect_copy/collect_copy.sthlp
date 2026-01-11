{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect copy" "dialog collect_copy"}{...}
{vieweralsosee "[TABLES] collect copy" "mansection TABLES collectcopy"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect create" "help collect create"}{...}
{vieweralsosee "[TABLES] collect drop" "help collect drop"}{...}
{viewerjumpto "Syntax" "collect_copy##syntax"}{...}
{viewerjumpto "Menu" "collect_copy##menu"}{...}
{viewerjumpto "Description" "collect_copy##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_copy##linkspdf"}{...}
{viewerjumpto "Option" "collect_copy##option"}{...}
{viewerjumpto "Example" "collect_copy##example"}{...}
{viewerjumpto "Stored results" "collect_copy##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[TABLES] collect copy} {hline 2}}Copy a collection{p_end}
{p2col:}({mansection TABLES collectcopy:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
{cmd:collect} {cmd:copy} {it:cname} {it:newcname}
[{cmd:,} {cmd:replace}]


{phang}
where {it:cname} is the name of an existing collection and
{it:newcname} is the name of the collection to be created.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Copy collection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:copy} copies a collection in memory into a 
new collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectcopyQuickstart:Quick start}

        {mansection TABLES collectcopyRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{cmd:replace} permits {cmd:collect} {cmd:copy} to overwrite an existing
collection.  {cmd:replace} is required if {it:newcname} already
exists and is not empty.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect create original}{p_end}
{phang2}{cmd:. collect: summarize mpg price i.foreign trunk}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
 
{pstd}Copy the collection original into the new collection {cmd:newcoll}{p_end}
{phang2}{cmd:. collect copy original newcoll}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:copy} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of current collection{p_end}
{p2colreset}{...}
