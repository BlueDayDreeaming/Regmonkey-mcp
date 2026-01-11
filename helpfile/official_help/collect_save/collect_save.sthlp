{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect save" "dialog collect_save"}{...}
{vieweralsosee "[TABLES] collect save" "mansection TABLES collectsave"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect use" "help collect use"}{...}
{viewerjumpto "Syntax" "collect_save##syntax"}{...}
{viewerjumpto "Menu" "collect_save##menu"}{...}
{viewerjumpto "Description" "collect_save##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_save##linkspdf"}{...}
{viewerjumpto "Options" "collect_save##options"}{...}
{viewerjumpto "Example" "collect_save##example"}{...}
{viewerjumpto "Stored results" "collect_save##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[TABLES] collect save} {hline 2}}Save a collection to disk{p_end}
{p2col:}({mansection TABLES collectsave:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {cmd:save} [{it:{help filename}}]
[{cmd:,} {opt replace} {opt name(cname)}]


{phang}
If {it:{help filename}} is specified without an extension, {cmd:.stjson} is
assumed.  If {it:filename} contains embedded spaces, enclose it in double
quotes.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Save collection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:save} saves a collection to a file.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectsaveQuickstart:Quick start}

        {mansection TABLES collectsaveRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{cmd:replace} permits {cmd:collect} {cmd:save} to overwrite an existing file.

{phang}
{opt name(cname)} specifies the name of the collection to be saved.
By default, the current collection is saved.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
{phang2}{cmd:. collect dir}{p_end}

{pstd}Save the current collection to {cmd:regressions.stjson}{p_end}
{phang2}{cmd:. collect save regressions}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:save} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of saved collection{p_end}
{synopt :{cmd:s(filename)}}name of the file{p_end}
{p2colreset}{...}
