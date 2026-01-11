{smcl}
{* *! version 1.0.2  23feb2023}{...}
{viewerdialog "collect composite" "dialog collect_composite"}{...}
{vieweralsosee "[TABLES] collect composite" "mansection TABLES collectcomposite"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect label" "help collect label"}{...}
{vieweralsosee "[TABLES] collect levelsof" "help collect levelsof"}{...}
{vieweralsosee "[TABLES] collect style cell" "help collect style cell"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[RPT] putdocx collect" "help putdocx collect"}{...}
{vieweralsosee "[RPT] putexcel" "help putexcel"}{...}
{vieweralsosee "[RPT] putpdf collect" "help putpdf collect"}{...}
{viewerjumpto "Syntax" "collect_composite##syntax"}{...}
{viewerjumpto "Menu" "collect_composite##menu"}{...}
{viewerjumpto "Description" "collect_composite##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_composite##linkspdf"}{...}
{viewerjumpto "Options" "collect_composite##options"}{...}
{viewerjumpto "Example" "collect_composite##example"}{...}
{p2colset 1 31 33 2}{...}
{p2col:{bf:[TABLES] collect composite} {hline 2}}Manage composite results in a 
collection{p_end}
{p2col:}({mansection TABLES collectcomposite:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Define a composite result

{p 8 16 2}
{cmd:collect} {cmd:composite} {cmd:define}
{it:composite} {cmd:=} {it:elements}
[{cmd:,} {it:options}]


{pstd}
Drop a composite result

{p 8 16 2}
{cmd:collect} {cmd:composite} {cmd:drop} {it:composite}
[{cmd:,} {opt name(cname)}]


{phang}
{it:composite} is the name for a composite result.

{phang}
{it:elements} are levels in the {cmd:result} dimension and previously 
defined composite results.

{marker optstable}{...}
{synoptset 20}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}add composite result definition to collection {it:cname}{p_end}
{synopt :{opt delimiter(char)}}use character as delimiter between {it:elements}{p_end}
{synopt :[{cmd:no}]{cmd:trim}}preserve or trim extra spaces from numeric formats{p_end}
{synopt :[{cmd:no}]{cmd:override}}preserve or override trim property of elements{p_end}
{synopt :{cmd:replace}}overwrite {it:composite} if it already exists{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:composite} manages the creation and removal of composite
results in a collection.  A composite result is composed from a list of levels
in dimension {cmd:result}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectcompositeQuickstart:Quick start}

        {mansection TABLES collectcompositeRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies the collection to add or remove the composite
result.  By default, changes are applied to the current collection.

{phang}
{opt delimiter(char)} changes the delimiter between elements.  The default is
{cmd:delimiter(" ")}.

{phang}
{opt notrim} and {opt trim} control the handling of extra spaces caused by
numeric formats applied to the elements.  {cmd:notrim}, the default, preserves
the extra spaces; {cmd:trim} removes the extra spaces.

{pmore}
Note that the {cmd:trim} and {cmd:notrim} options do not apply to results
{cmd:_r_ci} and {cmd:_r_cri}.

{phang}
{opt nooverride} and {opt override} control handling of the trim property when
an element is a composite result.  {cmd:nooverride}, the default, does not
change the trim property of elements; {cmd:override} applies the specified trim
property to all elements.

{phang}
{opt replace} permits {cmd:collect} {cmd:composite} {cmd:define} to
overwrite the definition of an existing composite result.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2l}{p_end}
{phang2}{cmd:. quietly: table () (command),} 
  {cmd:command(ttest bpsystol, by(sex))}
  {cmd:command(ttest tcresult, by(sex))}
  {cmd:command(ttest tgresult, by(sex))}{p_end}
{phang2}{cmd:. collect label levels command  1 "Systolic BP"}
  {cmd:2 "Cholesterol (mg/dL)" 3 "Triglycerides (mg/dL)", modify}{p_end}

{pstd}Create composite results from the means and standard deviations for
males and females, using a plus-minus sign as the delimiter. Also, remove
the extra spaces resulting from the numeric formats{p_end}
{phang2}{cmd:. collect composite define msd1 = mu_1 sd_1, delimiter(±) trim}
{p_end}
{phang2}{cmd:. collect composite define msd2 = mu_2 sd_2, delimiter(±) trim}
{p_end}

{pstd}Label the results as {cmd:Males} and {cmd:Females}{p_end}
{phang2}{cmd:. collect label levels result msd1 "Males" msd2 "Females"}{p_end}

{pstd}Lay out the table using the composite results {cmd:mds1} and {cmd:mds2}
{p_end}
{phang2}{cmd:. collect layout (command) (result[msd1 msd2 p])}{p_end}
