{smcl}
{* *! version 1.0.0  10apr2021}{...}
{vieweralsosee "[TABLES] collect clear" "mansection TABLES collectclear"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect get" "help collect "}{...}
{vieweralsosee "[TABLES] collect drop" "help collect drop"}{...}
{viewerjumpto "Syntax" "collect_clear##syntax"}{...}
{viewerjumpto "Description" "collect_clear##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_clear##linkspdf"}{...}
{viewerjumpto "Example" "collect_clear##example"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[TABLES] collect clear} {hline 2}}Clear all collections in
memory{p_end}
{p2col:}({mansection TABLES collectclear:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {cmd:clear}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:clear} clears all collection information from memory.
{cmd:clear} {cmd:collect} is a synonym for {cmd:collect} {cmd:clear}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectclearRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect get _r_b _r_se: regress mpg price i.foreign}

{pstd}Clear all collection information from memory{p_end}
{phang2}{cmd:. collect clear}{p_end}
