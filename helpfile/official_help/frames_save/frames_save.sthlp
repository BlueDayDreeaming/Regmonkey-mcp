{smcl}
{* *! version 1.0.0  21feb2023}{...}
{viewerdialog "frames" "dialog frames"}{...}
{vieweralsosee "[D] frames save" "mansection D framessave"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames describe" "help frames describe"}{...}
{vieweralsosee "[D] frames use" "help frames use"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames" "help frames"}{...}
{vieweralsosee "[D] save" "help save"}{...}
{viewerjumpto "Syntax" "frames_save##syntax"}{...}
{viewerjumpto "Menu" "frames_save##menu"}{...}
{viewerjumpto "Description" "frames_save##description"}{...}
{viewerjumpto "Links to PDF documentation" "frames_save##linkspdf"}{...}
{viewerjumpto "Options" "frames_save##options"}{...}
{viewerjumpto "Examples" "frames_save##examples"}{...}
{viewerjumpto "Stored results" "frames_save##results"}{...}
{p2colset 1 20 22 2}{...}
{p2col:{bf:[D] frames save} {hline 2}}Save a set of frames on disk{p_end}
{p2col:}({mansection D framessave:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:frames save}
{it:{help filename}}{cmd:,} {opt frames(framelist)}
[{it:options}]

{phang}
If {it:filename} is specified without an extension, {cmd:.dtas} is
assumed.  If {it:filename} contains embedded spaces or other special
characters, enclose it in double quotes.

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{p2coldent :* {opt frames(framelist)}}specify frames to be saved{p_end}
{synopt :{opt replace}}overwrite existing {cmd:.dtas} file{p_end}
{synopt :{opt linked}}save frames linked to those in {it:framelist}{p_end}
{synopt :{opt relaxed}}ignore missing linked frames{p_end}
{synopt :{opt comp:level(#)}}specify compression level; default is {cmd:complevel(1)}{p_end}
{synopt :{opt nol:abel}}omit value labels from the saved frames{p_end}
{synopt :{opt o:rphans}}save all value labels{p_end}
{synopt :{opt empty:ok}}save specified frames even if they have zero observations and zero variables{p_end}

{synopt :{opt all}}save {cmd:e(sample)} with the frames in which it exists; programmer's option{p_end}
{synoptline}
{p 4 6 2}
* {opt frames(framelist)} is required.{p_end}
{p 4 6 2}
{cmd:all} does not appear in the dialog box.


INCLUDE help menu_frames


{marker description}{...}
{title:Description}

{pstd}
{cmd:frames} {cmd:save} saves a set of frames as a Stata frameset ({cmd:.dtas}) file.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D framessaveRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt frames(framelist)} specifies the frames to be saved.  {it:framelist}
is a list of frame names separated by a space.  To save all frames in memory, 
specify {cmd:frames(_all)}.  {cmd:frames()} is required.

{phang}
{opt replace} permits {opt frames save} to overwrite {it:filename} if it
already exists.

{phang}
{opt linked} specifies that all frames linked to those in {it:framelist} are
also saved.  Linkages are established by the {opt frlink} command.  Note that
if frame {cmd:A} is linked to frame {cmd:B} through {cmd:frlink}, and frame
{cmd:B} is similarly linked to frame {cmd:C}, then saving frame {cmd:A} with
the {cmd:linked} option will also save frames {cmd:B} and {cmd:C}, as well as
other frames linked to {cmd:B} and {cmd:C}, and so forth.

{phang}
{cmd:relaxed} is allowed only with the {cmd:linked} option.
{cmd:relaxed} specifies that an error message not be issued if
a linked frame does not exist.

{phang}
{opt complevel(#)} specifies the compression level to be used.
{it:#} may be any integer from 0 to 9; the default is {cmd:complevel(1)}.
{cmd:complevel(0)} means no compression; a larger
{it:#} means more compression.  The compression level can also be set with 
{cmd:set dtascomplevel}; type {helpb set dtascomplevel:help set dtascomplevel}
to learn more.  {cmd:complevel()} overrides the {cmd:dtascomplevel} setting.

{phang}
{cmd:nolabel} specifies that value labels from the saved frames are
omitted.

{phang}
{cmd:orphans} specifies that all value labels be saved, including those not
attached to any variable.

{phang}
{cmd:emptyok} specifies that the frames be saved even if they contain zero 
observations and zero variables.

{pstd}
The following option is available with {cmd:frames save} but is not shown in
the dialog box:

{phang}
{cmd:all} specifies that {cmd:e(sample)} be saved with the frames in which it
exists.  {cmd:all} is a programmer's option.


{marker examples}{...}
{title:Examples}

{pstd}Create a frame named {cmd:census} and load population data from the 1980 census{p_end}
{phang2}{cmd:. clear all}{p_end}
{phang2}{cmd:. frame create census}{p_end}
{phang2}{cmd:. frame change census}{p_end}
{phang2}{cmd:. sysuse census}{p_end}

{pstd}Create a frame named {cmd:housing} and load housing data from the 1980 census{p_end}
{phang2}{cmd:. frame create housing}{p_end}
{phang2}{cmd:. frame change housing}{p_end}
{phang2}{cmd:. webuse hsng}{p_end}

{pstd}Save frames {cmd:census} and {cmd:housing} into a file named {cmd:myframeset.dtas}
{p_end}
{phang2}{cmd:. frames save myframeset, frames(census housing)}{p_end}

{pstd}Drop frame {cmd:census}{p_end}
{phang2}{cmd:. frame drop census}

{pstd}Update {cmd:myframeset.dtas} to only include frame {cmd:housing}{p_end}
{phang2}{cmd:. frames save myframeset, frames(housing) replace}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:frames save} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:r(complevel)}}compression level{p_end}
{synopt :{cmd:r(compsize)}}size, in bytes, of compressed file{p_end}
{synopt :{cmd:r(compratio)}}compression ratio, defined as the ratio of compressed size to uncompressed size{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(fn)}}pathname of saved frameset file{p_end}
{synopt :{cmd:r(frames)}}list of frames saved, listed in the same order as in option {cmd:frames()}; if {cmd:frames(_all)} is used, then the working frame is listed first, followed by the remaining frames in alphabetical order{p_end}
{synopt :{cmd:r(first)}}first frame in {cmd:r(frames)}{p_end}
{p2colreset}{...}
