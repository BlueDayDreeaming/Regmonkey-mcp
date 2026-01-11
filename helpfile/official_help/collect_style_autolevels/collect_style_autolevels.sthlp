{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style autolevels" "dialog collect_style_autolevels""}{...}
{vieweralsosee "[TABLES] collect style autolevels" "mansection TABLES collectstyleautolevels"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect get" "help collect get"}{...}
{vieweralsosee "[TABLES] collect layout" "help collect layout"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{vieweralsosee "[TABLES] collect style use" "help collect style use"}{...}
{viewerjumpto "Syntax" "collect_style_autolevels##syntax"}{...}
{viewerjumpto "Menu" "collect_style_autolevels##menu"}{...}
{viewerjumpto "Description" "collect_style_autolevels##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_autolevels##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_autolevels##options"}{...}
{viewerjumpto "Example" "collect_style_autolevels##example"}{...}
{viewerjumpto "Stored results" "collect_style_autolevels##results"}{...}
{p2colset 1 38 40 2}{...}
{p2col:{bf:[TABLES] collect style autolevels} {hline 2}}Collection styles for automatic dimension levels{p_end}
{p2col:}({mansection TABLES collectstyleautolevels:View complete PDF manual entry}){p_end}
{p2colreset}{...}

{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style autolevels}
{it:dim} [{it:levels}]
[{cmd:,}
{opt name(cname)}
{cmd:clear}]

{pstd}
where {it:cname} is a collection name, {it:dim} is a dimension in the
specified collection, and {it:levels} specifies one or more levels of this dimension.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections >}
{bf:Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:autolevels} specifies the levels of a dimension
that will be automatically displayed when the dimension is included in a
table.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleautolevelsQuickstart:Quick start}

        {mansection TABLES collectstyleautolevelsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies a collection {it:cname} to which the
style is applied.  By default, the style is applied to the current collection.

{phang}
{cmd:clear} removes existing {cmd:collect} {cmd:style} {cmd:autolevels} properties.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect: regress bpsystol age weight}{p_end}
{phang2}
{cmd:. collect: regress bpsystol age weight c.age#c.weight}{p_end}
{phang2}
{cmd:. collect: logit diabetes age weight c.age#c.weight i.region}{p_end}

{pstd}
Specify that coefficients and confidence intervals be displayed automatically
when including the dimension result in the table.  Then, lay out separate
tables for each model fit.{p_end}
{phang2}
{cmd:. collect style autolevels result _r_b _r_ci}{p_end}
{phang2}
{cmd:. collect layout (colname) (result) (cmdset)}{p_end}

{pstd}
Clear the automatic levels for the dimension result, and then
preview the tables{p_end}
{phang2}
{cmd:. collect style autolevels result, clear}{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:autolevels} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(dimname)}}specified dimension{p_end}
{synopt :{cmd:s(levels)}}specified dimension levels{p_end}
{p2colreset}{...}
