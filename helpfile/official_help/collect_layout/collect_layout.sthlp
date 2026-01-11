{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect layout" "stata tablesbuilder"}{...}
{vieweralsosee "[TABLES] collect layout" "mansection TABLES collectlayout"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect get" "help collect get"}{...}
{vieweralsosee "[TABLES] collect preview" "help collect preview"}{...}
{vieweralsosee "[TABLES] collect style save" "help collect style save"}{...}
{vieweralsosee "[TABLES] collect style use" "help collect style use"}{...}
{viewerjumpto "Syntax" "collect_layout##syntax"}{...}
{viewerjumpto "Menu" "collect_layout##menu"}{...}
{viewerjumpto "Description" "collect_layout##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_layout##linkspdf"}{...}
{viewerjumpto "Options" "collect_layout##options"}{...}
{viewerjumpto "Examples" "collect_layout##examples"}{...}
{viewerjumpto "Stored results" "collect_layout##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[TABLES] collect layout} {hline 2}}Specify table layout for the
current collection{p_end}
{p2col:}({mansection TABLES collectlayout:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Basic syntax for specifying the table layout

        Single column layout with specified rows

            {cmd:collect layout} {cmd:(}{it:rows}{cmd:)}

        Single row layout with specified columns

            {cmd:collect layout ()} {cmd:(}{it:cols}{cmd:)}

        Single table layout with specified rows and columns

            {cmd:collect layout} {cmd:(}{it:rows}{cmd:)} {cmd:(}{it:cols}{cmd:)}

        Multiple tables layout with specified rows and columns

            {cmd:collect layout} {cmd:(}{it:rows}{cmd:)} {cmd:(}{it:cols}{cmd:)} {cmd:(}{it:tabs}{cmd:)}


{pstd}
Full syntax for specifying the table layout

{p 8 16 2}
{cmd:collect layout} {cmd:(}[{it:rows}]{cmd:)}
[{cmd:(}[{it:cols}]{cmd:)} [{cmd:(}{it:tabs}{cmd:)}]]
[{cmd:,} {cmd:warn} | {cmd:nowarn}]


{pstd}
Report the current layout

        {cmd:collect layout}


{pstd}
Clear the layout information

        {cmd:collect layout, clear}


{pstd}
{it:rows}, {it:cols}, and {it:tabs} are each composed of a {it:taglist} 
that selects dimensions and possibly levels within a dimension.
Within the {it:taglist}, if tags are joined by {cmd:#}, their levels
are interacted to identify rows, columns, or separate tables; if 
tags are separated by a space, their levels are appended to identify
rows, columns or separate tables.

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

                {it:dimension}{cmd:[}{it:levels}{cmd:]}

{pmore2}
{it:dimension} is a dimension in the collection.

{pmore2}
{it:levels} are levels of the corresponding dimension.

{pmore2}
Distinguish between {cmd:[]}, which are to be typed, and
[], which indicate optional arguments.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:layout} builds a table from the current collection.
With {cmd:collect} {cmd:layout}, you specify which of the values that 
were collected from other Stata commands are to appear in the table, 
and you specify how the table is to be arranged. 

{pstd}
The values in a collection are categorized into dimensions.  These 
dimensions may represent types of statistics and covariate names.  
To specify a table layout, you specify which of these dimensions 
go on the rows and which of these dimensions go on the columns
of your table.

{pstd}
As you specify the table layout, you can also determine which 
levels of a dimension are to be included in the table.  For instance, 
if a collection includes three types of statistics -- means, 
standard deviations, and frequencies -- you may specify that 
only means are to appear in the table. 

{pstd}
Table layouts can go beyond a single table with rows and columns.  
You can also specify dimensions that identify multiple
tables.

{pstd}
{cmd:collect} {cmd:layout}, typed without arguments, reports the 
current layout. 


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectlayoutQuickstart:Quick start}

        {mansection TABLES collectlayoutRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{cmd:clear} resets the collection's layout information.

{phang}
{cmd:warn} and {cmd:nowarn} control the display of notes when {cmd:collect}
encounters a tag it does not recognize.

{pmore}
{cmd:warn}, the default, specifies that {cmd:collect} display notes when
it encounters a tag it does not recognize.

{pmore}
{cmd:nowarn} specifies that {cmd:collect} not show the notes.

{phang}
These options override the {cmd:collect_warn} setting;
see {helpb set collect_warn:[TABLES] set collect_warn}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect: regress bpsystol age weight}{p_end}
{phang2}{cmd:. collect: regress bpsystol age weight c.age#c.weight}{p_end}
{phang2}{cmd:. collect dims}{p_end}

{pstd}Lay out a table for each regression with covariates names on the rows
and coefficients, standard errors, and 95% confidence intervals on the columns
{p_end}
{phang2}{cmd:. collect layout (colname) (result[_r_b _r_se _r_ci]) (cmdset)}

{pstd}Lay out a table with results from both regressions with coefficients,
standard errors, and 95% confidence intervals on the columns{p_end}
{phang2}{cmd:. collect layout (colname) (cmdset#result[_r_b _r_se _r_ci])}

{pstd}Setup{p_end}
{phang2}{cmd:. collect create corr}{p_end}
{phang2}{cmd:. collect r(C): pwcorr bpsystol weight bmi}{p_end}

{pstd}Lay out a table with pairwise correlation coefficients{p_end}
{phang2}{cmd:. collect layout (rowname) (colname)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:layout} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(rows)}}rows specification{p_end}
{synopt :{cmd:s(columns)}}columns specification{p_end}
{synopt :{cmd:s(tables)}}tables specification{p_end}
{synopt :{cmd:s(k_tables)}}number of tables{p_end}
{synopt :{cmd:s(table}{it:#}{cmd:)}}layout for the {it:#}th table{p_end}
{p2colreset}{...}
