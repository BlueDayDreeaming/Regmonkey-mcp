{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect combine" "dialog collect_combine"}{...}
{vieweralsosee "[TABLES] collect combine" "mansection TABLES collectcombine"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect use" "help collect use"}{...}
{vieweralsosee "[TABLES] collect save" "help collect save"}{...}
{viewerjumpto "Syntax" "collect_combine##syntax"}{...}
{viewerjumpto "Menu" "collect_combine##menu"}{...}
{viewerjumpto "Description" "collect_combine##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_combine##linkspdf"}{...}
{viewerjumpto "Options" "collect_combine##options"}{...}
{viewerjumpto "Example" "collect_combine##example"}{...}
{viewerjumpto "Stored results" "collect_combine##results"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[TABLES] collect combine} {hline 2}}Combine collections{p_end}
{p2col:}({mansection TABLES collectcombine:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {cmd:combine} {it:newcname} {cmd:=} {it:cnamelist}
[{cmd:,} {it:options}]


{phang}
where {it:newcname} is the name of the new collection and 
{it:cnamelist} is a list of names of existing collections.

{synoptset 23 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt replace}}overwrite {it:newcname} if it exists{p_end}

{syntab:Options}
{synopt :{cmd:layout(left} | {cmd:right)}}specify the collection whose layout
is to be used; default is {cmd:layout(left)}{p_end}
{synopt :{cmd:style(left} | {cmd:right)}}specify the collection whose style is
to be used; default is {cmd:style(left)}{p_end}
{synopt :{cmd:label(left} | {cmd:right)}}specify the collection whose labels
are to be used; default is {cmd:label(left)}{p_end}
{synopt :[{cmd:no}]{cmd:warn}}display notes when encountering unrecognized
tags{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Combine collections}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:combine} combines separate collections into a single new
collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectcombineQuickstart:Quick start}

        {mansection TABLES collectcombineRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:replace} permits {cmd:collect combine} to overwrite {it:newcname} if it
already exists.  This option is required if the new collection already exists
and is not empty.

{dlgtab:Options}

{phang}
{cmd:layout(left} | {cmd:right)} specifies the collection whose layout will be
used in the new collection.

{phang2}
    {cmd:layout(left)} is the default; it applies the layout 
    from the leftmost collection in {it:cnamelist} to the new collection.

{phang2}
    {cmd:layout(right)} applies the layout from the rightmost collection in 
    {it:cnamelist} to the new collection.

{phang}
{cmd:style(left} | {cmd:right)} specifies the collection whose style will be 
used in the new collection.

{phang2}
    {cmd:style(left)} is the default; it applies the style definitions from the 
    leftmost collection in {it:cnamelist} to the new collection.

{phang2}
    {cmd:style(right)} applies the style definitions from the rightmost
    collection in {it:cnamelist} to the new collection.

{phang}
{cmd:label(left} | {cmd:right)} specifies the collection whose labels will be
used in the new collection.

{phang2}
    {cmd:label(left)} is the default; it applies the labels from the
    leftmost collection in {it:cnamelist} to the new collection.

{phang2}
    {cmd:label(right)} applies the labels from the rightmost collection in 
    {it:cnamelist} to the new collection.

{phang}
{cmd:warn} and {cmd:nowarn} control the display of notes when {cmd:collect}
encounters a tag it does not recognize.

{phang2}
    {cmd:warn}, the default, specifies that {cmd:collect} show the notes.

{phang2}
    {cmd:nowarn} specifies that {cmd:collect} not show the notes.

{pmore}
    These options override the {cmd:collect_warn} setting; see
    {helpb set collect_warn:[TABLES] set collect_warn}.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect create nointeraction}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect create interaction}{p_end}
{phang2}{cmd:. collect get: regress mpg price i.foreign##c.trunk}{p_end}

{pstd}Combine results from two collections into a new collection and
make it the current collection{p_end}
{phang2}{cmd:. collect combine tworegs = nointeraction interaction}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:combine} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of new collection{p_end}
{synopt :{cmd:s(collections)}}list of combined collections{p_end}
{p2colreset}{...}
