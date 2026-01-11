{smcl}
{* *! version 1.0.0  15nov2021}{...}
{viewerdialog "collect notes" "dialog collect_notes"}{...}
{vieweralsosee "[TABLES] collect notes" "mansection TABLES collectnotes"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style notes" "help collect style notes"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{vieweralsosee "[TABLES] collect stars" "help collect stars"}{...}
{viewerjumpto "Syntax" "collect_notes##syntax"}{...}
{viewerjumpto "Menu" "collect_notes##menu"}{...}
{viewerjumpto "Description" "collect_notes##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_notes##linkspdf"}{...}
{viewerjumpto "Options" "collect_notes##options"}{...}
{viewerjumpto "Examples" "collect_notes##examples"}{...}
{viewerjumpto "Stored results" "collect_notes##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[TABLES] collect notes} {hline 2}}Add table notes in a collection{p_end}
{p2col:}({mansection TABLES collectnotes:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Add a table note at the end of the list of notes

{p 8 16 2}
{cmd:collect notes} {cmd:"}{it:string}{cmd:"}
[{cmd:,} {it:options}]


{pstd}
Add, replace, or remove a table note in a specified position

{p 8 16 2}
{cmd:collect notes} {it:#}{cmd::} [{cmd:"}{it:string}{cmd:"}]
[{cmd:,} {it:options}]


{pstd}
Remove all table notes

{p 8 16 2}
{cmd:collect notes,} {cmd:clear} [{opt name(cname)}]


{phang}
The table note is added to the end of the list of notes unless {it:#}{cmd::}
is specified.

{phang}
When {it:#} is {cmd:0}, the note is added to the beginning of the list of
notes.

{marker optstable}{...}
{synoptset 20}{...}
{synopthdr}
{synoptline}
{synopt :{opt name(cname)}}specify custom table note for collection {it:cname}{p_end}
{synopt :{opt clear}}remove custom table note{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections >}
      {bf:Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:notes} manages the creation of table notes
in a collection.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectnotesQuickstart:Quick start}

        {mansection TABLES collectnotesRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies the collection to which the
table note is added or removed.
By default, the change is applied to the current collection.

{phang}
{opt clear} removes all notes or the note in the specified position.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect: regress bpsystol weight i.agegrp}{p_end}
{phang2}{cmd:. collect style showbase off}{p_end}
{phang2}{cmd:. collect layout (colname) (result[_r_b _r_se])}{p_end}

{pstd}Add a table note with the source of the data, and then preview the table{p_end}
{phang2}{cmd:. collect notes 1: "Source: NHANES II"}{p_end}
{phang2}{cmd:. collect preview}{p_end}

{pstd}Add a second table note, and then preview the table{p_end}
{phang2}{cmd:. collect notes 2: "The reference category is individuals in the 20-29 age group."}{p_end}
{phang2}{cmd:. collect preview}{p_end}

{pstd}Remove the second note, and then preview the table{p_end}
{phang2}{cmd:. collect notes 2:, clear}{p_end}
{phang2}{cmd:. collect preview}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:notes} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
