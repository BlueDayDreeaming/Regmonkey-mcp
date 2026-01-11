{smcl}
{* *! version 1.1.0  14jan2023}{...}
{viewerdialog "collect style notes" "dialog collect_style_notes"}{...}
{vieweralsosee "[TABLES] collect style notes" "mansection TABLES collectstylenotes"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect notes" "help collect notes"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect stars" "help collect stars"}{...}
{vieweralsosee "[TABLES] collect title" "help collect title"}{...}
{viewerjumpto "Syntax" "collect_style_notes##syntax"}{...}
{viewerjumpto "Menu" "collect_style_notes##menu"}{...}
{viewerjumpto "Description" "collect_style_notes##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_notes##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_notes##options"}{...}
{viewerjumpto "Examples" "collect_style_notes##examples"}{...}
{viewerjumpto "Stored results" "collect_style_notes##results"}{...}
{p2colset 1 33 35 2}{...}
{p2col:{bf:[TABLES] collect style notes} {hline 2}}Collection styles for table notes{p_end}
{p2col:}({mansection TABLES collectstylenotes:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style notes}
[{cmd:,} {it:options}]

{synoptset 32 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt name(cname)}}apply appearance styles to collection {it:cname}{p_end}
{synopt :{opt clear}}remove table note styles{p_end}

