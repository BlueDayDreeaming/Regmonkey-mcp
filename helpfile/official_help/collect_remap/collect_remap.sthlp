{smcl}
{* *! version 1.0.1  05aug2021}{...}
{viewerdialog "collect remap" "dialog collect_remap"}{...}
{vieweralsosee "[TABLES] collect remap" "mansection TABLES collectremap"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect addtags" "help collect addtags"}{...}
{vieweralsosee "[TABLES] collect recode" "help collect recode"}{...}
{viewerjumpto "Syntax" "collect_remap##syntax"}{...}
{viewerjumpto "Menu" "collect_remap##menu"}{...}
{viewerjumpto "Description" "collect_remap##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_remap##linkspdf"}{...}
{viewerjumpto "Options" "collect_remap##options"}{...}
{viewerjumpto "Examples" "collect_remap##examples"}{...}
{viewerjumpto "Stored results" "collect_remap##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[TABLES] collect remap} {hline 2}}Remap tags in a collection{p_end}
{p2col:}({mansection TABLES collectremap:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Remap tags from an existing dimension to a new dimension, with the level unchanged

{p 8 16 2}
{cmd:collect remap} {it:olddim} {cmd:=} {it:newdim}
[{cmd:,} {opt name(cname)} {opt fortags(taglist)}]


{pstd}
Remap tags with specified levels of an existing dimension to a new dimension, with the level unchanged

{p 8 16 2}
{cmd:collect remap} {it:olddim}{cmd:[}{it:oldlevels}{cmd:]} {cmd:=}
{it:newdim} 
[{cmd:,} {opt name(cname)}
{opt fortags(taglist)}]


{pstd}
Remap tags with specified levels of an existing dimension to new levels 
of a new dimension

{p 8 16 2}
{cmd:collect remap} {it:olddim}{cmd:[}{it:oldlevels}{cmd:]} {cmd:=}
{it:newdim}{cmd:[}{it:newlevels}{cmd:]}
[{cmd:,}
{opt name(cname)}
{opt fortags(taglist)}]


{phang}
where {it:olddim} is the name of an existing dimension in the collection,
{it:newdim} is the name of a dimension into which levels of {it:oldim} are to
be mapped, {it:oldlevels} are the names of existing levels in the dimension,
and {it:newlevels} are the names of the levels to which {it:oldlevels} are to
be set.

{phang}
Levels {cmd:_r_ci} and {cmd:_r_cri} of dimension {cmd:result} are not
allowed in {it:oldlevels}.

{phang}
Distinguish between {cmd:[]}, which are to be typed, and [], which indicate
optional arguments.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:remap} remaps tags associated with values in a collection.
Remapping tags can be useful when you need to specify a table layout but
the original tags do not allow you to place values from different 
commands that are tagged differently into the same rows, columns, or tables. 
 
{pstd}
With {cmd:collect} {cmd:remap}, you can remap tags for levels of an 
existing dimension to a new dimension with the same levels, remap tags for 
levels of an existing dimension to a new dimension with new levels, or 
remap tags for levels of an existing dimension to new levels within the
existing dimension. 


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectremapQuickstart:Quick start}

        {mansection TABLES collectremapRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection in which to remap items. If this 
option is not specified, the change is made in the current collection. 

{dlgtab:Options}

{phang}
{opt fortags(taglist)} specifies conditions for selecting the values to which
remapped tags will be applied. Values with tags in {it:taglist} will have
their tags remapped.

{pmore}
Within the {it:taglist}, if tags are joined by {cmd:#}, values having all of
these tags are selected; if tags are separated by a space, values with any of
these tags are selected.

{pmore2}
{it:taglist} contains

                {it:tagspec}

                {it:tagspec} {it:taglist}

{pmore2}
{it:tagspec} contains

                {it:tag}

                {it:tag}{cmd:#}{it:tag}[{cmd:#}{it:tag}[...]]

{pmore2}
{it:tag} contains

                {it:dimension}

                {it:dimension}[{it:levels}]

{pmore2}
{it:dimension} is a dimension in the collection.

{pmore2}
{it:levels} are levels of the corresponding dimension.

{pmore2}
Levels {cmd:_r_ci} and {cmd:_r_cri} of dimension {cmd:result} are not allowed
in {it:taglist}.

{pmore2}
Distinguish between {cmd:[]}, which are to be typed, and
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

{pstd}Remap {cmd:statcmd[3]} tags so that the mean of each dependent variable
is tagged with the same level of statcmd as the corresponding regression
results{p_end}
{phang2}{cmd:. collect remap statcmd[3]=statcmd[1], fortags(var[bpsystol])}
{p_end}
{phang2}{cmd:. collect remap statcmd[3]=statcmd[2], fortags(var[bpdiast])}
{p_end}
{phang2}{cmd:. collect preview}

{pstd}Remap the levels {cmd:bpsystol} and {cmd:bpdiast} of dimension
{cmd:colname} to the same level, {cmd:mean}, so that the means of the dependent
variables can be placed on the same row{p_end}
{phang2}{cmd:. collect remap colname[bpsystol bpdiast] = colname[mean mean]}
{p_end}
{phang2}{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:remap} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(k_remapped)}}number of remapped items{p_end}
{p2colreset}{...}
