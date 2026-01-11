{smcl}
{* *! version 1.0.0  14jan2023}{...}
{vieweralsosee "[TABLES] set dtable_style" "mansection TABLES setdtable_style"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] dtable" "help dtable"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{viewerjumpto "Syntax" "set_dtable_style##syntax"}{...}
{viewerjumpto "Description" "set_dtable_style##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_dtable_style##linkspdf"}{...}
{viewerjumpto "Option" "set_dtable_style##option"}{...}
{viewerjumpto "Remarks" "set_dtable_style##remarks"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[TABLES] set dtable_style} {hline 2}}Default style settings for dtable{p_end}
{p2col:}({mansection TABLES setdtable_style:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Use the system default styles in tables

{p 8 23 2}
{cmd:set dtable_style dtable}
[{cmd:,} {cmdab:perm:anently}]


{pstd}
Specify a style set to be used as the default in tables

{p 8 23 2}
{cmd:set dtable_style}
{it:style}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set} {cmd:dtable_style} controls the default styles used in tables
created by {cmd:dtable}.  The default setting is {cmd:dtable}, which means
that {cmd:dtable} uses the styles defined in the file
{cmd:style-dtable.stjson}.  This file can be found in the ado-path.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES setdtable_style:Remarks and examples}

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
{cmd:set} {cmd:dtable_style} controls the default style used in tables
created by {helpb dtable}.  The default setting is {cmd:dtable}, which means
{cmd:dtable} uses the styles defined in the file {cmd:style-dtable.stjson}.
This file can be found in the ado-path.

{pstd}
However, if you have a style that you plan to use with many of the tables that
you will be creating, you can save that style to a file with
{helpb collect style save}.  For example, you can save your style as
{cmd:tabstyle.stjson} by typing the following:

{phang2}
{cmd:. collect style save tabstyle.stjson}

{pstd}
Then, to use that style by default with tables created by {cmd:dtable}, you
would type

{phang2}
{cmd:. set dtable_style tabstyle}

{pstd}
{cmd:set} {cmd:dtable_style} will then search for {cmd:style-tabstyle.stjson}
in the ado-path.  If {cmd:style-tabstyle.stjson} is not found, it will search
the ado-path for {cmd:tabstyle.stjson}.

{pstd}
To see the current setting, type

{phang2}
{cmd:. display c(dtable_style)}{p_end}