{syntab:Fonts}
{synopt :{cmd:font(}[{help collect style notes##fontfamily:{it:fontfamily}}][{cmd:,} {help collect style notes##fontopts:{it:font_opts}}]{cmd:)}}set font style for table notes{p_end}
{synopt :{opth smcl:(collect style notes##smcl:smcl)}}specify formatting for SMCL files{p_end}
{synopt :{opth latex:(collect style notes##latex:latex)}}specify LaTeX macro{p_end}

{syntab:Shading}
{synopt :{opth shading:(collect style notes##sspec:sspec)}}set background color, foreground color, and fill pattern for notes{p_end}
{synoptline}

{marker fontopts}{...}
{synoptset 25}{...}
{synopthdr:font_opts}
{synoptline}
{synopt :{cmd:size(}{it:#} [{it:unit}]{cmd:)}}specify font size{p_end}
{synopt :{opth color:(collect style notes##color:color)}}specify font color{p_end}
{synopt :{opth variant:(collect style notes##variant:variant)}}specify font variant and capitalization{p_end}
{synopt :[{cmd:no}]{cmd:bold}}specify whether to format notes as bold{p_end}
{synopt :[{cmd:no}]{cmd:italic}}specify whether to format notes as italic{p_end}
{synopt :[{cmd:no}]{cmd:strikeout}}specify whether to strike out notes{p_end}
{synopt :[{cmd:no}]{cmd:underline}}specify whether to underline notes{p_end}
{synoptline}

{marker fontfamily}{...}
{phang}
{it:fontfamily} specifies a font family.

{marker sspec}{...}
{phang}
{it:sspec} is

{pmore}
[{opt background(bgcolor)} {opt foreground(fgcolor)} {opt pattern(fpattern)}]

{phang3}
{it:bgcolor} specifies the background color.

{phang3}
{it:fgcolor} specifies the foreground color.

{marker fpattern}{...}
{phang3}
{it:fpattern} specifies the fill pattern.
A complete list of fill patterns is shown in
{help appendix_for_collect_style_cell##Shading_patterns:{it:Shading patterns}}
of {helpb appendix for collect style cell:[TABLES] Appendix}.

{marker color}{...}
{phang}
{it:bgcolor}, {it:fgcolor}, and {it:color}  may be one of the
colors listed in
{help appendix_for_collect_style_cell##Colors:{it:Colors}} of
{helpb appendix for collect style cell:[TABLES] Appendix}; a valid RGB
value in the form {it:### ### ###}, for example, {cmd:171 248 103}; or a
valid RRGGBB hex value in the form {it:######}, for
example, {cmd:ABF867}.

{marker unit}{...}
{phang}
{it:unit} may be {cmd:in} (inch), {cmd:pt} (point), or {cmd:cm} (centimeter).
An inch is equivalent to 72 points and 2.54 centimeters.  The default is
{cmd:pt}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:notes} specifies appearance styles for table
notes in the collection.  This includes bolding, italics, font, text color, and
shading.  Certain appearance edits can be rendered only on certain export
formats.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstylenotesQuickstart:Quick start}

        {mansection TABLES collectstylenotesRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection to which note appearance styles are
to be applied.  By default, the table note styles are applied to the current
collection.

{phang}
{opt clear} removes existing table note style properties.

{dlgtab:Fonts}

{marker fontopts}{...}
{phang}
{cmd:font(}[{it:fontfamily}][{cmd:, size(}{it:#} [{it:unit}]{cmd:)}
{opth color:(collect style notes##color:color)}
{opt variant(variant)}
[{cmd:no}]{cmd:bold}
[{cmd:no}]{cmd:italic}
[{cmd:no}]{cmd:strikeout}
[{cmd:no}]{cmd:underline}]{cmd:)}
specifies the font style for the table notes.

{pmore}
These font style properties are applicable when publishing items from a
collection to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files.

{phang2}
{it:fontfamily} specifies a font family.

{phang2}
{cmd:size(}{it:#} [{help collect style notes##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.  If {it:#}
is specified without the optional {it:unit}, points is assumed.

{phang2}
{opth color:(collect style title##color:color)} specifies the font color.

{marker variant}{...}
{phang2}
{opt variant(variant)} specifies the font variant and capitalization.
{it:variant} may be {cmd:allcaps}, {cmd:smallcaps}, or {cmd:normal}.
{cmd:variant(allcaps)} changes the text to all uppercase letters.
{cmd:variant(smallcaps)} changes the text to use large capitals for uppercase
letters and smaller capitals for lowercase letters.  {cmd:variant(normal)}
changes the font variant back to normal; capitalization is unchanged from the
original text.

{pmore2}
This style property is applicable only when publishing
to HTML and LaTeX files.

{phang2}
{cmd:bold} and {cmd:nobold} specify the font weight.  {cmd:bold} changes the
font weight to bold; {cmd:nobold} changes the font weight back to normal.

{phang2}
{cmd:italic} and {cmd:noitalic} specify the font style.  {cmd:italic} changes
the font style to italic; {cmd:noitalic} changes the font style back to normal.

{phang2}
{cmd:strikeout} and {cmd:nostrikeout} specify whether to add a strikeout mark
to the notes.  {cmd:strikeout} adds a strikeout mark to the notes;
{cmd:nostrikeout} changes the notes back to normal.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing
to HTML files.

{phang2}
{cmd:underline} and {cmd:nounderline} specify whether to underline the notes.
{cmd:underline} adds a single line under each note; {cmd:nounderline} removes
the underline.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing
to HTML files.

{marker smcl}{...}
{phang}
{opt smcl(smcl)} specifies how to render notes for SMCL output.
The supported SMCL directives are {cmd:input}, {cmd:error}, {cmd:result},
and {cmd:text}.

{pmore}
This style property is applicable only when publishing to a SMCL file.

{marker latex}{...}
{phang}
{opt latex(latex)} specifies the name of a LaTeX macro to render notes
for LaTeX output.  This style property is applicable only when
publishing to a LaTeX file.

{pmore}
Example LaTeX macro names are {cmd:textbf}, {cmd:textsf}, {cmd:textrm}, and
{cmd:texttt}.  Custom LaTeX macros are also allowed.  If {it:note} is the table
note, then {it:latex} is translated to the following when exporting to LaTeX:

{phang3}
{cmd:\}{it:latex} {cmd:{c -(}}{it:note}{cmd:{c )-}}

{dlgtab:Shading}

{phang}
{cmd:shading(}[{opth background:(collect style notes##color:bgcolor)}
{opth foreground:(collect style notes##color:fgcolor)}
{opth pattern:(collect style notes##fpattern:fpattern)}]{cmd:)}
sets the background color, foreground color, and fill pattern for notes.

{pmore}
These shading style properties are applicable when publishing to
Microsoft Excel, Microsoft Word, PDF, and HTML.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect: regress bpsystol weight i.agegrp}{p_end}
{phang2}{cmd:. collect stars _r_p 0.01 "***" 0.05 "**" 0.1 "*", attach(_r_b) shownote}{p_end}
{phang2}{cmd:. collect notes "Source: NHANES II"}{p_end}
{phang2}{cmd:. collect layout (colname) (result[_r_b])}{p_end}

{pstd}Make the table notes bold{p_end}
{phang2}{cmd:. collect style notes, font(, bold)}{p_end}

{pstd}Remove the existing note style properties{p_end}
{phang2}{cmd:. collect style notes, clear}{p_end}

{pstd}Underline the table notes{p_end}
{phang2}{cmd:. collect style notes, font(, underline)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:notes} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
