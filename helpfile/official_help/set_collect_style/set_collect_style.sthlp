{smcl}
{* *! version 1.0.0  04apr2021}{...}
{vieweralsosee "[TABLES] set collect_style " "mansection TABLES setcollect_style"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{viewerjumpto "Syntax" "set_collect_style##syntax"}{...}
{viewerjumpto "Description" "set_collect_style##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_collect_style##linkspdf"}{...}
{viewerjumpto "Option" "set_collect_style##option"}{...}
{viewerjumpto "Remarks" "set_collect_style##remarks"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[TABLES] set collect_style} {hline 2}}Style settings for collections{p_end}
{p2col:}({mansection TABLES setcollect_style:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Use the system default styles in tables

{p 8 26 2}
{cmd:set collect_style default}
[{cmd:,} {cmdab:perm:anently}]


{pstd}
Specify a style set to be used as the default in tables

{p 8 26 2}
{cmd:set collect_style}
{it:style}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set} {cmd:collect_style} controls the default styles used in tables
created by {cmd:collect}.  The default setting is {cmd:default}, which means
that {cmd:collect} uses the styles defined in the file
{cmd:style-default.stjson}.  This file can be found in the ado-path.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES setcollect_styleRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{cmd:permanently} specifies that, in addition to making the change right now,
the setting be remembered and become the default setting when you invoke
Stata.


{marker remarks}{...}
{title:Remarks}

{pstd}
{cmd:set} {cmd:collect_style} controls the default style used in tables
created by {cmd:collect}.  The default setting is {cmd:default}, which means
that {cmd:collect} uses the styles defined in the file
{cmd:style-default.stjson}.  This file can be found in the ado-path.

{pstd}
However, if you have a style that you plan to use with many of the
tables that you will be creating, you can save that style to a file with
{helpb collect style save}.  For example, you can save your style as
{cmd:mystyle.stjson} by typing the following:

{phang2}
{cmd:. collect style save mystyle.stjson}

{pstd}
Then, to use that style by default with tables created by {cmd:collect}, you
would type

{phang2}
{cmd:. set collect_style mystyle}

{pstd}
{cmd:set} {cmd:collect_style} will then search for {cmd:style-mystyle.stjson}
in the ado-path.  If {cmd:style-mystyle.stjson} is not found, it will search
the ado-path for {cmd:mystyle.stjson}.

{pstd}
To see the current setting, type

{phang2}
{cmd:. display c(collect_style)}{p_end}
