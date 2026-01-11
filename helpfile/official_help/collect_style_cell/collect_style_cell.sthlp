{smcl}
{* *! version 1.1.0  14jan2023}{...}
{viewerdialog "collect style cell" "dialog collect_style_cell"}{...}
{vieweralsosee "[TABLES] collect style cell" "mansection TABLES collectstylecell"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style column" "help collect style column"}{...}
{vieweralsosee "[TABLES] collect style row" "help collect style row"}{...}
{viewerjumpto "Syntax" "collect_style_cell##syntax"}{...}
{viewerjumpto "Menu" "collect_style_cell##menu"}{...}
{viewerjumpto "Description" "collect_style_cell##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_cell##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_cell##options"}{...}
{viewerjumpto "Example" "collect_style_cell##example"}{...}
{viewerjumpto "Stored results" "collect_style_cell##results"}{...}
{p2colset 1 32 34 2}{...}
{p2col:{bf:[TABLES] collect style cell} {hline 2}}Collection styles for cells{p_end}
{p2col:}({mansection TABLES collectstylecell:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style cell}
[{it:taglist}]
[{cmd:,} {it:{help collect_style_cell##cell_options:options}}]

{phang}
{it:taglist} is a list of tags that identify table cells to which styles are
to be applied.  Within the {it:taglist}, if tags are joined by {cmd:#}, cells
identified by all of these specified tags are selected; if tags are separated
by a space, cells identified by any of these tags are selected.  If no
{it:taglist} is specified, styles are applied to all cells.

{phang2}
{it:taglist} contains

{phang3}
{it:tagspec}

{phang3}
{it:tagspec} {it:taglist}

{phang2}
{it:tagspec} contains

{phang3}
{it:tag}

{phang3}
{it:tag}{cmd:#}{it:tag}[{cmd:#}{it:tag}[...]]

{phang2}
{it:tag} contains

{phang3}
{it:dimension}

{phang3}
{it:dimension}{cmd:[}{it:levels}{cmd:]}

{phang2}
{it:dimension} is a dimension in the collection.

{phang2}
{it:levels} are levels of the corresponding dimension.

{phang2}
Distinguish between {cmd:[]}, which are to be typed, and
[], which indicate optional arguments.

{marker cell_options}{...}
{synoptset 35 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt name(cname)}}apply cell appearance styles to collection {it:cname}{p_end}
{synopt :{cmd:basestyle}}update base style{p_end}
{synopt :[{cmd:no}]{cmd:warn}}display or suppress notes about tags that are not recognized;
default is to display{p_end}

{syntab:Borders}
{synopt :{cmd:border(}{it:{help collect_style_cell##bspec:bspec}}{cmd:)}}set
pattern, color, and width for cell border; option may be repeated{p_end}

{syntab:Diagonals}
{synopt :{cmd:dborder(}{help collect_style_cell##dbspec:{it:dbspec}}{cmd:)}}set direction, pattern, and color for cell diagonal border{p_end}

{syntab:Fonts}
{synopt :{cmd:font(}[{help collect_style_cell##fontfamily:{it:fontfamily}}][{cmd:,} {help collect_style_cell##fontopts:{it:font_opts}}]{cmd:)}}set font style for cell text{p_end}
{synopt :{cmd:smcl(}{help collect_style_cell##smcl:{it:smcl}}{cmd:)}}specify formatting for SMCL files{p_end}
{synopt :{cmd:latex(}{help collect_style_cell##latex:{it:latex}}{cmd:)}}specify LaTeX macro{p_end}

{syntab:Shading}
{synopt :{cmd:shading(}{help collect_style_cell##sspec:{it:sspec}}{cmd:)}}set
background color, foreground color, and fill pattern for cells{p_end}

{syntab:Margins}
{synopt :{cmd:margin(}{help collect_style_cell##mspec:{it:mspec}}{cmd:)}}set margins for cells; option may be repeated{p_end}

{syntab:Alignments}
{synopt :{cmd:halign(}{help collect_style_cell##hvalue:{it:hvalue}}{cmd:)}}set horizontal alignment for cells{p_end}
{synopt :{cmd:valign(}{help collect_style_cell##vvalue:{it:vvalue}}{cmd:)}}set vertical alignment for cells{p_end}

{syntab:Formats}
{synopt :{opth nformat(%fmt)}}specify numeric format for cell text{p_end}
{synopt :{opt sformat(sfmt)}}specify string format for cell text{p_end}
{synopt :{cmdab:min:imum}{cmd:(}[{it:#}][{cmd:,} {opth label:(strings:string)}]{cmd:)}}specify minimum value to report{p_end}
{synopt :{cmdab:max:imum}{cmd:(}[{it:#}][{cmd:,} {opth label:(strings:string)}]{cmd:)}}specify maximum value to report{p_end}
{synopt :{opth empty:(strings:string)}}specify text to place in empty cells{p_end}
{synopt :{opt cidelimiter(char)}}use character as delimiter for confidence interval limits{p_end}
{synopt :{opt cridelimiter(char)}}use character as delimiter for credible interval limits{p_end}
{synoptline}

{marker fontopts}{...}
{synoptset 20}{...}
{synopthdr:font_opts}
{synoptline}
{synopt :{cmd:size(}{it:#} [{it:unit}]{cmd:)}}specify font size{p_end}
{synopt :{cmd:color(}{help collect_style_cell##color:{it:color}}{cmd:)}}specify font color{p_end}
{synopt :{opth variant:(collect style cell##variant:variant)}}specify font variant and capitalization{p_end}
{synopt :[{cmd:no}]{cmd:bold}}specify whether to format text as bold{p_end}
{synopt :[{cmd:no}]{cmd:italic}}specify whether to format text as italic{p_end}
{synopt :[{cmd:no}]{cmd:strikeout}}specify whether to strike out text{p_end}
{synopt :{cmd:underline(}{help collect_style_cell##upattern:{it:upattern}}{cmd:)}}specify whether to underline text{p_end}
{synoptline}

{marker bspec}{...}
{phang}
{it:bspec} is

{pmore}
[{it:borders}] [{cmd:,} {opt width(bwidth)} {opt pattern(bpattern)}
{cmd:color(}{help collect_style_cell##color:{it:bcolor}}{cmd:)}]

{phang3}
{it:borders} specifies one or more border locations and identifies where to
apply the border style edits.

{phang3}
{it:bwidth} is defined as {it:#}[{help collect_style_cell##unit:{it:unit}}]
and specifies the border line width.  If {it:#} is specified without the
optional {it:unit}, points is assumed.

{phang3}
{it:bpattern} is a keyword specifying the look of the border.  The default is
{cmd:single}.  For a complete list of border patterns, see
{help appendix_for_collect_style_cell##Border_patterns:Border patterns} of
{helpb appendix for collect style cell:[TABLES] Appendix}.  To remove an existing border,
specify {cmd:nil} as the {it:bpattern}.

{phang3}
{it:bcolor} specifies the border color.

{marker dbspec}{...}
{phang}
{it:dbspec} is

{pmore}
{it:direction} [{cmd:,} {opt pattern(dbpattern)}  {opt color(dbcolor)}]

{phang3}
{it:direction} specifies the diagonal border direction and may be one of
{cmd:down}, {cmd:up}, or {cmd:both}.

{phang3}
{it:dbpattern} is a keyword specifying the look of the diagonal border.  The
default is {cmd:thin}.  For a complete list of diagonal border patterns, see
{help appendix_for_collect_style_cell##Diagonal_border_patterns:Diagonal border patterns}
of {helpb appendix for collect style cell:[TABLES] Appendix}.

{marker dbcolor}{...}
{phang3}
{it:dbcolor} specifies the diagonal border line color.

{marker sspec}{...}
{phang}
{it:sspec} is

{pmore}
[{opt background(bgcolor)} {opt foreground(fgcolor)} {opt pattern(fpattern)}]

{pmore2}
{it:bgcolor} specifies the background color.

{pmore2}
{it:fgcolor} specifies the foreground color.

{marker fpattern}{...}
{pmore2}
{it:fpattern} specifies the fill pattern.  A complete list of fill patterns is
shown in
{help appendix_for_collect_style_cell##Shading_patterns:{it:Shading patterns}} of
{helpb appendix for collect style cell:[TABLES] Appendix}.

{marker fontfamily}{...}
{phang}
{it:fontfamily} specifies a valid font family.

{marker unit}{...}
{phang}
{it:unit} may be {cmd:in} (inch), {cmd:pt} (point), or {cmd:cm} (centimeter).
An inch is equivalent to 72 points and 2.54 centimeters.  The default is
{cmd:pt}.

INCLUDE help variant

{marker color}{...}
{phang}
{it:bcolor}, {it:dbcolor}, {it:bgcolor}, {it:fgcolor}, and {it:color}  may be
one of the colors listed in
{help appendix_for_collect_style_cell##Colors:{it:Colors}} of
{helpb appendix for collect style cell:[TABLES] Appendix}; a valid RGB value
in the form {it:### ### ###}, for example, {cmd:171 248 103}; or a valid
RRGGBB hex value in the form {it:######}, for example, {cmd:ABF867}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:cell} specifies the cell appearance styles in
the collection.  This includes numeric formats, borders, bolding, italics,
font, text color, cell color, margins, justification, and more.  These styles
can be applied to all cells in the collection, to cells of a particular
dimension, or to specific cells of a particular dimension.  Certain appearance
edits can be rendered only on certain export formats.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstylecellQuickstart:Quick start}

        {mansection TABLES collectstylecellRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies a collection {it:cname} to which appearance styles
are applied.

{phang}
{cmd:basestyle} indicates that the appearance styles be applied to the base
style, instead of overriding the current style for the specified cells.

{pmore}
Each cell begins with baseline style properties.  (You can view your table
with these baseline style properties by first clearing out the collection
styles with {cmd:collect style clear}.) The appearance of the cells is then
updated with any changes specified in the default style used by {cmd:collect}
and {cmd:table}.  Any {cmd:collect style cell} command you issue will override
the current style for the specified cells.  If you specify the {cmd:basestyle}
option, the style changes will instead apply to the baseline style and they
will not override any current style edits targeted to specific tags.

{pmore}
For example, suppose you have created a table with coefficients, standard
errors, {it:p}-values, confidence intervals, and R-squared values.  You then
format your coefficients to display only two digits after the decimal.  If you
then decide to format all other statistics to display only three digits, you
can type {cmd:collect style cell result, basestyle nformat(%9.3f)} to apply
this change while retaining the formatting you applied to the coefficients.

{phang}
{cmd:warn} and {cmd:nowarn} control the display of notes when {cmd:collect}
encounters a tag it does not recognize.  The notes are displayed by default
unless you used {cmd:set collect_warn off} to suppress them.  {cmd:warn}
specifies that {cmd:collect} show the notes.  {cmd:nowarn} specifies that
{cmd:collect} not show the notes.  These options override the
{cmd:collect_warn} setting; see {helpb set collect_warn}.

{dlgtab:Borders}

{phang}
{cmd:border(}[{it:borders}] [{cmd:,}
{cmd:width(}{help collect_style_cell##bspec:{it:bwidth}}{cmd:)}
{cmd:pattern(}{help collect_style_cell##bspec:{it:bpattern}}{cmd:)}
{cmd:color(}{help collect_style_cell##color:{it:bcolor}}{cmd:)}]{cmd:)}
specifies line styles for cell borders.  {it:borders} specifies one or more
border locations and identifies where to apply the border style edits.  The
border locations are {cmd:left}, {cmd:right}, {cmd:top}, {cmd:bottom}, or
{cmd:all}.  If {it:borders} is not specified, {cmd:all} is assumed.  You may
change the width, pattern, and color for the border by specifying {it:bwidth},
{it:bpattern}, and {it:bcolor}.

{pmore}
This option may be specified multiple times in a single command to accommodate
different border settings.  If multiple {cmd:border()} options are specified,
they are applied in the order specified from left to right.  Additionally,
these border style properties are applicable when publishing items from a
collection to all file types, except Markdown.

{dlgtab:Diagonals}

{phang}
{cmd:dborder(}{it:direction} [{cmd:,}
{cmd:pattern(}{help collect_style_cell##dbspec:{it:dbpattern}}{cmd:)}
{cmd:color(}{help collect_style_cell##dbcolor:{it:dbcolor}}{cmd:)}]{cmd:)}
specifies line styles for diagonal cell borders.  The direction of the
diagonal border is specified by {it:direction}, which may be {cmd:down},
{cmd:up}, or {cmd:both}.  Optionally, you may change the pattern and color for
the border by specifying {it:dbpattern} and {it:dbcolor}.

{pmore}
These diagonal border style properties are applicable when publishing items
from a collection to a Microsoft Excel file.

{dlgtab:Fonts}

{marker fontopts}{...}
{phang}
{cmd:font(}[{it:fontfamily}]
[{cmd:,}  
{cmd:size(}{it:#} [{it:unit}]{cmd:)}
{cmd:color(}{help collect_style_cell##color:{it:color}}{cmd:)}
{opth variant:(collect_style_cell##variant:variant)}
[{cmd:no}]{cmd:bold}
[{cmd:no}]{cmd:italic}
[{cmd:no}]{cmd:strikeout}
[{cmd:no}]{cmd:underline}
{opt underline(upattern)}]{cmd:)} specifies the font style for the cell text.

{pmore}
These font style properties are applicable when publishing items from a
collection to Microsoft Word, Microsoft Excel, PDF, and HTML files, unless
otherwise specified.

{phang2}
{it:fontfamily} specifies a valid font family.  This font style property is
applicable when publishing items from a collection to Microsoft Word,
Microsoft Excel, PDF, and HTML files.

{phang2}
{cmd:size(}{it:#}[{help collect_style_cell##unit:{it:unit}}]{cmd:)} specifies
the font size as a number optionally followed by units.  If {it:#} is
specified without the optional {it:unit}, points is assumed.  This font style
property is applicable when publishing items from a collection to Microsoft
Word, Microsoft Excel, PDF, and HTML files.

{phang2}
{opth variant:(dtable##variant:variant)} specifies the font variant and
capitalization.

{phang2}
{cmd:bold} and {cmd:nobold} specify the font weight.  {cmd:bold} changes the
font weight to bold; {cmd:nobold} changes the font weight back to normal.

{phang2}
{cmd:italic} and {cmd:noitalic} specify the font style.  {cmd:italic} changes
the font style to italic; {cmd:noitalic} changes the font style back to
normal.

{phang2}
{cmd:strikeout} and {cmd:nostrikeout} specify whether to add a strikeout mark
to the text.  {cmd:strikeout} adds a strikeout mark to the text;
{cmd:nostrikeout} changes the text back to normal.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing
to HTML files.

{phang2}
{opt underline(upattern)}, {cmd:underline}, and {cmd:nounderline} specify how
to underline the text.

{marker upattern}{...}
{phang3}
{opt underline(upattern)} adds an underline to the text using a specified
pattern.  {it:upattern} may be any of the patterns listed in
{help appendix_for_collect_style_cell##Underline_patterns:Underline patterns}
of {helpb appendix for collect style cell:[TABLES] Appendix}.
For example, {cmd:underline(none)} removes the underline from the statistic,
and {cmd:underline(single)} underlines the statistic.
All other {it:upattern}s are available only when publishing items from a
collection to Microsoft Word.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing to
HTML files.

{marker smcl}{...}
{phang}
{opt smcl(smcl)} specifies how to render cell text for SMCL output.  The
supported SMCL directives are {cmd:input}, {cmd:error}, {cmd:result}, and
{cmd:text}.  This style property is applicable only when publishing items from
a collection to a SMCL file.

{marker latex}{...}
{phang}
{opt latex(latex)} specifies the name of a LaTeX macro to render cell text for
LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{pmore}
Example LaTeX macro names are {cmd:textbf}, {cmd:textsf}, {cmd:textrm}, and
{cmd:texttt}.  Custom LaTeX macros are also allowed.  If {it:value} is the
value for a given cell, then {it:latex} is translated to the following when
exporting to LaTeX:

{phang3}
{cmd:\}{it:latex}{cmd:{c -(}}{it:value}{cmd:{c )-}}

{dlgtab:Shading}

{phang}
{cmd:shading(}[{cmd:background(}{help collect_style_cell##color:{it:bgcolor}}{cmd:)}
{cmd:foreground(}{help collect_style_cell##color:{it:fgcolor}}{cmd:)}
{cmd:pattern(}{help collect_style_cell##fpattern:{it:fpattern}}{cmd:)}]{cmd:)}
sets the background color, foreground color, and fill pattern for cells.
The background color is applicable when exporting the table to Microsoft Word,
Microsoft Excel, PDF, HTML, and LaTeX files.  The foreground color and fill
pattern are applicable when exporting the table to Microsoft Word and
Microsoft Excel.

{dlgtab:Margins}

{marker mspec}{...}
{phang}
{cmd:margin(}[{it:margins}] 
[{cmd:,} {cmd:width(}{it:#}[{help collect_style_cell##unit:{it:unit}}]{cmd:)}]{cmd:)}
specifies margins inside the cell.

{pmore}
These margin style properties are applicable when publishing items from a
collection to PDF and HTML files.

{phang2}
{it:margins} specifies one or more margin locations and identifies where to
apply the margin style edits.  The margin locations are {cmd:left},
{cmd:right}, {cmd:top}, {cmd:bottom}, and {cmd:all}.  If {it:margins} is not
specified, {cmd:all} is assumed.

{phang2}
{cmd:width(}{it:#}[{help collect_style_cell##unit:{it:unit}}]{cmd:)} specifies
the margin width as a number optionally followed by units.

{dlgtab:Alignments}

{marker hvalue}{...}
{phang}
{opt halign(hvalue)} specifies the horizontal alignment for the cell text.
{it:hvalue} may be {cmd:left}, {cmd:center}, and {cmd:right}.

{pmore}
These alignment style properties are applicable when publishing items from a
collection to all file types, except Markdown.

{marker vvalue}{...}
{phang}
{opt valign(vvalue)} specifies the vertical alignment for the cell text.
{it:vvalue} may be {cmd:top}, {cmd:bottom}, or {cmd:center}.

{pmore}
These alignment style properties are applicable when publishing items from a
collection to all file types, except Markdown.

{dlgtab:Formats}

{phang}
{opth nformat(%fmt)} applies the Stata numeric format {cmd:%}{it:fmt} to cell
text constructed from numeric items.

{phang}
{opt sformat(sfmt)} applies a string format to cell text.  You can, for
instance, add symbols or text to the values reported in the collection by
modifying the string format.

{pmore}
{it:sfmt} may contain a mix of text and {cmd:%s}.  Here {cmd:%s} refers to the
numeric value that is formatted as specified using {cmd:nformat()}.  The text
will be placed around the numeric values in the collection as it is placed
around {cmd:%s} in this option.  For instance, to place parentheses around
results, you can specify {cmd:sformat("(%s)")}.

{pmore}
Two text characters must be specified using a special character sequence if
you want them to be displayed in your collection.  To include {cmd:%}, type
{cmd:%%}.  To include {cmd:\}, type {cmd:\\}.  For instance, to place a
percent sign after results, you can specify {cmd:sformat("%s%%")}.

{phang}
{cmd:minimum(}[{it:#}][{cmd:,} {opth label:(strings:string)}]{cmd:)}
specifies that numeric items less than {it:#} be displayed as
"{cmd:<}{it:#}", where {it:#} is formatted according to {cmd:nformat()}.

{pmore}
If suboption {opt label(string)} is specified, then "{it:string}"
is used instead of "{cmd:<}{it:#}".
If {it:string} contains {cmd:%s}, then {cmd:%s}
is replaced by {it:#} formatted according to {cmd:nformat()}.

{pmore}
If suboption {cmd:label()} is not specified, it effectively defaults to
{cmd:label("<%s")}.

{phang}
{cmd:maximum(}[{it:#}][{cmd:,} {opth label:(strings:string)}]{cmd:)}
specifies that numeric items greater than {it:#} be displayed as
"{cmd:>}{it:#}", where {it:#} is formatted according to {cmd:nformat()}.

{pmore}
If suboption {opt label(string)} is specified, then "{it:string}"
is used instead of "{cmd:>}{it:#}".
If {it:string} contains {cmd:%s}, then {cmd:%s}
is replaced by {it:#} formatted according to {cmd:nformat()}.

{pmore}
If suboption {cmd:label()} is not specified, it effectively defaults to
{cmd:label(">%s")}.

{phang}
{opt empty(string)} specifies text to place in empty cells.

{phang}
{opt cidelimiter(char)} changes the delimiter between confidence interval
limits.  The default is {cmd:cidelimiter(" ")}.

{phang}
{opt cridelimiter(char)} changes the delimiter between credible interval
limits.  The default is {cmd:cridelimiter(" ")}.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect: regress bpsystol age weight}{p_end}
{phang2}{cmd:. collect: regress bpsystol age weight c.age#c.weight}{p_end}
{phang2}{cmd:. collect: logit diabetes age weight c.age#c.weight i.region}{p_end}
{phang2}{cmd:. collect style autolevels result _r_b _r_se _r_ci}

{pstd}
Format all cells with numeric content to display only two
digits after the decimal{p_end}
{phang2}{cmd:. collect style cell, nformat(%7.2f)}

{pstd}
Use a comma as the delimiter for the upper and lower bounds of
confidence intervals, and enclose intervals in brackets{p_end}
{phang2}{cmd:. collect style cell result[_r_ci], cidelimiter(,) sformat("[%s]")}

{pstd}
Enclose standard errors in parentheses{p_end}
{phang2}{cmd:. collect style cell result[_r_se], sformat("(%s)")}

{pstd}
Lay out separate tables for each regression model{p_end}
{phang2}{cmd:. collect layout (colname) (result) (cmdset)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:cell} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
