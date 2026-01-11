{smcl}
{* *! version 1.0.0  04apr2021}{...}
{vieweralsosee "[TABLES] set collect_warn" "mansection TABLES setcollect_warn"}{...}
{viewerjumpto "Syntax" "set_collect_warn##syntax"}{...}
{viewerjumpto "Description" "set_collect_warn##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_collect_warn##linkspdf"}{...}
{viewerjumpto "Option" "set_collect_warn##option"}{...}
{viewerjumpto "Remarks" "set_collect_warn##remarks"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[TABLES] set collect_warn} {hline 2}}Warning settings for collections{p_end}
{p2col:}({mansection TABLES setcollect_warn:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 26 2}
{cmd:set collect_warn}
{{cmd:on} | {cmd:off}}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set} {cmd:collect_warn} controls whether {cmd:collect} shows notes
warning about unrecognized tags.  The default setting is {cmd:on}, which means
that {cmd:collect} subcommands will produce a note when they encounter a tag
({cmd:dimension[level]}) that is not present in a given collection.  When
{cmd:set} {cmd:collect_warn} is {cmd:off}, no such notes are produced.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES setcollect_warnRemarksandexamples:Remarks and examples}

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
{cmd:set} {cmd:collect_warn} controls whether {cmd:collect} shows notes
warning about unrecognized tags.
By default,
{help collect layout},
{help collect style use},
{help collect use},
{help collect combine}, and
{help collect style cell}
produce a note when they encounter a tag that is not present in 
the collection.  If you prefer not to see such notes, you can type

{phang2}
{cmd:. set collect_warn off}

{pstd}
This can be useful if, for instance, you use a style with
{cmd:collect style use} before you have collected all your results.
You may get warnings related to tags that will be created later.

{pstd}
If you wish to turn off all future warnings, you can type

{phang2}
{cmd:. set collect_warn off, permanently}

{pstd}
Whether you set the warnings to be off or to be on, you can control the 
warnings when you run one of the {cmd:collect} subcommands by specifying
the {cmd:warn} or {cmd:nowarn} option.

{pstd}
To see the current setting, you can type

{phang2}
{cmd:. display c(collect_warn)}{p_end}
