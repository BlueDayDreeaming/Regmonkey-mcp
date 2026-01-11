{smcl}
{* *! version 1.0.4  07nov2022}{...}
{viewerdialog "collect style putpdf" "dialog collect_style_putpdf"}{...}
{vieweralsosee "[TABLES] collect style putpdf" "mansection TABLES collectstyleputpdf"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect export" "help collect export"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[RPT] putpdf collect" "help putpdf collect"}{...}
{viewerjumpto "Syntax" "collect_style_putpdf##syntax"}{...}
{viewerjumpto "Menu" "collect_style_putpdf##menu"}{...}
{viewerjumpto "Description" "collect_style_putpdf##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_putpdf##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_putpdf##options"}{...}
{viewerjumpto "Example" "collect_style_putpdf##example"}{...}
{viewerjumpto "Stored results" "collect_style_putpdf##results"}{...}
{p2colset 1 34 36 2}{...}
{p2col:{bf:[TABLES] collect style putpdf} {hline 2}}Collection styles for putpdf{p_end}
{p2col:}({mansection TABLES collectstyleputpdf:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Specify styles to be used when exporting a collection with {cmd:putpdf} {cmd:collect}

{p 8 16 2}
{cmd:collect style putpdf}
[{cmd:,}
{opt name(cname)} {it:options}]


{pstd}
Clear the current styles for {cmd:putpdf} {cmd:collect}

{p 8 16 2}
{cmd:collect style putpdf}
[{cmd:,}
{opt name(cname)}]


{pstd}
{it:cname} is the name of an existing collection.

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt name(cname)}}apply styles to collection {it:cname}{p_end}
{synopt :{cmd:width(}{it:#}[{help collect_style_putpdf##unit:{it:unit}} | {cmd:%}] | {help collect_style_putpdf##matname:{it:matname}}{cmd:)}}set table width; option may be repeated{p_end}
{synopt :{cmd:indent(}{it:#}[{help collect_style_putpdf##unit:{it:unit}}]{cmd:)}}set table indentation{p_end}
{synopt :{cmd:halign(}{help collect_style_putpdf##table_hvalue:{it:hvalue}}{cmd:)}}set table
horizontal alignment{p_end}

{syntab:Spacing}
{synopt :{cmd:spacing(}{help collect_style_putpdf##table_position:{it:position}}{cmd:,} {it:#}[{help collect_style_putpdf##unit:{it:unit}}]{cmd:)}}set spacing before or after table; option may be repeated{p_end}
{synoptline}

{marker unit}{...}
{phang}
{it:unit} may be {cmd:in} (inch), {cmd:pt} (point), {cmd:cm} (centimeter), or
{cmd:twip} (20th of a point).  An inch is equivalent to 72 points, 2.54
centimeters, or 1440 twips.  The default is {cmd:in}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect styles > Styles for putpdf}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:putpdf} specifies the styles to be used by
{cmd:putpdf} when exporting a table from a collection with {cmd:putpdf}
{cmd:collect}.

{pstd}
{cmd:collect} {cmd:style} {cmd:putpdf}, typed without any options, will clear
the current styles for the current collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleputpdfQuickstart:Quick start}

        {mansection TABLES collectstyleputpdfRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies that styles for {cmd:putpdf} {cmd:collect} be
applied to collection {it:cname}.

{pmore}
When {opt name(cname)} is specified without any other options, styles for
{cmd:putpdf} {cmd:collect} are cleared from collection {it:cname}.

{pmore}
The default in both cases is to apply the style changes to the current
collection.

{phang}
{cmd:width(}{it:#}[{help collect_style_putpdf##unit:{it:unit}} |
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

{phang}
{cmd:indent(}{it:#}[{help collect_style_putpdf##unit:{it:unit}}]{cmd:)}
specifies the table indentation from the left margin of the current document.

{marker table_hvalue}{...}
{phang}
{opt halign(hvalue)} sets the horizontal alignment of the table within
the page.  {it:hvalue} may be {cmd:left}, {cmd:right}, or {cmd:center}.  The
default is {cmd:halign(left)}.

{dlgtab:Spacing}

{marker table_position}{...}
{phang}
{cmd:spacing(}{it:position}{cmd:,}
{it:#}[{help collect_style_putpdf##unit:{it:unit}}]{cmd:)} sets the spacing
before or after the table.  {it:position} may be {cmd:before} or {cmd:after}.
{cmd:before} specifies the space before the top of the current table, and
{cmd:after} specifies the space after the bottom of the current table.  This
option may be specified multiple times in a single command to account for
different space settings.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b _r_ci: regress bpsystol age weight}{p_end}
{phang2}
{cmd:. collect layout (colname) (result)}

{pstd}
Specify that tables exported from the current collection to
a PDF file have a width 75% of the default{p_end}
{phang2}{cmd:. collect style putpdf, width(75%)}

{pstd}
Export a table from the current collection to a PDF file{p_end}
{phang2}{cmd:. collect export myfile.pdf, replace}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:putpdf} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
