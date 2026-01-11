{smcl}
{* *! version 1.0.4  07nov2022}{...}
{viewerdialog "collect style putdocx" "dialog collect_style_putdocx"}{...}
{vieweralsosee "[TABLES] collect style putdocx" "mansection TABLES collectstyleputdocx"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect export" "help collect export"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[RPT] putdocx collect" "help putdocx collect"}{...}
{viewerjumpto "Syntax" "collect_style_putdocx##syntax"}{...}
{viewerjumpto "Menu" "collect_style_putdocx##menu"}{...}
{viewerjumpto "Description" "collect_style_putdocx##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_putdocx##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_putdocx##options"}{...}
{viewerjumpto "Example" "collect_style_putdocx##example"}{...}
{viewerjumpto "Stored results" "collect_style_putdocx##results"}{...}
{p2colset 1 35 37 2}{...}
{p2col:{bf:[TABLES] collect style putdocx} {hline 2}}Collection styles for putdocx{p_end}
{p2col:}({mansection TABLES collectstyleputdocx:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Specify styles to be used when exporting a collection with {cmd:putdocx} {cmd:collect}

{p 8 16 2}
{cmd:collect style putdocx}
[{cmd:,} {it:options}]


{pstd}
Clear the current styles for {cmd:putdocx} {cmd:collect}

{p 8 16 2}
{cmd:collect style putdocx}
[{cmd:,}
{opt name(cname)}]


{pstd}
{it:cname} is the name of an existing collection.

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt name(cname)}}apply styles to collection {it:cname}{p_end}
{synopt :{cmd:halign(}{help collect_style_putdocx##table_hvalue:{it:hvalue}}{cmd:)}}set table horizontal alignment{p_end}
{synopt :{cmd:width(}{it:#}[{help collect_style_putdocx##unit:{it:unit}} | {cmd:%}] | {help collect_style_putdocx##matname:{it:matname}}{cmd:)}}set table width; option may be repeated{p_end}
{synopt :{cmd:layout(}{help collect_style_putdocx##layouttype:{it:layouttype}}{cmd:)}}adjust column width{p_end}
{synopt :{cmd:indent(}{it:#}[{help collect_style_putdocx##unit:{it:unit}}]{cmd:)}}set table indentation{p_end}
{synopt :{cmdab:cellsp:acing(}{it:#}[{help collect_style_putdocx##unit:{it:unit}}]{cmd:)}}set spacing between adjacent cells and the edges of the table{p_end}
{synopt :{opt headerr:ow(#)}}set number of the top rows that constitute the table header{p_end}

{syntab:Cell margins}
{synopt :{cmdab:cellmar:gin(}{help collect_style_putdocx##cmarg:{it:cmarg}}{cmd:,} {it:#}[{help collect_style_putdocx##unit:{it:unit}}]{cmd:)}}set margins for each table cell; option may be repeated{p_end}
{synoptline}

{marker unit}{...}
{phang}
{it:unit} may be {cmd:in} (inch), {cmd:pt} (point), {cmd:cm} (centimeter), or
{cmd:twip} (20th of a point).  An inch is equivalent to 72 points, 2.54
centimeters, or 1440 twips.  The default is {cmd:in}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect styles > Styles for putdocx}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:putdocx} specifies styles to be used by
{cmd:putdocx} when exporting a table from a collection with {cmd:putdocx}
{cmd:collect}.

{pstd}
{cmd:collect} {cmd:style} {cmd:putdocx}, typed without any options, will clear
the current styles for the current collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleputdocxQuickstart:Quick start}

        {mansection TABLES collectstyleputdocxRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies that styles for {cmd:putdocx} {cmd:collect} be
applied to collection {it:cname}.

{pmore}
When {opt name(cname)} is specified without any other options, styles for
{cmd:putdocx} {cmd:collect} are cleared from collection {it:cname}.

{pmore}
The default in both cases is to apply the style changes to the current
collection.

{marker table_hvalue}{...}
{phang}
{opt halign(hvalue)} sets the horizontal alignment of the table within the
page.  {it:hvalue} may be {cmd:left}, {cmd:right}, or {cmd:center}.  The
default is {cmd:halign(left)}.

{phang}
{cmd:width(}{it:#}[{help collect_style_putdocx##unit:{it:unit}} |
{cmd:%}]{cmd:)} and {opt width(matname)} set the table width.  Any two of
the types of width specifications can be combined.

{phang2}
{cmd:width(}{it:#}[{it:unit} | {cmd:%}]{cmd:)} sets the width based on a
specified value.  {it:#} may be an absolute width or a percentage of the
default table width, which is determined by the page width of the document.
When specifying the table width as a percentage, it cannot be greater than
100%.  For example, {cmd:width(50%)} sets the table width to 50% of the default
table width.  The default is {cmd:width(100%)}.

{marker matname}{...}
{phang2}
{opt width(matname)} sets the table width based on the dimensions specified in
the Stata matrix {it:matname}, which has contents in the form of ({it:#}_1,
{it:#}_2, ..., {it:#}_n) to denote the percent of the default table width for
each column.  n is the number of columns of the table, and the sum of {it:#}_1
to {it:#}_n must be equal to 100.

{pmore}
{cmd:width()} may be specified multiple times in a single command to control
the table width and individual column widths simultaneously.

{marker layouttype}{...}
{phang}
{opt layout(layouttype)} adjusts the column width of the table.
{it:layouttype} may be {cmd:fixed}, {cmdab:autofitw:indow}, or
{cmdab:autofitc:ontents}.  {cmd:fixed} means the width is the same for all
columns in the table.  When {cmd:autofitwindow} is specified, the column width
automatically resizes to fit the window.  When {cmd:autofitcontents} is
specified, the table width is determined by the overall table layout
algorithm, which automatically resizes the column width to fit the contents.
The default is {cmd:layout(autofitwindow)}.

{phang}
{cmd:indent(}{it:#}[{help collect_style_putdocx##unit:{it:unit}}]{cmd:)}
specifies the table indentation from the left margin of the current document.

{phang}
{cmd:cellspacing(}{it:#}[{help collect_style_putdocx##unit:{it:unit}}]{cmd:)}
sets the spacing between adjacent cells and the edges of the table.

{phang}
{opt headerrow(#)} sets the top {it:#} rows to be repeated as header rows at
the top of each page on which the table is displayed.  This setting has a
visible effect only when the table crosses multiple pages.

{dlgtab:Cell margins}

{marker cmarg}{...}
{phang}
{cmd:cellmargin(}{it:cmarg}{cmd:,}
{it:#}[{help collect_style_putdocx##unit:{it:unit}}]{cmd:)} sets the cell margins
for table cells.  {it:cmarg} may be {cmd:top}, {cmd:bottom},
{cmd:left}, or {cmd:right}.  This option may be specified multiple times in a
single command to accommodate different margin settings.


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
{cmd:. collect: regress bpsystol age c.weight##c.weight}{p_end}
{phang2}
{cmd:. collect style autolevels result _r_b _r_se}{p_end}
{phang2}
{cmd:. collect layout (colname) (cmdset#result)}

{pstd}
Specify that tables exported from the current collection to
a Word document have column widths resized to fit the contents{p_end}
{phang2}
{cmd:. collect style putdocx, layout(autofitcontents)}

{pstd}
Export a table from the current collection to a Microsoft Word file{p_end}
{phang2}
{cmd:. collect export myfile.docx}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:putdocx} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
