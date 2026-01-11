{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect set" "dialog collect_set"}{...}
{vieweralsosee "[TABLES] collect set" "mansection TABLES collectset"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect create" "help collect create"}{...}
{viewerjumpto "Syntax" "collect_set##syntax"}{...}
{viewerjumpto "Menu" "collect_set##menu"}{...}
{viewerjumpto "Description" "collect_set##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_set##linkspdf"}{...}
{viewerjumpto "Example" "collect_set##example"}{...}
{viewerjumpto "Stored results" "collect_set##results"}{...}
{p2colset 1 25 31 2}{...}
{p2col:{bf:[TABLES] collect set} {hline 2}}Set the current (active)
collection{p_end}
{p2col:}({mansection TABLES collectset:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect set} {it:cname}


{phang}
where {it:cname} is the name of an existing collection.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Set current collection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:set} identifies a collection to be the current (active)
collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectsetQuickstart:Quick start}

        {mansection TABLES collectsetRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect create nointeraction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect create interaction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
{phang2}{cmd:. collect dir}{p_end}

{pstd}Set nointeraction to be the current (active) collection;
any {cmd:collect} subcommands will be applied to this collection
by default{p_end}
{phang2}{cmd:. collect set nointeraction}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:set} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of current collection{p_end}
{p2colreset}{...}
