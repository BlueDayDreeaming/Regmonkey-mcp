{smcl}
{* *! version 1.0.0  04apr2021}{...}
{vieweralsosee "[TABLES] set collect_double " "mansection TABLES setcollect_double"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect save" "help collect save"}{...}
{viewerjumpto "Syntax" "set_collect_double##syntax"}{...}
{viewerjumpto "Description" "set_collect_double##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_collect_double##linkspdf"}{...}
{viewerjumpto "Option" "set_collect_double##option"}{...}
{viewerjumpto "Remarks" "set_collect_double##remarks"}{...}
{p2colset 1 32 34 2}{...}
{p2col:{bf:[TABLES] set collect_double} {hline 2}}Storage type settings for
collections{p_end}
{p2col:}({mansection TABLES setcollect_double:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 26 2}
{cmd:set collect_double}
{{cmd:on} | {cmd:off}}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set} {cmd:collect_double} controls the storage type for numeric 
values that are saved in collections when using {helpb collect save}.  The
default setting is {cmd:on}, which saves numeric values using double
precision.  When {cmd:set} {cmd:collect_double} is {cmd:off}, numeric values
are converted to single precision before they are saved.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES setcollect_doubleRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{cmd:permanently} specifies that, in addition to making the change right now,
the setting be remembered and become the default setting when you invoke Stata.


{marker remarks}{...}
{title:Remarks}

{pstd}
{cmd:set} {cmd:collect_double} controls the storage type for numeric
values that are saved in collections when using
{manhelp collect_save TABLES:collect save}.  If you wish to save your
collection with values in single precision, you can type

{phang2}
{cmd:. set collect_double off}

{pstd}
The default setting is {cmd:on}, which saves numeric values using double
precision.  To apply the setting above permanently, meaning that it will be
remembered when you invoke Stata, you can type

{phang2}
{cmd:. set collect_double off, permanently}

{pstd}
To see the current setting, you can type

{phang2}
{cmd:. display c(collect_double)}{p_end}
