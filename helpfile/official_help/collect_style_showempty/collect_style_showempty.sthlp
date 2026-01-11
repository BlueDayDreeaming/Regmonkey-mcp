{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style showempty" "stata tablesbuilder"}{...}
{vieweralsosee "[TABLES] collect style showempty" "mansection TABLES collectstyleshowempty"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style showbase" "help collect style showbase"}{...}
{vieweralsosee "[TABLES] collect style showomit" "help collect style showomit"}{...}
{viewerjumpto "Syntax" "collect_style_showempty##syntax"}{...}
{viewerjumpto "Menu" "collect_style_showempty##menu"}{...}
{viewerjumpto "Description" "collect_style_showempty##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_showempty##linkspdf"}{...}
{viewerjumpto "Option" "collect_style_showempty##option"}{...}
{viewerjumpto "Example" "collect_style_showempty##example"}{...}
{viewerjumpto "Stored results" "collect_style_showempty##results"}{...}
{p2colset 1 37 39 2}{...}
{p2col:{bf:[TABLES] collect style showempty} {hline 2}}Collection styles for
displaying empty cells{p_end}
{p2col:}({mansection TABLES collectstyleshowempty:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style showempty}
{{cmd:on} | {cmd:off}}
[{cmd:,} {opt name(cname)}]

{pstd}
where {it:cname} is a collection name.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:showempty} controls the visibility of
coefficients and related statistics in empty cells of factor-variable
interactions in estimation results.  When results corresponding to empty cells
are included in a collection, you can specify whether these should be shown or
omitted from your tables.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleshowemptyRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{opt name(cname)} specifies a collection {it:cname} to which the style is
applied.  By default, the style is applied to the current collection.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. replace agegrp = . if race==3 & agegrp==6}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol agegrp#race}

{pstd}
Do not show empty cells in tables{p_end}
{phang2}{cmd:. collect style showempty off}{p_end}
{phang2}{cmd:. collect layout (colname) (result)}

{pstd}
Show empty cells in tables{p_end}
{phang2}{cmd:. collect style showempty on}{p_end}
{phang2}{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:showempty} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
