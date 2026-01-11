{smcl}
{* *! version 1.0.0  10apr2021}{...}
{vieweralsosee "[TABLES] collect style clear" "mansection TABLES collectstyleclear"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect collect style use" "help collect style use"}{...}
{viewerjumpto "Syntax" "collect_style_clear##syntax"}{...}
{viewerjumpto "Description" "collect_style_clear##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_clear##linkspdf"}{...}
{viewerjumpto "Example" "collect_style_clear##example"}{...}
{viewerjumpto "Stored results" "collect_style_clear##results"}{...}
{p2colset 1 33 35 2}{...}
{p2col:{bf:[TABLES] collect style clear} {hline 2}}Clear all collection styles{p_end}
{p2col:}({mansection TABLES collectstyleclear:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style clear}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:clear} clears all collection styles defined in
the current (active) collection, including the default style, and specifies 
that {cmd:collect} use an empty style.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleclearRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect: regress bpsystol age weight}{p_end}
{phang2}
{cmd:. collect: regress bpsystol age weight c.age#c.weight}{p_end}
{phang2}
{cmd:. collect: logit diabetes age weight c.age#c.weight i.region}{p_end}
{phang2}
{cmd:. collect style autolevels result _r_b _r_ci}{p_end}
{phang2}
{cmd:. collect style cell result[_r_ci], cidelimiter(,)}{p_end}
{phang2}
{cmd:. collect style cell result[_r_b _r_ci], nformat(%8.3f)}{p_end}
{phang2}
{cmd:. collect layout (colname) (cmdset#result)}

{pstd}
Clear all collection styles and preview the table{p_end}
{phang2}
{cmd:. collect style clear}{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:clear} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
