{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect rename" "dialog collect_rename"}{...}
{vieweralsosee "[TABLES] collect rename" "mansection TABLES collectrename"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect copy" "help collect copy"}{...}
{vieweralsosee "[TABLES] collect create" "help collect create"}{...}
{viewerjumpto "Syntax" "collect_rename##syntax"}{...}
{viewerjumpto "Menu" "collect_rename##menu"}{...}
{viewerjumpto "Description" "collect_rename##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_rename##linkspdf"}{...}
{viewerjumpto "Option" "collect_rename##option"}{...}
{viewerjumpto "Example" "collect_rename##example"}{...}
{viewerjumpto "Stored results" "collect_rename##results"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[TABLES] collect rename} {hline 2}}Rename a collection{p_end}
{p2col:}({mansection TABLES collectrename:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect rename} {it:cname} {it:newcname}
[{cmd:,} {cmd:replace}]


{phang}
where {it:cname} is the name of an existing collection and
{it:newcname} is the new name for the existing collection.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Rename collection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:rename} changes the name associated with a collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectrenameQuickstart:Quick start}

        {mansection TABLES collectrenameRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{cmd:replace} permits {cmd:collect} {cmd:rename} to overwrite an existing
collection.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
{phang2}{cmd:. collect dir}{p_end}

{pstd}Rename the collection default to regress_results{p_end}
{phang2}{cmd:. collect rename default regress_results}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:rename} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of current collection{p_end}
{p2colreset}{...}
