{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style showbase" "stata tablesbuilder"}{...}
{vieweralsosee "[TABLES] collect style showbase" "mansection TABLES collectstyleshowbase"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style showempty" "help collect style showempty"}{...}
{vieweralsosee "[TABLES] collect style showomit" "help collect style showomit"}{...}
{viewerjumpto "Syntax" "collect_style_showbase##syntax"}{...}
{viewerjumpto "Menu" "collect_style_showbase##menu"}{...}
{viewerjumpto "Description" "collect_style_showbase##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_showbase##linkspdf"}{...}
{viewerjumpto "Option" "collect_style_showbase##option"}{...}
{viewerjumpto "Example" "collect_style_showbase##example"}{...}
{viewerjumpto "Stored results" "collect_style_showbase##results"}{...}
{p2colset 1 36 38 2}{...}
{p2col:{bf:[TABLES] collect style showbase} {hline 2}}Collection styles for displaying base levels{p_end}
{p2col:}({mansection TABLES collectstyleshowbase:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style showbase}
{{cmd:off} | {cmd:factor} | {cmd:all}}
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
{cmd:collect} {cmd:style} {cmd:showbase} controls the visibility of
coefficients and related statistics for base levels of factor variables and
interactions in estimation results.  When results corresponding to factor
variables are included in your collection, you may specify that base levels
are never shown, that base levels are shown in the main effects but not
interactions, or that base levels are shown in both the main effects and
interactions in your tables.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleshowbaseRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{opt name(cname)} specifies a collection {it:cname} to which the style is
applied.  By default, the style is applied to the current collection.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b _r_se : regress bpsystol sex##agegrp}{p_end}
{phang2}
{cmd:. collect layout (colname) (result)}

{pstd}
Suppress the base levels for the main effects of factor variables
and base levels for interaction terms, then preview the table{p_end}
{phang2}
{cmd:. collect style showbase off}{p_end}
{phang2}
{cmd:. collect preview}

{pstd}
Display only the base levels for the main effects of factor
variables but not for interaction terms, then preview the table{p_end}
{phang2}
{cmd:. collect style showbase factor}{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:showbase} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
