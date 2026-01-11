{smcl}
{* *! version 1.0.0  21feb2023}{...}
{viewerdialog "frames" "dialog frames"}{...}
{vieweralsosee "[D] frames describe" "mansection D framesdescribe"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames save" "help frames save"}{...}
{vieweralsosee "[D] frames use" "help frames use"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames" "help frames"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] describe" "help describe"}{...}
{viewerjumpto "Syntax" "frames_describe##syntax"}{...}
{viewerjumpto "Menu" "frames_describe##menu"}{...}
{viewerjumpto "Description" "frames_describe##description"}{...}
{viewerjumpto "Links to PDF documentation" "frames_describe##linkspdf"}{...}
{viewerjumpto "Options" "frames_describe##options"}{...}
{viewerjumpto "Examples" "frames_describe##examples"}{...}
{viewerjumpto "Stored results" "frames_describe##results"}{...}
{p2colset 1 24 26 2}{...}
{p2col:{bf:[D] frames describe} {hline 2}}Describe frames in memory or in a
file{p_end}
{p2col:}({mansection D framesdescribe:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}Describe frames in memory

{p 8 16 2}
{cmd:frames describe}
[{varlist}]
[{cmd:,} {it:memory_options}]


{pstd}Describe frames in a file

{p 8 16 2}
{cmd:frames describe}
[{varlist}]
{cmd:using} {it:{help filename}}
[{cmd:,} {it:file_options}]

{phang}
If {it:filename} is specified without an extension, {cmd:.dtas} is
assumed.  If {it:filename} contains embedded spaces or other special
characters, enclose it in double quotes.

{synoptset 20}{...}
{synopthdr:memory_options}
{synoptline}
{synopt :{opt frames(framelist)}}list of frames to describe{p_end}
{synopt :{opt si:mple}}display only variable names{p_end}
{synopt :{opt s:hort}}display only general information{p_end}
{synopt :{opt f:ullnames}}do not abbreviate variable names{p_end}
{synopt :{opt n:umbers}}display variable number along with name{p_end}
{synoptline}

{synopthdr:file_options}
{synoptline}
{synopt :{opt frames(framelist)}}list of frames to describe{p_end}
{synopt :{opt si:mple}}display only variable names{p_end}
{synopt :{opt s:hort}}display only general information{p_end}
{synoptline}


INCLUDE help menu_frames


{marker description}{...}
{title:Description}

{pstd}
{cmd:frames describe} produces a summary of frames in memory or in a Stata
frameset ({cmd:.dtas}) file.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D framesdescribeRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{pstd}
Options are presented under the following headings:

        {help frames describe##optsmemory:Options to describe frames in memory}
        {help frames describe##optsfile:Options to describe frames in a file}


{marker optsmemory}{...}
    {title:Options to describe frames in memory}

{phang}
{opt frames(framelist)} specifies the list of frames to describe.

{phang}
{opt simple} displays only the variable names in a compact format.
{opt simple} may not be combined with other options, except for
{opt frames()}.

{phang}
{opt short} suppresses the specific information for each variable.  Only the
general information (number of observations, number of variables, and
sort order) is displayed.

{phang}
{opt fullnames} specifies that {opt frames} {opt describe} display the full
names of the variables.  The default is to present an abbreviation when the
variable name is longer than 15 characters.  {opt fullnames} may not be
specified with {opt numbers}.

{phang}
{opt numbers} specifies that {cmd:frames describe} present the variable number
with the variable name.  If {cmd:numbers} is specified, variable names are
abbreviated when the name is longer than eight characters.  {cmd:numbers}
may not be specified with {cmd:fullnames}.


{marker optsfile}{...}
    {title:Options to describe frames in a file}

{phang}
{opt frames(framelist)} specifies the list of frames to describe.

{phang}
{opt simple} displays only the variable names in a compact format.
{opt simple} may not be combined with other options, except for
{opt frames()}.

{phang}
{opt short} suppresses the specific information for each variable.  Only the
general information (number of observations, number of variables, and
sort order) is displayed.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. clear frames}{p_end}
{phang2}{cmd:. sysuse census}{p_end}
{phang2}{cmd:. frame rename default census}{p_end}
{phang2}{cmd:. frame create housing}{p_end}
{phang2}{cmd:. frame change housing}{p_end}
{phang2}{cmd:. webuse hsng}{p_end}

{pstd}Get detailed information about the data in each frame in memory{p_end}
{phang2}{cmd:. frames describe}

{pstd}Show detailed information only for variables {cmd:state} and
{cmd:region}, as well as all variables whose names begin with {cmd:pop},
for all frames in memory{p_end}
{phang2}{cmd:. frames describe state region pop*}

{pstd}Show detailed information for variables whose names begin with {cmd:pop}
in the {cmd:housing} frame{p_end}
{phang2}{cmd:. frames describe pop*, frames(housing)}

{pstd}Show only general information for the {cmd:housing} frame{p_end}
{phang2}{cmd:. frames describe, frames(housing) short}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:frames describe} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(complevel)}}compression level (with option {cmd:using} only){p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(frames)}}list of frames described{p_end}
{synopt :{cmd:r(first)}}first frame in {cmd:r(frames)} (with option {cmd:using}
only){p_end}
{synopt :{cmd:r(N)}}number of observations in each frame{p_end}
{synopt :{cmd:r(k)}}number of variables in each frame{p_end}
{synopt :{cmd:r(width)}}width of frames{p_end}
{synopt :{cmd:r(changed)}}{cmd:1} or {cmd:0} for each frame in memory:
  {cmd:1} means the data in the frame have changed since last save;
  {cmd:0} means they have not changed{p_end}
{p2colreset}{...}
