{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect use" "dialog collect_use"}{...}
{vieweralsosee "[TABLES] collect use" "mansection TABLES collectuse"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect save" "help collect save"}{...}
{viewerjumpto "Syntax" "collect_use##syntax"}{...}
{viewerjumpto "Menu" "collect_use##menu"}{...}
{viewerjumpto "Description" "collect_use##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_use##linkspdf"}{...}
{viewerjumpto "Options" "collect_use##options"}{...}
{viewerjumpto "Example" "collect_use##example"}{...}
{viewerjumpto "Stored results" "collect_use##results"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[TABLES] collect use} {hline 2}}Use a collection from disk{p_end}
{p2col:}({mansection TABLES collectuse:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Load a new collection from a file, using the collection name in the file

{p 8 16 2}
{cmd:collect use}
{it:{help filename}}
[{cmd:,} {it:options}]


{pstd}
Load a new collection from a file, using a specified collection name

{p 8 16 2}
{cmd:collect use}
{it:newcname}
{it:{help filename}}
[{cmd:,} {it:options}]


{phang}
where {it:newcname} is the new name to be assigned to the collection.

{pstd}
If {it:{help filename}} is specified without an extension, {cmd:.stjson} is
assumed.  If {it:filename} contains embedded spaces, enclose it in double
quotes.

{synoptset 15}{...}
{synopthdr}
{synoptline}
{synopt :{opt replace}}overwrite existing collection{p_end}
{synopt :[{cmd:no}]{opt warn}}display or suppress notes about tags that are
not recognized; default is to display{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Use collection}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:use} loads a collection into memory from a saved file, 
making it the current collection. The collection name in the file is used 
for the collection in memory unless a new collection name is assigned.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectuseQuickstart:Quick start}

        {mansection TABLES collectuseRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{cmd:replace} permits {cmd:collect} {cmd:use} to overwrite an existing
collection in memory. Whether you load a collection using the collection name
in the file or specify a new collection name, {cmd:replace} is required if
that collection already exists and is not empty.

{phang}
{cmd:warn} and {cmd:nowarn} control the display of notes when {cmd:collect}
encounters a tag it does not recognize. 

{pmore}
{cmd:warn}, the default, specifies that {cmd:collect} show the notes.

{pmore}
{cmd:nowarn} specifies that {cmd:collect} not show the notes. 

{pmore}
These options override the default behavior controlled by 
{cmd:set} {cmd:collect_warn}; see
{manhelp set_collect_warn TABLES:set collect_warn}.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. collect create means1}{p_end}
{phang2}{cmd:. webuse cattaneo2}{p_end}
{phang2}{cmd:. collect: mean lbweight bweight mbsmoke mage}{p_end}
{phang2}{cmd:. collect save}{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. collect create means2}{p_end}
{phang2}{cmd:. webuse lbw, clear}{p_end}
{phang2}{cmd:. collect: mean low bwt smoke age}{p_end}

{pstd}Load the collection from {cmd:means1.stjson}{p_end}
{phang2}{cmd:. collect use means1}{p_end}
{phang2}{cmd:. collect dir}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:use} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(current)}}name of current collection{p_end}
{synopt :{cmd:s(filename)}}name of the file used{p_end}
{2colreset}{...}
