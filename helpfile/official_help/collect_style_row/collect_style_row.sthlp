{smcl}
{* *! version 1.0.1  14nov2021}{...}
{viewerdialog "collect style row" "dialog collect_style_row"}{...}
{vieweralsosee "[TABLES] collect style row" "mansection TABLES collectstylerow"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style header" "help collect style header"}{...}
{vieweralsosee "[TABLES] collect style column" "help collect style column"}{...}
{viewerjumpto "Syntax" "collect_style_row##syntax"}{...}
{viewerjumpto "Menu" "collect_style_row##menu"}{...}
{viewerjumpto "Description" "collect_style_row##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_row##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_row##options"}{...}
{viewerjumpto "Example" "collect_style_row##example"}{...}
{viewerjumpto "Stored results" "collect_style_row##results"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[TABLES] collect style row} {hline 2}}Collection styles for row headers{p_end}
{p2col:}({mansection TABLES collectstylerow:View complete PDF manual entry}){p_end}
{p2colreset}{...}

{marker syntax}{...}
{title:Syntax}

{pstd}
Split row header elements across columns

{p 8 16 2}
{cmd:collect style row split}
[{cmd:,} {help collect_style_row##optstable:{it:options}} 
{help collect_style_row##splitopts:{it:split_options}}]


{pstd}
Stack row header elements in a single column

{p 8 16 2}
{cmd:collect style row stack}
[{cmd:,} {help collect_style_row##optstable:{it:options}}
{help collect_style_row##stackopts:{it:stack_options}}]


{marker optstable}{...}
{synoptset 25}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}specify row header styles for collection {it:cname}{p_end}
{synopt :{opt nodelimiter}}place factor-variable and interaction elements in separate
cells without a delimiter{p_end}
{synopt :{opt delimiter(delim)}}use {it:delim} to delimit interaction terms composed
in a single cell{p_end}
{synopt :{opt atdelimiter(atdelim)}}use {it:atdelim} to delimit interaction terms containing
the {cmd:@} symbol{p_end}
{synopt :{opt bardelimiter(bardelim)}}use {it:bardelim} to delimit interaction terms containing
the {cmd:|} symbol{p_end}
{synopt :{opt binder(binder)}}use {it:binder} to separate factor variables from their levels{p_end}
{synopt :{opt nobinder}}do not bind factor variables and their levels{p_end}
{synopt :[{opt no}]{cmd:spacer}}add a blank line between stacked row dimensions{p_end}
{synoptline}
{pstd}
{cmd:nobinder} is only allowed with {cmd:collect style row stack}.


{marker splitopts}{...}
{synoptset 25}{...}
{synopthdr:split_options}
{synoptline}
{synopt :{opt dups(dups)}}specify how duplicate headers are displayed{p_end}
{synopt :{opt position(rowpos)}}specify the position of the row header to be filled first{p_end}
{synopt :[{opt no}]{cmd:span}}span row headers into empty row header columns{p_end}
{synoptline}


{marker stackopts}{...}
{synoptset 25}{...}
{synopthdr:stack_options}
{synoptline}
{synopt :[{opt no}]{cmd:indent}}indent stacked headers{p_end}
{synopt :{opt length(#)}}specify maximum length for stacked headers{p_end}
{synopt :{opt wrapon(wrapon)}}specify how to break long headers{p_end}
{synopt :{opt wrap(#)}}specify number of lines to allow for long headers{p_end}
{synopt :{opt truncate(truncate)}}specify how to truncate headers that do not fit{p_end}
{synopt :[{opt no}]{cmd:abbreviate}}abbreviate long words that do not fit within the
specified length{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:row} specifies row header style properties.
{cmd:collect} {cmd:style} {cmd:row} determines how row headers are
constructed, how factor variables are displayed, how duplicates are reported,
and how labels wrap or truncate.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstylerowQuickstart:Quick start}

        {mansection TABLES collectstylerowRemarksandexamples:Remarks and examples}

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
within a single cell.

{phang2}
The binder will be applied as long as the factor variable and its levels are
not hidden.  Note that the default style used by {cmd:collect}, which is
{cmd:style-default.stjson}, will hide the dimension title from the headers.
You can use {helpb collect style header} to specify whether to display the
label or name for a dimension and whether to display the label or value for
the level of a dimension.

{phang}
{cmd:nobinder} specifies that factor variables should not be bound to their
levels.  By default, when stacking row headers, factor variables are bound to
their levels by an equal sign.

{pmore}
This option is only allowed with {cmd:collect} {cmd:style} {cmd:row} {cmd:stack}.

{phang}
{cmd:nospacer} and {cmd:spacer} control whether a blank line is added between
stacked row dimensions.

{phang2}
{cmd:nospacer}, the default, prevents the line from being added.

{phang2}
{cmd:spacer} adds the line.

{dlgtab:Split options}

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
{opt position(rowpos)} specifies how split headers are filled in when one or
more levels of a dimension occupy more than one cell.  This option is used
when factor variables are displayed in the row headers.  {it:rowpos} may be
{cmd:left} or {cmd:right}.

{phang2}
{cmd:position(left)} is the default and specifies that {cmd:collect} fill in
row headers starting with the leftmost cell.  This will result in some empty
cells on the right for unbalanced row dimensions.

{phang2}
{cmd:position(right)} specifies that {cmd:collect} shift the row header cells
to the right so that the cells in the last column are all filled in.  This
will result in some empty cells on the left for unbalanced row dimensions.

{phang}
{cmd:nospan} and {cmd:span} control whether row headers span into empty 
row header columns.  This option is effective only when {cmd:position(left)} is
in effect.

{pmore}
{cmd:span}, the default, specifies that row headers should span into empty row
header columns.  This helps conserve horizontal space.  Otherwise, each column
of the row header will be forced to be wide enough to accommodate all the
cells.

{pmore}
{cmd:nospan} specifies that row headers should not span into empty row header
columns.

{dlgtab:Stack options}

{phang}
{cmd:noindent} and {cmd:indent} control indenting of stacked headers.

{phang2}
{cmd:indent}, the default, turns on indenting.

{phang2}
{cmd:noindent} turns off indenting.

{phang}
{opt length(#)} specifies the maximum display length for stacked headers.

{pmore}
Long headers, ones that contain more than {it:#} display characters, are
broken into multiple rows.  Values of {it:#} less than 5 are ignored.

{pmore}
If header elements are indented, each indent counts as 2 characters.  If
{it:#} is too small to fit the indented headers, {it:#} is increased to
accommodate the most indented header.  For example, if there is one level of
indented headers, and {cmd:length(5)} was specified, then {it:#} is increased
to 7.

{pmore}
By default, there is no limit to the header length.

{phang}
{opt wrapon(wrapon)} specifies how to break long headers.  {it:wrapon} may be
{cmd:word} or {cmd:length}.

{phang2}
{cmd:wrapon(word)}, the default, specifies that long headers break at word
boundaries.

{phang2}
{cmd:wrapon(length)} specifies that headers break based on available space.

{phang}
{opt wrap(#)} specifies how many lines to allow when long headers are broken
into multiple lines.  Headers requiring more than {it:#} lines are truncated
with ellipses.  Values of {it:#} less than 1 are ignored.

{pmore}
By default, there is no limit to the number of lines for wrapped headers.

{phang}
{opt truncate(truncate)} specifies how to truncate headers that do not fit
within the specified number of lines to wrap.  {it:truncate} may be
{cmd:tail}, {cmd:middle}, or {cmd:head}.

{phang2}
{cmd:truncate(tail)}, the default, specifies that long headers are truncated
at the end.

{phang2}
{cmd:truncate(middle)} specifies that long headers are truncated in the middle.

{phang2}
{cmd:truncate(head)} specifies that long headers are truncated at the beginning.

{phang}
{cmd:noabbreviate} and {cmd:abbreviate} control whether long words are
abbreviated when {cmd:wrapon(word)} is in effect.

{phang2}
{cmd:noabbreviate}, the default, specifies that words that do not fit in the
specified length should not be abbreviated.

{phang2}
{cmd:abbreviate} specifies that long words be abbreviated if they do not fit
in the specified length.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b: regress bpsystol i.agegrp i.sex}{p_end}
{phang2}
{cmd:. collect style header agegrp, title(label)}{p_end}
{phang2}
{cmd:. collect layout (colname) (result)}

{pstd}
Do not bind factor variables and their levels{p_end}
{phang2}
{cmd:. collect style row stack, nobinder}{p_end}
{phang2}
{cmd:. collect preview}

{pstd}
Display the labels for factor variables and their levels in separate cells.
Then, preview the table{p_end}
{phang2}
{cmd:. collect style row split}{p_end}
{phang2}
{cmd:. collect preview}

{pstd}
Hide all duplicate header elements, except the first.
Then, preview the table{p_end}
{phang2}
{cmd:. collect style row split, dups(first)}{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:row} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
