{smcl}
{* *! version 1.0.1  05aug2021}{...}
{viewerdialog "collect recode" "dialog collect_recode"}{...}
{vieweralsosee "[TABLES] collect recode" "mansection TABLES collectrecode"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect addtags" "help collect addtags"}{...}
{vieweralsosee "[TABLES] collect remap" "help collect remap"}{...}
{viewerjumpto "Syntax" "collect_recode##syntax"}{...}
{viewerjumpto "Menu" "collect_recode##menu"}{...}
{viewerjumpto "Description" "collect_recode##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_recode##linkspdf"}{...}
{viewerjumpto "Options" "collect_recode##options"}{...}
{viewerjumpto "Examples" "collect_recode##examples"}{...}
{viewerjumpto "Stored results" "collect_recode##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[TABLES] collect recode} {hline 2}}Recode dimension levels in a
collection{p_end}
{p2col:}({mansection TABLES collectrecode:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect recode} {it:dim}
{it:oldlevel} {cmd:=} {it:newlevel}
[{it:oldlevel} {cmd:=} {it:newlevel} ...]
[{cmd:,} {opt name(cname)} {opt fortags(taglist)}]


{phang}
where {it:dim} is the name of a dimension in the collection, 
{it:oldlevel} is the name of an existing level in the dimension, 
and {it:newlevel} is the name of the level to which {it:oldlevel} is 
to be set.

{phang}
Levels {cmd:_r_ci} and {cmd:_r_cri} of dimension {cmd:result} are not
allowed in {it:oldlevel}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{opt collect} {opt recode} recodes dimension levels attached to values 
in the current collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectrecodeQuickstart:Quick start}

        {mansection TABLES collectrecodeRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection in which to recode the levels of
the dimension. If this option is not specified, the change is made in the
current collection. 

{dlgtab:Options}

{phang}
{opt fortags(taglist)} specifies conditions for selecting the values to which
the recoded levels will be applied. Values with tags in {it:taglist} will have
their levels recoded.

{pmore}
Within the {it:taglist}, if tags are joined by {cmd:#}, values having all of
these tags are selected; if tags are separated by a space, values with any of
these tags are selected.

{pmore2}{it:taglist} contains

                {it:tagspec}

                {it:tagspec} {it:taglist}

{pmore2}{it:tagspec} contains

                {it:tag}

                {it:tag}{cmd:#}{it:tag}[{cmd:#}{it:tag}[...]]

{pmore2}{it:tag} contains

                {it:dimension}

                {it:dimension}{cmd:[}{it:levels}{cmd:]}

{pmore2}{it:dimension} is a dimension in the collection.

{pmore2}{it:levels} are levels of the corresponding dimension.

{pmore2}Levels {cmd:_r_ci} and {cmd:_r_cri} of dimension {cmd:result}
are not allowed in {it:taglist}.

{pmore2}Distinguish between {cmd:[]}, which are to be typed, and
[], which indicate optional arguments.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. table (result colname) (statcmd),}
       {cmd:command(regress bpsystol age weight)} 
       {cmd:command(regress bpdiast age weight)}
       {cmd:statistic(mean bpsystol bpdiast) nformat(%6.3f)}{p_end}
{phang2}{cmd:. collect style header statcmd, level(value)}{p_end}
{phang2}{cmd:. collect preview}{p_end}

{pstd}Recode the means from level 3 of dimension {cmd:statcmd} to
levels 1 and 2, so that the mean of each dependent variable
is tagged with the same level of {cmd:statcmd} as the
corresponding regression results{p_end}
{phang2}{cmd:. collect recode statcmd 3 = 1, fortags(var[bpsystol])}{p_end}
{phang2}{cmd:. collect recode statcmd 3 = 2, fortags(var[bpdiast])}{p_end}
{phang2}{cmd:. collect preview}{p_end}

{pstd}Recode the means to the level mean of dimension {cmd:colname},
so that they can be displayed on the same row in the table{p_end}
{phang2}{cmd:. collect recode colname bpsystol = mean}{p_end}
{phang2}{cmd:. collect recode colname bpdiast = mean}{p_end}
{phang2}{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:recode} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(dimname)}}name of dimension{p_end}
{synopt:{cmd:s(k_recoded)}}number of recoded items{p_end}
{p2colreset}
