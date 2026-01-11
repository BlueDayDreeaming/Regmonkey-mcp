{smcl}
{* *! version 1.0.0  05aug2021}{...}
{viewerdialog "collect addtags" "dialog collect_addtags"}{...}
{vieweralsosee "[TABLES] collect addtags" "mansection TABLES collectaddtags"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect recode" "help collect recode"}{...}
{vieweralsosee "[TABLES] collect remap" "help collect remap"}{...}
{viewerjumpto "Syntax" "collect_addtags##syntax"}{...}
{viewerjumpto "Menu" "collect_addtags##menu"}{...}
{viewerjumpto "Description" "collect_addtags##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_addtags##linkspdf"}{...}
{viewerjumpto "Options" "collect_addtags##options"}{...}
{viewerjumpto "Examples" "collect_addtags##examples"}{...}
{viewerjumpto "Stored results" "collect_addtags##results"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[TABLES] collect addtags} {hline 2}}Add tags to items in a collection
{p_end}
{p2col:}({mansection TABLES collectaddtags:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {cmd:addtags} {it:tags}
[{cmd:,} {it:options}]

{phang}
{it:tags} is a dimension and its corresponding level, or it is a
space-separated list of dimensions and their corresponding levels:

{phang2}
{it:dimname}{cmd:[}{it:levvalue}{cmd:]}
[{it:dimname}{cmd:[}{it:levvalue}{cmd:]} ...]

{pmore}
If {it:levvalue} contains spaces, it must be enclosed in double quotes.

{synoptset 20 tabbed}{...}
{marker options_tbl}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt:{opt name(cname)}}add tags to items in collection {it:cname}{p_end}
{synopt:{opt replace}}replace the items' tags when in conflict{p_end}

{syntab:Options}
{synopt:{opt fortags(taglist)}}only add tags to values with tags in
{it:taglist}{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:addtags} adds tags to existing items in a collection. 


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectaddtagsQuickstart:Quick start}

        {mansection TABLES collectaddtagsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection in which to add tags. If this
option is not specified, the change is made in the current collection.

{phang}
{opt replace} specifies that the new tags replace the items' tags where they
are in conflict.

{dlgtab:Options}

{phang}
{opt fortags(taglist)} specifies conditions for selecting the values to
which tags will be added. Values with tags in {it:taglist} will have
the specified tags added to them.

{pmore}
Within the {it:taglist}, if tags are joined by {cmd:#}, values having all of
these tags are selected; if tags are separated by a space, values with any of
these tags are selected.

{phang2}
{it:taglist} contains

{phang3}
{it:tagspec}

{phang3}
{it:tagspec} {it:taglist}

{phang2}
{it:tagspec} contains

{phang3}
{it:tag}

{phang3}
{it:tag}{cmd:#}{it:tag}[{cmd:#}{it:tag}[...]]

{phang2}{it:tag} contains

{phang3}
{it:dimension}

{phang3}
{it:dimension}{cmd:[}{it:levels}{cmd:]}

{phang2}
{it:dimension} is a dimension in the collection.

{phang2}
{it:levels} are levels of the corresponding dimension.

{phang2}
Distinguish between {cmd:[]}, which are to be typed, and
[], which indicate optional arguments.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lbw}{p_end}
{phang2}{cmd:. table smoke low, name(default)}{p_end}
{phang2}{cmd:. collect: tabulate smoke low, chi2 exact}{p_end}

{pstd}Report the current layout to see that the tabulation is shown but not
Fisher's exact {it:p}-value ({cmd:p_exact}) or Pearson's chi-squared statistic
({cmd:chi2}){p_end}
{phang2}{cmd:. collect layout} 

{pstd}Appending rows for Fisher's exact {it:p}-value and Pearson's chi-squared
statistic fails because neither value is tagged with a level of
{cmd:low}{p_end}
{phang2}{cmd:. collect layout (smoke result[p_exact chi2]) (low)}{p_end}

{pstd}List the levels and labels for dimension {cmd:low}{p_end}
{phang2}{cmd:. collect label list low, all}

{pstd}Add the {cmd:Total} level of {cmd:low} ({cmd:.m}) to the tag for the
{cmd:p_exact} and {cmd:chi2} results{p_end}
{phang2}{cmd:. collect addtags low[.m], fortags(result[p_exact chi2])}

{pstd}Show the layout with the new tags{p_end}
{phang2}{cmd:. collect layout}

{pstd}Style to taste{p_end}
{phang2}{cmd:. collect style cell result[p_exact chi2], nformat(%5.3f)}{p_end}
{phang2}{cmd:. collect layout}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:addtags} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(k_changed)}}number of changed items{p_end}
{p2colreset}{...}
