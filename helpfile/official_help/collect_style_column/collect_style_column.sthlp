{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style column" "dialog collect_style_column"}{...}
{vieweralsosee "[TABLES] collect style column" "mansection TABLES collectstylecolumn"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style header" "help collect style header"}{...}
{vieweralsosee "[TABLES] collect style row" "help collect style row"}{...}
{viewerjumpto "Syntax" "collect_style_column##syntax"}{...}
{viewerjumpto "Menu" "collect_style_column##menu"}{...}
{viewerjumpto "Description" "collect_style_column##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_column##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_column##options"}{...}
{viewerjumpto "Example" "collect_style_column##example"}{...}
{viewerjumpto "Stored results" "collect_style_column##results"}{...}
{p2colset 1 34 36 2}{...}
{p2col:{bf:[TABLES] collect style column} {hline 2}}Collection styles for column headers{p_end}
{p2col:}({mansection TABLES collectstylecolumn:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style column}
[{cmd:,} {it:options}]

{synoptset 25 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt name(cname)}}specify column header styles for collection {it:cname}{p_end}
{synopt :{opt nodelimiter}}place factor-variable and interaction elements in separate
cells without a delimiter{p_end}
{synopt :{opt delimiter(delim)}}use {it:delim} to delimit interaction terms composed
in a single cell{p_end}
{synopt :{opt atdelimiter(atdelim)}}use {it:atdelim} to delimit interaction terms containing
the {cmd:@} symbol{p_end}
{synopt :{opt bardelimiter(bardelim)}}use {it:bardelim} to delimit interaction terms containing
the {cmd:|} symbol{p_end}
{synopt :{opt binder(binder)}}use {it:binder} to separate factor variables from their levels{p_end}
{synopt :{opt dups(dups)}}specify how duplicate headers are displayed{p_end}
{synopt :{opt position(colpos)}}specify the position of the column header to be filled first{p_end}

{syntab:SMCL/Text}
{synopt :{opt extraspace(#)}}specify the number of extra spaces between columns in SMCL and plain text{p_end}
{synopt :{opt width(widthspec)}}specify how to distribute column widths{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:column} specifies column header style
properties.  {cmd:collect} {cmd:style} {cmd:column} determines how factor
variables are displayed in column headers, how duplicates are reported,
whether headers are filled from top to bottom or from bottom to top, and the
width and spacing of columns.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstylecolumn:Quick start}

        {mansection TABLES collectstylecolumn:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection to which column header style
properties are to be applied.  By default, properties are applied to the
current collection.

{phang}
{cmd:nodelimiter}, {cmd:delimiter()}, {cmd:atdelimiter()}, and
{cmd:bardelimiter()} control how to compose factor-variable and interaction
terms in headers.

{phang2}
{cmd:nodelimiter} specifies that factor-variable and interaction term elements
(matrix stripe elements) be split into separate cells.

{phang2}
{opt delimiter(delim)} specifies that factor-variable and interaction term
elements (matrix stripe elements) be composed in a single cell.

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
{opt binder(binder)} specifies how to compose levels of factor variables
within a single cell.  {it:binder} will be used to separate factor variables
from their levels.

{phang2}
The binder will be applied as long as the factor variable and its levels are
not hidden.  Note that the default style used by {cmd:collect}, which is
{cmd:style-default.stjson}, will hide the dimension title from the headers.
You can use {helpb collect style header} to specify whether to display the
label or name for a dimension and whether to display the label or value for
the level of a dimension.

{phang}
{opt dups(dups)} controls how to handle duplicate header elements.  {it:dups}
is one of {cmd:repeat}, {cmd:first}, or {cmd:center}.

{phang2}
{cmd:dups(repeat)}, the default, specifies that {cmd:collect} repeat duplicate
header elements.

{phang2}
{cmd:dups(first)} specifies that {cmd:collect} hide all duplicate header
elements, except the first.

{phang2}
{cmd:dups(center)} specifies that {cmd:collect} horizontally center duplicate
header elements, where the header element spans the duplicate header cell
locations.  When this style is not supported, such as when exporting to
Markdown, {cmd:dups(first)} is used instead.

{phang}
{opt position(colpos)} specifies how column headers are filled in when one or
more levels of a dimension occupy more than one cell.  This option is used
when factor variables are displayed in the column headers.  {it:colpos} may be
{cmd:top} or {cmd:bottom}.

{phang2}
{cmd:position(top)} is the default and specifies that {cmd:collect} fill in
column headers starting with the topmost cell.  This will result in some empty
cells on the bottom for unbalanced column dimensions.

{phang2}
{cmd:position(bottom)} specifies that {cmd:collect} shift the column header
cells to the bottom so that the cells in the last row are all filled in.  This
will result in some empty cells on the top for unbalanced column dimensions.

{dlgtab:SMCL/Text}

{phang}
{opt extraspace(#)} specifies extra spaces to pad columns when exporting to
SMCL and plain text.  The first column gets {it:#} extra spaces added on the
right.  The last column gets {it:#} extra spaces added on the left.  The
middle columns get {it:#} extra spaces added on both sides.  The default is
{cmd:extraspace(0)}.

{phang}
{opt width(widthspec)} specifies how to distribute the column widths for the
items.  Row header widths are not affected by this option.

{phang2}
{cmd:width(asis)}, the default, specifies that column widths be determined
separately, with each column being as wide as necessary to accommodate the
widest cell contents within that column.

{phang2}
{cmd:width(equal)} specifies that the item column widths all be equal to the
widest cell contents among the items and column headers in all columns.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b _r_se: regress bpsystol i.agegrp}{p_end}
{phang2}
{cmd:. collect _r_b _r_se: regress bpsystol i.agegrp i.sex}{p_end}
{phang2}
{cmd:. collect label values cmdset 1 "Model 1" 2 "Model 2"}{p_end}
{phang2}
{cmd:. collect layout (colname) (cmdset#result)}{p_end}

{pstd}
Specify that headers for cmdset be displayed once,
centered horizontally across the columns, and insert two
additional spaces between columns{p_end}
{phang2}
{cmd:. collect style column, dups(center) extraspace(2)}

{pstd}
Preview the table{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:column} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
