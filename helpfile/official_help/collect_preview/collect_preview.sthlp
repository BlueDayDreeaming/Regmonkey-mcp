{smcl}
{* *! version 1.0.0  10apr2021}{...}
{vieweralsosee "[TABLES] collect preview" "mansection TABLES collectpreview"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Tables Builder" "help tables builder"}{...}
{viewerjumpto "Syntax" "collect_preview##syntax"}{...}
{viewerjumpto "Description" "collect_preview##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_preview##linkspdf"}{...}
{viewerjumpto "Options" "collect_preview##options"}{...}
{viewerjumpto "Example" "collect_preview##example"}{...}
{viewerjumpto "Stored results" "collect_preview##results"}{...}
{p2colset 1 29 31 2}{...}
{p2col:{bf:[TABLES] collect preview} {hline 2}}Preview the table in a
collection{p_end}
{p2col:}({mansection TABLES collectpreview:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect preview}
[{cmd:,} {opt name(cname)} {cmd:noblank}]


{phang}
where {it:cname} is the name of an existing collection.


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:preview} displays a preview of a table in a collection
based on the specified layout, labels, and styles.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectpreview:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies the collection for which a preview
should be displayed.  By default, the preview is for a table in the 
current collection.

{phang}
{opt noblank} prevents {cmd:collect} {cmd:preview} from putting a blank line
before its output. By default, {cmd:collect} {cmd:preview} will insert a 
blank line before its output. 


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. quietly: collect _r_b: regress bpsystol bmi}{p_end}
{phang2}{cmd:. quietly: collect _r_b: regress bpsystol bmi age}{p_end}
{phang2}{cmd:. collect layout (colname) (cmdset#result)}{p_end}
{phang2}{cmd:. collect label values cmdset 1 "Model 1" 2 "Model 2"}{p_end}

{pstd}Preview table after labeling the levels of {cmd:cmdset}, which
identify the regression models{p_end}
{phang2}{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:preview} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(rows)}}rows specification{p_end}
{synopt:{cmd:s(columns)}}columns specification{p_end}
{synopt:{cmd:s(tables)}}tables specification{p_end}
{synopt:{cmd:s(k_tables)}}number of tables{p_end}
{synopt:{cmd:s(table}{it:#}{cmd:)}}layout for the {it:#}th table{p_end}
{p2colreset}{...}
