{smcl}
{* *! version 1.0.0  14nov2021}{...}
{viewerdialog "collect style tex" "dialog collect_style_tex"}{...}
{vieweralsosee "[TABLES] collect style tex" "mansection TABLES collectstyletex"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect export" "help collect export"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{viewerjumpto "Syntax" "collect_style_tex##syntax"}{...}
{viewerjumpto "Menu" "collect_style_tex##menu"}{...}
{viewerjumpto "Description" "collect_style_tex##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_tex##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_tex##options"}{...}
{viewerjumpto "Examples" "collect_style_tex##examples"}{...}
{viewerjumpto "Stored results" "collect_style_tex##results"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[TABLES] collect style tex} {hline 2}}Collection styles for LaTeX files{p_end}
{p2col:}({mansection TABLES collectstyletex:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Specify styles to be used when exporting a collection to a LaTeX file

{p 8 16 2}
{cmd:collect style tex}
[{cmd:,} {it:options}]


{pstd}
Clear existing LaTeX appearance styles

{p 8 16 2}
{cmd:collect style tex}
[{cmd:,} {opt name(cname)}]


{synoptset 25}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}apply LaTeX styles to collection {it:cname}{p_end}
{synopt :[{cmd:no}]{cmd:begintable}}specify whether to use LaTeX table environment{p_end}
{synopt :[{cmd:no}]{cmd:centering}}specify whether to center table horizontally on the page{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect styles > Styles for LaTeX}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:tex} specifies styles to be used when
exporting a table from a collection to a LaTeX file.

{pstd}
{cmd:collect} {cmd:style} {cmd:tex}, typed without any options, will 
clear the existing LaTeX appearance styles for the current collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyletexQuickstart:Quick start}

        {mansection TABLES collectstyletexRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies that the LaTeX styles be 
applied to collection {it:cname}.

{pmore}
When {opt name(cname)} is specified without any other options,
LaTeX styles are cleared from collection {it:cname}.

{pmore}
The default in both cases is to apply the style changes to the current
collection.

{phang}
{cmd:begintable} and {cmd:nobegintable} control whether to use the LaTeX
table environment.

{phang2}
{cmd:begintable} specifies that {cmd:collect} {cmd:export}
use the LaTeX table environment.
In addition, table titles are specified using {cmd:\caption}.

{phang2}
{cmd:nobegintable} specifies that {cmd:collect} {cmd:export} not
use the LaTeX table environment.

{phang}
{cmd:centering} and {cmd:nocentering} control whether to center the table
horizontally on the page.

{phang2}
{cmd:centering} specifies that {cmd:collect} {cmd:export}
center the table horizontally on the page.

{phang2}
{cmd:nocentering} specifies that {cmd:collect} {cmd:export}
not center the table horizontally on the page.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
{phang2}{cmd:. collect layout (colname) (cmdset#result[_r_b _r_se])}{p_end}

{pstd}Specify that the table not be centered on the page when exported to a
LaTeX file{p_end}
{phang2}{cmd:. collect style tex, nocentering}{p_end}

{pstd}Export the table to a LaTeX file{p_end}
{phang2}{cmd:. collect export tworegs.tex}{p_end}

{pstd}Clear the current LaTeX appearance style{p_end}
{phang2}{cmd:. collect style tex}{p_end}

{pstd}Specify that {cmd:collect export} not use the LaTeX table environment
{p_end}
{phang2}{cmd:. collect style tex, nobegintable}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:tex} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}

