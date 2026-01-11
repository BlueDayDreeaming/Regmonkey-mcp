{smcl}
{* *! version 1.0.0  04apr2021}{...}
{vieweralsosee "[TABLES] set collect_label " "mansection TABLES setcollect_label"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect label" "help collect label"}{...}
{viewerjumpto "Syntax" "set_collect_label##syntax"}{...}
{viewerjumpto "Description" "set_collect_label##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_collect_label##linkspdf"}{...}
{viewerjumpto "Option" "set_collect_label##option"}{...}
{viewerjumpto "Remarks" "set_collect_label##remarks"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[TABLES] set collect_label} {hline 2}}Label settings for collections{p_end}
{p2col:}({mansection TABLES setcollect_label:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Use the system default labels in tables

{p 8 25 2}
{cmd:set collect_label default}
[{cmd:,} {cmdab:perm:anently}]


{pstd}
Specify a label set to be used as default labels in tables

{p 8 25 2}
{cmd:set collect_label}
{it:label}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set} {cmd:collect_label} controls the default labels used in tables
created by {cmd:collect}.  The default setting is {cmd:default}, which means
that {cmd:collect} uses the labels defined in the file
{cmd:label-default.stjson}.  This file can be found in the ado-path.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES setcollect_labelRemarksandexamples:Remarks and examples}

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
{cmd:set} {cmd:collect_label} controls the default labels used in tables
created by {cmd:collect}.  The default setting is {cmd:default}, which means
that {cmd:collect} uses the labels defined in the file
{cmd:label-default.stjson}.  This file can be found in the ado-path.

{pstd}
However, if you have a set of labels that you plan to use with many of the
tables that you will be creating, you can save those labels to a file with
{helpb collect label:collect label save}.
For example, you can save your labels under the filename {cmd:mylabels.stjson}
by typing the following:

{phang2}
{cmd:. collect label save mylabels.stjson}

{pstd}
Then, to use these labels by default when creating tables with {cmd:collect},
you would type

{phang2}
{cmd:. set collect_label mylabels}

{pstd}
{cmd:set} {cmd:collect_label} will then search for {cmd:label-mylabels.stjson}
in the ado-path. If {cmd:label-mylabels.stjson} is not found, it will search
the ado-path for {cmd:mylabels.stjson}.

{pstd}
To see the current setting, type

{phang2}
{cmd:. display c(collect_label)}{p_end}
