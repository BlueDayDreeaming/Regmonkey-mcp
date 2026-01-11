{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style html" "dialog collect_style_html"}{...}
{vieweralsosee "[TABLES] collect style html" "mansection TABLES collectstylehtml"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect export" "help collect export"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{viewerjumpto "Syntax" "collect_style_html##syntax"}{...}
{viewerjumpto "Menu" "collect_style_html##menu"}{...}
{viewerjumpto "Description" "collect_style_html##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_html##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_html##options"}{...}
{viewerjumpto "Example" "collect_style_html##example"}{...}
{viewerjumpto "Stored results" "collect_style_html##results"}{...}
{p2colset 1 32 34 2}{...}
{p2col:{bf:[TABLES] collect style html} {hline 2}}Collection styles for HTML files{p_end}
{p2col:}({mansection TABLES collectstylehtml:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Specify styles to be used when exporting a collection to an HTML file

{p 8 16 2}
{cmd:collect style html}
[{cmd:,} {it:options}]


{pstd}
Clear existing HTML appearance styles

{p 8 16 2}
{cmd:collect style html}
[{cmd:,}
{opt name(cname)}]

{synoptset 20}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}apply HTML styles to collection {it:cname}{p_end}
{synopt :[{cmd:no}]{cmd:bcollapse}}collapse adjacent cell borders{p_end}
{synopt :[{cmd:no}]{cmd:useth}}use HTML tag {cmd:<th>} for header cells{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect styles > Styles for HTML}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:html} specifies styles to be used when
exporting a table from a collection to an HTML file.

{pstd}
{cmd:collect} {cmd:style} {cmd:html}, typed without any options, will clear
the existing HTML appearance styles for the current collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstylehtmlQuickstart:Quick start}

        {mansection TABLES collectstylehtmlRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies that the HTML styles be applied to collection
{it:cname}.

{pmore}
When {opt name(cname)} is specified without any other options, HTML styles are
cleared from collection {it:cname}.

{pmore}
The default in both cases is to apply the style changes to the current
collection.

{phang}
{cmd:bcollapse} and {cmd:nobcollapse} control whether adjacent cell borders
are collapsed into a single border.

{phang2}
{cmd:bcollapse}, the default, specifies that {cmd:collect} {cmd:export}
collapse adjacent cell borders into a single border.

{phang2}
{cmd:nobcollapse} specifies that {cmd:collect} {cmd:export} not collapse
adjacent cell borders into a single border.

{phang}
{cmd:useth} and {cmd:nouseth} control which HTML tag to use for header cells.

{phang2}
{cmd:useth} specifies that {cmd:collect} {cmd:export} use the HTML tag
{cmd:<th>} for header cells.

{phang2}
{cmd:nouseth}, the default, specifies that {cmd:collect} {cmd:export} use the
HTML tag {cmd:<td>} rather than {cmd:<th>} for header cells.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b: regress bpsystol bmi}{p_end}
{phang2}
{cmd:. collect _r_b: regress bpsystol bmi age}{p_end}
{phang2}
{cmd:. collect layout (colname) (cmdset#result)}

{pstd}
Specify that tables exported from the current collection to an HTML file use
tag {cmd:<th>} for header cells, instead of the default tag {cmd:<td>}{p_end}
{phang2}
{cmd:. collect style html, useth}

{pstd}
Export a table from the current collection to an HTML file{p_end}
{phang2}
{cmd:. collect export tworegs.html}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:html} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
