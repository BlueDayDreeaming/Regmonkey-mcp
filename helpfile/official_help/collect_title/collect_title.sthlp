{smcl}
{* *! version 1.0.1  15mar2022}{...}
{viewerdialog "collect title" "dialog collect_title"}{...}
{vieweralsosee "[TABLES] collect title" "mansection TABLES collecttitle"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style title" "help collect style title"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{viewerjumpto "Syntax" "collect_title##syntax"}{...}
{viewerjumpto "Menu" "collect_title##menu"}{...}
{viewerjumpto "Description" "collect_title##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_title##linkspdf"}{...}
{viewerjumpto "Options" "collect_title##options"}{...}
{viewerjumpto "Example" "collect_title##example"}{...}
{viewerjumpto "Stored results" "collect_title##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[TABLES] collect title} {hline 2}}Add a custom table title in a collection{p_end}
{p2col:}({mansection TABLES collecttitle:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect title} {cmd:"}{it:string}{cmd:"}
[{cmd:,} {it:options}]

{marker optstable}{...}
{synoptset 20}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}specify custom table title for collection {it:cname}{p_end}
{synopt :{opt clear}}remove custom table title{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:title} manages the creation of a custom table title
in a collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collecttitleQuickstart:Quick start}

        {mansection TABLES collecttitleRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies the collection to which the custom table title is
added or removed.  By default, the custom table title change is applied to the
current collection.

{phang}
{opt clear} removes the existing custom table title.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect: regress bpsystol age weight}{p_end}
{phang2}{cmd:. collect: regress bpsystol age weight c.age#c.weight}{p_end}
{phang2}{cmd:. collect layout (colname#result[_r_b _r_se]) (cmdset)}{p_end}

{pstd}Specify the custom table title "Models for systolic blood pressure",
and then preview the table{p_end}
{phang2}{cmd:. collect title "Models for systolic blood pressure"}{p_end}
{phang2}{cmd:. collect preview}{p_end}

{pstd}Clear the current custom table title, and then preview the table{p_end}
{phang2}{cmd:. collect title, clear}{p_end}
{phang2}{cmd:. collect preview}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:title} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
