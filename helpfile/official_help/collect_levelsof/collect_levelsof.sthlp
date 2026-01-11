{smcl}
{* *! version 1.0.0  10apr2021}{...}
{vieweralsosee "[TABLES] collect levelsof" "mansection TABLES collectlevelsof"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect label" "help collect label"}{...}
{vieweralsosee "[TABLES] collect dims" "help collect dims"}{...}
{viewerjumpto "Syntax" "collect_levelsof##syntax"}{...}
{viewerjumpto "Description" "collect_levelsof##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_levelsof##linkspdf"}{...}
{viewerjumpto "Option" "collect_levelsof##option"}{...}
{viewerjumpto "Examples" "collect_levelsof##examples"}{...}
{viewerjumpto "Stored results" "collect_levelsof##results"}{...}
{p2colset 1 30 32 2}{...}
{p2col:{bf:[TABLES] collect levelsof} {hline 2}}List levels of a dimension{p_end}
{p2col:}({mansection TABLES collectlevelsof:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect} {opt levels:of} {it:dim}
[{cmd:,} {opt name(cname)}]


{phang}
where {it:dim} is a dimension in the collection  and {it:cname}
is the name of a collection.


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:levelsof} lists the levels of a dimension in a collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectlevelsofQuickstart:Quick start}

        {mansection TABLES collectlevelsofRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{opt name(cname)} specifies the collection for which dimension levels are
to be listed. If this option is not specified, the levels of the specified 
dimension will be listed for the current collection.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol bmi}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol bmi age}{p_end}

{pstd}List the levels of dimension {cmd:colname}, which identify the
 covariates{p_end}
{phang2}{cmd:. collect levelsof colname}

{pstd}List the levels of dimension {cmd:cmdset}, which
identify the commands from which results were collected{p_end}
{phang2}{cmd:. collect levelsof cmdset}

{pstd}List the levels of dimension {cmd:result}, which
identify the statistics consumed by the {cmd:collect} prefix{p_end}
{phang2}{cmd:. collect levelsof result}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:levelsof} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(dimname)}}specified dimension{p_end}
{synopt:{cmd:s(levels)}}list of levels for the specified dimension{p_end}
{p2colreset}{...}
