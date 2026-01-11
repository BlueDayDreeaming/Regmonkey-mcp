{smcl}
{* *! version 1.0.0  14nov2021}{...}
{vieweralsosee "[TABLES] set etable_style" "mansection TABLES setetable_style"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] etable" "help etable"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{viewerjumpto "Syntax" "set_etable_style##syntax"}{...}
{viewerjumpto "Description" "set_etable_style##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_etable_style##linkspdf"}{...}
{viewerjumpto "Option" "set_etable_style##option"}{...}
{viewerjumpto "Remarks" "set_etable_style##remarks"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[TABLES] set etable_style} {hline 2}}Default style settings for etable{p_end}
{p2col:}({mansection TABLES setetable_style:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Use the system default styles in tables

{p 8 23 2}
{cmd:set etable_style etable}
[{cmd:,} {cmdab:perm:anently}]


{pstd}
Specify a style set to be used as the default in tables

{p 8 23 2}
{cmd:set etable_style}
{it:style}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set} {cmd:etable_style} controls the default styles used in tables
created by {cmd:etable}.  The default setting is {cmd:etable}, which means
that {cmd:etable} uses the styles defined in the file
{cmd:style-etable.stjson}.  This file can be found in the ado-path.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES setetable_style:Remarks and examples}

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
{cmd:set} {cmd:etable_style} controls the default style used in tables
created by {helpb etable}.  The default setting is {cmd:etable}, which means
{cmd:etable} uses the styles defined in the file {cmd:style-etable.stjson}.
This file can be found in the ado-path.

{pstd}
However, if you have a style that you plan to use with many of the tables that
you will be creating, you can save that style to a file with
{helpb collect style save}.  For example, you can save your style as
{cmd:tabstyle.stjson} by typing the following:

{phang2}
{cmd:. collect style save tabstyle.stjson}

{pstd}
Then, to use that style by default with tables created by {cmd:etable}, you
would type

{phang2}
{cmd:. set etable_style tabstyle}

{pstd}
{cmd:set} {cmd:etable_style} will then search for {cmd:style-tabstyle.stjson}
in the ado-path.  If {cmd:style-tabstyle.stjson} is not found, it will search
the ado-path for {cmd:tabstyle.stjson}.

{pstd}
To see the current setting, type

{phang2}
{cmd:. display c(etable_style)}{p_end}
