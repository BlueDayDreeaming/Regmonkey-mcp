{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style table" "dialog collect_style_table"}{...}
{vieweralsosee "[TABLES] collect style table" "mansection TABLES collectstyletable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style header" "help collect style header"}{...}
{viewerjumpto "Syntax" "collect_style_table##syntax"}{...}
{viewerjumpto "Menu" "collect_style_table##menu"}{...}
{viewerjumpto "Description" "collect_style_table##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_table##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_table##options"}{...}
{viewerjumpto "Example" "collect_style_table##example"}{...}
{viewerjumpto "Stored results" "collect_style_table##results"}{...}
{p2colset 1 33 35 2}{...}
{p2col:{bf:[TABLES] collect style table} {hline 2}}Collection styles for table headers{p_end}
{p2col:}({mansection TABLES collectstyletable:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style table}
[{cmd:,} {it:options}]

{synoptset 25}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}specify table header styles for collection {it:cname}{p_end}
{synopt :{opt nodelimiter}}place factor-variable and interaction elements in separate
cells without a delimiter{p_end}
{synopt :{opt delimiter(delim)}}use {it:delim} to delimit interaction terms composed
in a single cell{p_end}
{synopt :{opt atdelimiter(atdelim)}}use {it:atdelim} to delimit interaction terms containing
the {cmd:@} symbol{p_end}
{synopt :{opt bardelimiter(bardelim)}}use {it:bardelim} to delimit interaction terms containing
the {cmd:|} symbol{p_end}
{synopt :{opt binder(binder)}}use {it:binder} to separate factor variables from their levels{p_end}
{synopt :{opt dimdelimiter(dimdelim)}}use {it:dimdelim} to delimit table headers{p_end}
{synopt :{opt dimbinder(dimbinder)}}use {it:dimbinder} to separate dimensions from their levels{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:table} specifies table header style properties.
When {cmd:collect} {cmd:layout} specifies that multiple tables be created,
{cmd:collect} {cmd:style} {cmd:table} determines how the headers
for each of the tables are displayed.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyletableQuickstart:Quick start}

        {mansection TABLES collectstyletableRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies the collection to which table header style
properties are to be applied.  By default, properties are applied to the
current collection.

{phang}
{cmd:nodelimiter}, {cmd:delimiter()}, {cmd:atdelimiter()}, and
{cmd:bardelimiter()} control how to compose factor-variable and interaction
terms in headers.

{phang2}
{cmd:nodelimiter}, the default, specifies that factor-variable and interaction
term elements (matrix stripe elements) be split into separate cells.

{phang2}
{opt delimiter(delim)} specifies that factor-variable and interaction
term elements (matrix stripe elements) be composed in a single cell.

{pmore2}
The variables in an interaction term are composed in a single cell using
{it:delim} as the delimiter.

{pmore2}
Factor-variable terms serve as their own dimension nested within the stripe
dimensions {cmd:coleq}, {cmd:colname}, {cmd:roweq}, and {cmd:rowname}.  Option
{cmd:binder()} controls how levels of factor variables are composed within a
single cell.

{phang2}
{opt atdelimiter(atdelim)} specifies that {it:atdelim} be used to delimit
interaction terms containing the {cmd:@} symbol.  This option is applicable
when, for example, working with results from {cmd:contrast}, {cmd:mean},
{cmd:proportion}, {cmd:ratio}, and {cmd:total}.

{phang2}
{opt bardelimiter(bardelim)} specifies that {it:bardelim} be used to delimit
interaction terms containing the {cmd:|} symbol.  This option is applicable
when, for example, working with results from {cmd:anova} and {cmd:manova}.

{phang}
{opt binder(binder)} specifies how to compose levels of factor variables within
a single cell.

{pmore}
The binder will be applied as long as the factor variable and its levels are
not hidden.  Note that the default style used by {cmd:collect}, which is
{cmd:style-default.stjson}, will hide the dimension from the headers.  You can
use {helpb collect style header} to specify whether to display the label or
name for a dimension and whether to display the label or value for the level of
a dimension.

{phang}
{opt dimdelimiter(dimdelim)} specifies how to delimit table headers
composed from multiple dimensions.  The default is to use a comma as the 
delimiter.

{phang}
{opt dimbinder(dimbinder)} specifies how dimension-level pairs are
composed within the table headers.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect _r_b _r_se: logit heartatk bpsystol bmi}{p_end}
{phang2}{cmd:. collect _r_b _r_se : logit heartatk bpsystol age}{p_end}
{phang2}{cmd:. collect label levels cmdset 1 "Model 1 (BMI adjusted)"  2 "Model 2 (age adjusted)"}{p_end}
{phang2}{cmd:. collect layout () (cmdset) (colname[bpsystol]#result)}

{pstd}
Use a colon, with spaces on each side, to delimit the dimensions in the table
header.  Then, preview the table{p_end}
{phang2}{cmd:. collect style table, dimdelimiter(" : ")}{p_end}
{phang2}{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:table} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
