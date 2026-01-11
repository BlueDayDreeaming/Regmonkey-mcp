{smcl}
{* *! version 1.1.0  19jan2023}{...}
{viewerdialog "collect style header" "dialog collect_style_header"}{...}
{vieweralsosee "[TABLES] collect style header" "mansection TABLES collectstyleheader"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect label" "help collect label"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{vieweralsosee "[TABLES] collect style use" "help collect style use"}{...}
{viewerjumpto "Syntax" "collect_style_header##syntax"}{...}
{viewerjumpto "Menu" "collect_style_header##menu"}{...}
{viewerjumpto "Description" "collect_style_header##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_style_header##linkspdf"}{...}
{viewerjumpto "Options" "collect_style_header##options"}{...}
{viewerjumpto "Example" "collect_style_header##example"}{...}
{viewerjumpto "Stored results" "collect_style_header##results"}{...}
{p2colset 1 34 36 2}{...}
{p2col:{bf:[TABLES] collect style header} {hline 2}}Collection styles for hiding and showing header components{p_end}
{p2col:}({mansection TABLES collectstyleheader:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect style header}
[{it:dimlist}]
[{cmd:,} {it:options}]

{pstd}
{it:dimlist} is a dimension in a collection, a dimension and
its corresponding level or list of levels, or a combination of these:

{phang3}
{it:dimension}

{phang3}
{it:dimension}{cmd:[}{it:level}{cmd:]} 

{phang3}
{it:dimension}{cmd:[}{it:level1 level2} ... {cmd:]}

{synoptset 20}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}specify header styles for collection {it:cname}{p_end}
{synopt :{opt title(tstyle)}}specify dimension title header style{p_end}
{synopt :{opt level(lstyle)}}specify dimension level header style{p_end}

{synopt :{cmd:basestyle}}update basestyle properties{p_end}
{synoptline}
{pstd}
{cmd:basestyle} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:style} {cmd:header} edits the content of the table headers.
With this style, you can specify how the dimensions and levels are displayed
in row, column, and table headers.  For each dimension, the name of the
dimension, the label of the dimension, or nothing may be displayed.  Likewise,
for levels within a dimension, the label of that level, the value of the
level, or nothing may be displayed.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstyleheaderQuickstart:Quick start}

        {mansection TABLES collectstyleheaderRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies the collection to which header style properties
are to be applied.  By default, properties are applied to the current
collection.

{phang}
{opt title(tstyle)} specifies the dimension title header style to be used in
row, column, and table headers.  {it:tstyle} may be {cmd:label}, {cmd:name},
or {cmd:hide}.

{phang2} 
{cmd:label} specifies that {cmd:collect} use the dimension's label for
headers.  If a dimension does not have a label, then {cmd:collect} will use
the dimension's name.

{phang2}
{cmd:name} specifies that {cmd:collect} use the dimension's name for headers.

{phang2}
{cmd:hide} specifies that {cmd:collect} not show the dimension's label or name
in the headers.

{pmore}
The default is {cmd:title(hide)}.

{phang}
{opt level(lstyle)} specifies the dimension's level header style to be used in
row, column, and table headers.  {it:lstyle} may be {cmd:label}, {cmd:value},
or {cmd:hide}.

{phang2}
{cmd:label} specifies that {cmd:collect} use the level's value labels for
headers.  If a level does not have a label, then {cmd:collect} will use the
level's value.

{phang2}
{cmd:value} specifies that {cmd:collect} use the level's values for headers.

{phang2}
{cmd:hide} specifies that {cmd:collect} not show the level's labels or values
in the headers.

{pmore}
The default is {cmd:level(label)}.

{phang}
{cmd:basestyle} indicates that the header style edits be applied to the base
header style properties, instead of overriding the current style for the
headers.

{pmore}
Each header begins with baseline header style properties.  (You can view your
table with these baseline properties by first clearing out the collection
styles with {cmd:collect style clear}.)  The appearance of the headers is then
updated with any changes specified in the default style used by {cmd:collect}
and {cmd:table}.  Any {cmd:collect style header} command you issue will
override the current style for that header.  If you specify the
{cmd:basestyle} option, the style changes will instead apply to the baseline
style and they will not override any current header style edits targeted to
specific dimensions.

{pmore}
For example, suppose your current style displays values for levels of
dimensions.  You then decide to display the labels for the levels of the
dimension {cmd:result}, by typing {cmd:collect style header result,}
{cmd:level(label)}.  After you preview your table, you choose to hide the
values and labels for all other dimension levels.   You can type {cmd:collect}
{cmd:style header, level(hide) basestyle} to make this change while continuing
to display the labels for levels of the dimension {cmd:result}.


{marker example}{...}
{title:Example}

{pstd}
Setup{p_end}
{phang2}
{cmd:. collect clear}{p_end}
{phang2}
{cmd:. webuse nhanes2}{p_end}
{phang2}
{cmd:. collect _r_b: regress bpsystol bmi}{p_end}
{phang2}
{cmd:. collect _r_b: regress bpsystol bmi age}{p_end}
{phang2}
{cmd:. collect label values cmdset 1 "Model 1" 2 "Model 2"}{p_end}
{phang2}
{cmd:. collect label dim colname "Covariates", modify}{p_end}
{phang2}
{cmd:. collect layout (colname) (cmdset#result)}{p_end}

{pstd}
Hide the label for the coefficients, which are levels of the dimension result{p_end}
{phang2}
{cmd:. collect style header result, level(hide)}

{pstd}
Display the label for the dimension colname, and the values
for its levels, meaning the variable names instead of the variable labels{p_end}
{phang2}
{cmd:. collect style header colname, title(label) level(value)}

{pstd}
Preview the table{p_end}
{phang2}
{cmd:. collect preview}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:style} {cmd:header} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
