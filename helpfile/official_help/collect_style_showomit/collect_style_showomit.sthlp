{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style showomit" "stata tablesbuilder"}{...}
{vieweralsosee "[TABLES] collect style showomit" "mansection TABLES collectstyleshowomit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style showbase" "help collect style showbase"}{...}
{vieweralsosee "[TABLES] collect style showempty" "help collect style showempty"}{...}
{viewerjumpto "Syntax" "collect_style_showomit##syntax"}{...}
{viewerjumpto "Menu" "collect_style_showomit##menu"}{...}
{viewerjumpto "Description" "collect_style_showomit##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_showomit##linkspdf"}{...}
{viewerjumpto "Option" "collect_style_showomit##option"}{...}
{viewerjumpto "Example" "collect_style_showomit##example"}{...}
{viewerjumpto "Stored results" "collect_style_showomit##results"}{...}
{p2colset 1 36 38 2}{...}
{p2col:{bf:[TABLES] collect style showomit} {hline 2}}Collection styles for displaying omitted coefficients{p_end}
{p2col:}({mansection TABLES collectstyleshowomit:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style showomit}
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
{cmd:collect} {cmd:style} {cmd:showomit} controls the visibility of
coefficients and related statistics for omitted covariates in estimation
results.  When collecting results from a model in which covariates have been
omitted, you can specify whether these omitted covariates should be shown or
omitted from your tables.



{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleshowomitRemarksandexamples:Remarks and examples}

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
{phang2}{cmd:. generate toignore = weight}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol agegrp#race weight toignore}

{pstd}
Do not show omitted variables in tables{p_end}
{phang2}{cmd:. collect style showomit off}{p_end}
{phang2}{cmd:. collect layout (colname) (result)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:showomit} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
