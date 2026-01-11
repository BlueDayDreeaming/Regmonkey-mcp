{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect style use" "dialog collect_style_use"}{...}
{vieweralsosee "[TABLES] collect style use" "mansection TABLES collectstyleuse"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{viewerjumpto "Syntax" "collect_style_use##syntax"}{...}
{viewerjumpto "Menu" "collect_style_use##menu"}{...}
{viewerjumpto "Description" "collect_style_use##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_use##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_use##options"}{...}
{viewerjumpto "Example" "collect_style_use##example"}{...}
{viewerjumpto "Stored results" "collect_style_use##results"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[TABLES] collect style use} {hline 2}}Use collection styles from disk{p_end}
{p2col:}({mansection TABLES collectstyleuse:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style use} {it:style}
[{cmd:,} {help collect_style_use##use_options:{it:options}}]

{pstd}
{it:style} specifies the name of a file that defines layout information and
style properties.  If {it:style} is not a filename or a file path, then the
following search logic is employed:

{phang2}
1.  search ado-path for {cmd:style}{cmd:-}{it:style}{cmd:.stjson}; use this file if
found.

{phang2}
2.  search ado-path for {it:style}{cmd:.stjson}; use this file if found.

{marker use_options}{...}
{synoptset 15}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}apply style and layout information to collection {it:cname}{p_end}
{synopt :{opt layout}}replace current layout with the layout defined in {it:style}{p_end}
{synopt :{opt override}}give precedence to style information in {it:style} over the collection's current style{p_end}
{synopt :{opt replace}}replace the collection's style with the one defined in {it:style}{p_end}
{synopt :[{opt no}]{cmd:warn}}display or suppress notes about tags that are not recognized;
default is to display{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect styles > Use styles}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:use} reads style properties and layout
information from a file and applies them to a collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleuseQuickstart:Quick start}

        {mansection TABLES collectstyleuseRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies a collection {it:cname} to which the style and
layout information are applied.  By default, the style and layout information
are applied to the current collection.

{phang}
{cmd:layout} replaces the collection's layout with the layout defined in
{it:style}.

{phang}
{cmd:override} specifies that style properties specified in {it:style} should
take precedence over the styles in the collection.  The default is to give
precedence to the styles in the collection if those styles are found both in
{it:style} and in the collection.

{phang}
{cmd:replace} specifies that the collection's style properties be replaced with
the style properties defined in {it:style}.

{phang}
{cmd:warn} and {cmd:nowarn} control the display of notes when {cmd:collect}
encounters a tag it does not recognize.

{pmore}
{cmd:warn}, the default, specifies that {cmd:collect} display notes when it
encounters a tag it does not recognize.

{pmore}
{cmd:nowarn} specifies that {cmd:collect} not show the notes.

{phang}
These options override the {cmd:collect_warn} setting; see
{helpb set collect_warn}.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol age}{p_end}
{phang2}{cmd:. collect style cell, nformat(%5.2f)}{p_end}
{phang2}{cmd:. collect style _cons first}{p_end}
{phang2}{cmd:. collect layout (colname) (result)}{p_end}
{phang2}{cmd:. collect style save myreg, replace}

{pstd}
Create a collection to store results from a logistic regression{p_end}
{phang2}{cmd:. collect create logit}{p_end}
{phang2}{cmd:. collect _r_b: logit highbp age}{p_end}
{phang2}{cmd:. collect layout (result) (colname)}

{pstd}
Replace the current style with the one specified in {cmd:myreg.stjson},
then preview the table{p_end}
{phang2}{cmd:. collect style use myreg.stjson, replace}{p_end}
{phang2}{cmd:. collect preview}

{pstd}
Same as above, but also replace the current layout with the one specified in
{cmd:myreg.stjson}.  Then, preview the table{p_end}
{phang2}{cmd:. collect style use myreg.stjson, replace layout}{p_end}
{phang2}{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:use} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(filename)}}name of the file used{p_end}
{p2colreset}{...}
