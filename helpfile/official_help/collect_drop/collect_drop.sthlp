{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect drop" "dialog collect_drop"}{...}
{vieweralsosee "[TABLES] collect drop" "mansection TABLES collectdrop"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect clear" "help collect clear"}{...}
{viewerjumpto "Syntax" "collect_drop##syntax"}{...}
{viewerjumpto "Menu" "collect_drop##menu"}{...}
{viewerjumpto "Description" "collect_drop##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_drop##linkspdf"}{...}
{viewerjumpto "Examples" "collect_drop##examples"}{...}
{viewerjumpto "Stored results" "collect_drop##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[TABLES] collect drop} {hline 2}}Drop collections from memory{p_end}
{p2col:}({mansection TABLES collectdrop:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Drop specified collections

{p 8 16 2}
{cmd:collect drop} {it:cname} [{it:cname} ...]


{pstd}
Drop all but the specified collections

{p 8 16 2}
{cmd:collect keep} {it:cname} [{it:cname} ...]


{phang}
where {it:cname} is the name of an existing collection.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Drop or keep collections}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:drop} eliminates collections from memory. 

{pstd}
{cmd:collect} {cmd:keep} works the same way as {cmd:collect} {cmd:drop}, 
except that you specify the collections to be kept rather than the 
collections to be deleted.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectdropQuickstart:Quick start}

        {mansection TABLES collectdropRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect create nointeraction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect create interaction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
{phang2}{cmd:. collect combine tworegs = nointeraction interaction}{p_end}

{pstd}Drop collections {cmd:nointeraction} and {cmd:interaction}{p_end}
{phang2}{cmd:. collect drop nointeraction interaction}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect create nointeraction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect create interaction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}

{pstd}Drop all collections, except for {cmd:interaction}{p_end}
{phang2}{cmd:. collect keep interaction}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:drop} and {cmd:collect} {cmd:keep} store the following in
{cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of current collection{p_end}
{synopt :{cmd:s(collections)}}list of dropped collections{p_end}
{p2colreset}{...}
