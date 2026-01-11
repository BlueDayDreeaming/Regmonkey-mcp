{smcl}
{* *! version 1.0.1  03mar2023}{...}
{viewerdialog "frames" "dialog frames"}{...}
{vieweralsosee "[D] frame drop" "mansection D framedrop"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames intro" "help frames intro"}{...}
{vieweralsosee "[D] frames" "help frames"}{...}
{vieweralsosee "[D] frames reset" "help frames_reset"}{...}
{viewerjumpto "Syntax" "frame_drop##syntax"}{...}
{viewerjumpto "Menu" "frame_drop##menu"}{...}
{viewerjumpto "Description" "frame_drop##description"}{...}
{viewerjumpto "Links to PDF documentation" "frame_drop##linkspdf"}{...}
{viewerjumpto "Examples" "frame_drop##examples"}{...}
{p2colset 1 19 21 2}{...}
{p2col:{bf:[D] frame drop} {hline 2}}Drop frames from memory{p_end}
{p2col:}({mansection D framedrop:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
{cmd:frame} {cmd:drop} {it:framename}
[{it:framename} [...]]


INCLUDE help menu_frames


{marker description}{...}
{title:Description}

{pstd}
{cmd:frame} {cmd:drop} eliminates from memory the specified frames, including
any data that are in those frames.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D framedropRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

{pstd}Drop a frame named {cmd:cars}{p_end}
{phang2}{cmd:. frame drop cars}{p_end}

{pstd}Drop all frames with name starting with {cmd:auto}{p_end}
{phang2}{cmd:. frame drop auto*}{p_end}

{pstd}Drop all frames with name starting with {cmd:f} followed by exactly
three characters{p_end}
{phang2}{cmd:. frame drop f???}{p_end}
