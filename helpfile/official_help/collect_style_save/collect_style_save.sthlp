{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect style save" "dialog collect_style_save"}{...}
{vieweralsosee "[TABLES] collect style save" "mansection TABLES collectstylesave"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style use" "help collect style use"}{...}
{viewerjumpto "Syntax" "collect_style_save##syntax"}{...}
{viewerjumpto "Menu" "collect_style_save##menu"}{...}
{viewerjumpto "Description" "collect_style_save##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_save##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_save##options"}{...}
{viewerjumpto "Example" "collect_style_save##example"}{...}
{viewerjumpto "Stored results" "collect_style_save##results"}{...}
{p2colset 1 32 34 2}{...}
{p2col:{bf:[TABLES] collect style save} {hline 2}}Save collection styles to disk{p_end}
{p2col:}({mansection TABLES collectstylesave:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style save} {it:{help filename}}
[{cmd:,}
{cmd:replace}
{opt name(cname)}]

{pstd}
where {it:cname} is a collection name.

{pstd}
If {it:{help filename}} is specified without an extension, {cmd:.stjson} is
assumed.  If {it:filename} contains embedded spaces, enclose it in double
quotes.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect styles > Save styles}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:save} saves the current collection's style
 and layout to a file.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstylesaveQuickstart:Quick start}

        {mansection TABLES collectstylesaveRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{cmd:replace} specifies that {it:{help filename}} be replaced if it already
exists.

{phang}
{opt name(cname)} specifies the collection from which the style and layout are
to be saved.  By default, the style and layout from the current collection are
saved.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol bmi}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol bmi age}{p_end}
{phang2}{cmd:. collect label values cmdset 1 "Model 1" 2 "Model 2"}{p_end}
{phang2}{cmd:. collect label dim colname "Covariates", modify}{p_end}
{phang2}{cmd:. collect style header result, level(hide)}{p_end}
{phang2}{cmd:. collect style header colname, level(value) title(label)}{p_end}
{phang2}{cmd:. collect layout (colname) (cmdset#result)}

{pstd}
Save the style and layout from the current collection
to the file {cmd:regstyle.stjson}{p_end}
{phang2}{cmd:. collect style save regstyle}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:save} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(filename)}}name of the new file{p_end}
{p2colreset}{...}
