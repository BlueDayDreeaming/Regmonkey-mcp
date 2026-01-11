{smcl}
{* *! version 1.0.0  10apr2021}{...}
{vieweralsosee "[TABLES] collect dims" "mansection TABLES collectdims"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect label" "help collect label"}{...}
{vieweralsosee "[TABLES] collect levelsof" "help collect levelsof"}{...}
{viewerjumpto "Syntax" "collect_dims##syntax"}{...}
{viewerjumpto "Description" "collect_dims##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_dims##linkspdf"}{...}
{viewerjumpto "Option" "collect_dims##option"}{...}
{viewerjumpto "Example" "collect_dims##example"}{...}
{viewerjumpto "Stored results" "collect_dims##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[TABLES] collect dims} {hline 2}}List dimensions in a collection{p_end}
{p2col:}({mansection TABLES collectdims:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {cmd:dims}
[{cmd:,} {opt name(cname)}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:dims} lists the dimensions in a collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectdimsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{opt name(cname)} specifies the collection for which dimensions should
be listed, instead of the current collection.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect create mycollection}{p_end}
{phang2}{cmd:. collect: summarize mpg price i.foreign trunk}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}

{pstd}List the dimensions of the collection named {cmd:mycollection}, which
has summary statistics and regression results{p_end}
{phang2}{cmd:. collect dims}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:dims} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(dimnames)}}list of dimension names in collection{p_end}
{synopt:{cmd:s(dimsizes)}}list of dimension sizes in collection{p_end}
{p2colreset}{...}
