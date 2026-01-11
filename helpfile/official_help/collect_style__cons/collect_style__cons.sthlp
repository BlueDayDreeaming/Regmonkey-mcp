{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style _cons" "dialog collect_style__cons"}{...}
{vieweralsosee "[TABLES] collect style _cons" "mansection TABLES collectstyle_cons"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style cell" "help collect style cell"}{...}
{viewerjumpto "Syntax" "collect_style__cons##syntax"}{...}
{viewerjumpto "Menu" "collect_style__cons##menu"}{...}
{viewerjumpto "Description" "collect_style__cons##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style__cons##linkspdf"}{...}
{viewerjumpto "Option" "collect_style__cons##option"}{...}
{viewerjumpto "Example" "collect_style__cons##example"}{...}
{viewerjumpto "Stored results" "collect_style__cons##results"}{...}
{p2colset 1 33 35 2}{...}
{p2col:{bf:[TABLES] collect style _cons} {hline 2}}Collection styles for intercept position{p_end}
{p2col:}({mansection TABLES collectstyle_cons:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style _cons}
{{cmd:first} | {cmd:last}}
[{cmd:,}
{opt name(cname)}]

{phang}
where {it:cname} is a collection name.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:_cons} specifies the position of the intercept
for estimation results included in tables.  The intercept may be placed at the
end of the list of covariates or at the beginning.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyle_consRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{opt name(cname)} specifies a collection {it:cname} to which the style for the
intercept position is applied.  By default, the style is applied to the
current collection.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b: regress bpsystol i.agegrp}{p_end}
{phang2}
{cmd:. collect layout (result) (colname)}

{pstd}
Display regression constant first instead of last and preview table{p_end}
{phang2}
{cmd:. collect style _cons first}{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:_cons} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
