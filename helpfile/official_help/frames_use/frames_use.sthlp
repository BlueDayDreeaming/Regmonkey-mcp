{smcl}
{* *! version 1.0.0  21feb2023}{...}
{viewerdialog "frames" "dialog frames"}{...}
{vieweralsosee "[D] frames use" "mansection D framesuse"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames describe" "help frames describe"}{...}
{vieweralsosee "[D] frames save" "help frames save"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames" "help frames"}{...}
{vieweralsosee "[D] sysuse" "help sysuse"}{...}
{vieweralsosee "[D] use" "help use"}{...}
{vieweralsosee "[D] webuse" "help webuse"}{...}
{viewerjumpto "Syntax" "frames_use##syntax"}{...}
{viewerjumpto "Menu" "frames_use##menu"}{...}
{viewerjumpto "Description" "frames_use##description"}{...}
{viewerjumpto "Links to PDF documentation" "frames_use##linkspdf"}{...}
{viewerjumpto "Options" "frames_use##options"}{...}
{viewerjumpto "Example" "frames_use##example"}{...}
{viewerjumpto "Stored results" "frames_use##results"}{...}
{p2colset 1 19 21 2}{...}
{p2col:{bf:[D] frames use} {hline 2}}Load a set of frames from disk{p_end}
{p2col:}({mansection D framesuse:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:frames use}
{it:{help filename}} [{cmd:,} {it:options}]

{phang}
If {it:filename} is specified without an extension, {cmd:.dtas} is assumed.
If {it:filename} contains embedded spaces or other special characters, it 
has to be enclosed in double quotes.

{synoptset 20}{...}
{synopthdr}
{synoptline}
{synopt :{opt frames(framelist)}}specify frames to be used{p_end}
{synopt :{opt clear}}clear all frames in memory and replace them with the frames from disk{p_end}
{synopt :{opt replace}}overwrite existing frames in memory with frames of the same name from {it:filename}{p_end}
{synoptline}


INCLUDE help menu_frames


{marker description}{...}
{title:Description}

{pstd}
{cmd:frames use} loads into memory a set of frames from a Stata frameset
({cmd:.dtas}) file previously saved by {helpb frames save}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D framesuseRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt frames(framelist)} specifies the frames to be loaded into memory.
{it:framelist} is a list of frame names separated by a space.  If
{cmd:frames()} is not specified, all frames are loaded.  The {cmd:frames()}
option does not change the current working frame; to change the working frame
after {cmd:frames use}, use {helpb frame change}.

{phang}
{opt clear} clears all frames in memory and replaces them with frames from
disk.  The new working frame will be the first frame that was specified in the
{opt frames(framelist)} option with {cmd:frames save}.

{pmore}
If both {cmd:clear} and {opt frames(framelist)} are specified with
{cmd:frames} {cmd:use}, the new working frame will be the first one listed in
{it:framelist}.

{phang}
{opt replace} replaces frames in memory with frames from {it:filename} if the
frame names are the same.  This option does not drop from memory existing
frames with different names.


{marker example}{...}
{title:Example}

{pstd}Clear all frames in memory and load the frames in {cmd:myframeset.dtas}{p_end}
{phang2}{cmd:. frames use myframeset, clear}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:frames use} stores the following in {cmd:r()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:r(fn)}}pathname of frameset{p_end}
{synopt :{cmd:r(frames)}}list of frames loaded{p_end}
{p2colreset}{...}
