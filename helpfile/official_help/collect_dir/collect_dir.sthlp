{smcl}
{* *! version 1.0.0  10apr2021}{...}
{vieweralsosee "[TABLES] collect dir" "mansection TABLES collectdir"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect dims" "help collect dims"}{...}
{vieweralsosee "[TABLES] collect get" "help collect get"}{...}
{vieweralsosee "[TABLES] collect set" "help collect set"}{...}
{viewerjumpto "Syntax" "collect_dir##syntax"}{...}
{viewerjumpto "Description" "collect_dir##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_dir##linkspdf"}{...}
{viewerjumpto "Example" "collect_dir##example"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[TABLES] collect dir} {hline 2}}Display names of all collections in
memory{p_end}
{p2col:}({mansection TABLES collectdir:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

        {cmd:collect dir}


        {cmd:collect}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:dir} lists all collections in memory and identifies the
current collection.  {cmd:collect} by itself is a synonym for {cmd:collect} 
{cmd:dir}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectdirRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}{p_end}

{pstd}List all the collections in memory{p_end}
{phang2}{cmd:. collect dir}{p_end}
