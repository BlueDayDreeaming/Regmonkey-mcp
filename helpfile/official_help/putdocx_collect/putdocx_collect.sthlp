{smcl}
{* *! version 1.0.2  14nov2021}{...}
{vieweralsosee "[RPT] putdocx collect" "mansection RPT putdocxcollect"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[RPT] putdocx intro" "help putdocx intro"}{...}
{vieweralsosee "[RPT] putdocx begin" "help putdocx begin"}{...}
{vieweralsosee "[RPT] putdocx pagebreak" "help putdocx pagebreak"}{...}
{vieweralsosee "[RPT] putdocx paragraph" "help putdocx paragraph"}{...}
{vieweralsosee "[RPT] putdocx table" "help putdocx table"}{...}
{vieweralsosee "[R] etable" "help etable"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{vieweralsosee "[TABLES] collect layout" "mansection TABLES collect layout"}{...}
{vieweralsosee "[TABLES] collect style putdocx" "mansection TABLES collect style putdocx"}{...}
{viewerjumpto "Syntax" "putdocx collect##syntax"}{...}
{viewerjumpto "Description" "putdocx collect##description"}{...}
{viewerjumpto "Links to PDF documentation" "putdocx collect##linkspdf"}{...}
{viewerjumpto "Options" "putdocx collect##options"}{...}
{viewerjumpto "Examples" "putdocx collect##examples"}{...}
{viewerjumpto "Stored results" "putdocx collect##results"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[RPT] putdocx collect} {hline 2}}Add a table from a collection to an Office Open XML (.docx) file{p_end}
{p2col:}({mansection RPT putdocxcollect:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:putdocx} {cmd:collect} [{cmd:,} {it:options}]

{synoptset 30}{...}
{synopthdr}
{synoptline}
{synopt:{opt name(cname)}}use collection {it:cname}{p_end}
{synopt:{opt mem:table}}keep table in memory rather than add it to
document{p_end}
{synopt:{cmd:noisily}}show the {cmd:putdocx} commands used to export to the
{cmd:.docx} file{p_end}
{synopt:{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the
{cmd:putdocx} commands used for exporting to the named do-file{p_end}
{synopt:{opt tablename(tablename)}}specify a name for the table{p_end}
{synoptline}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
{cmd:putdocx} {cmd:collect} allows you to export a customized table from 
a collection to a table in the active {cmd:.docx} file.  A collection
contains a set of results that have been collected from one or more Stata
commands using the {cmd:collect:} prefix or the {cmd:collect get} command.
With the suite of {cmd:collect} commands, you can specify the layout and style
of your table and customize the table.

{pstd}
Unlike {cmd:putdocx} {cmd:table}, which allows you to create tables and modify
them as needed, {cmd:putdocx} {cmd:collect} is designed for exporting a table
that you have already customized using the {cmd:collect} suite of commands.
To learn more about creating customized tables, see
{mansection TABLES Intro:{bf:[TABLES] Intro}}.

{pstd}
{cmd:putdocx collect} also allows you to include tables created by {cmd:table}
and {cmd:etable} in your report.  The {cmd:table} command is a powerful
command for producing tabulations, tables of summary statistics, tables of
regression results, and more.   The {cmd:etable} command creates tables with
the active estimation results, results from {cmd:margins}, and results stored
with {cmd:estimates store}.  {cmd:table} and {cmd:etable} are unique in that
they automatically create a collection.  Their results can be further styled
using the {cmd:collect} commands, or they can be included in your report as is
with {cmd:putdocx collect}.  See {manhelp table_intro R:table intro} and
{manhelp etable R} for more information on these commands.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection RPT putdocxcollectQuickstart:Quick start}

        {mansection RPT putdocxcollectRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)}  specifies a collection {it:cname} from which to export the
customized table.  By default, the customized table is taken from the current
collection.

{phang}
{cmd:memtable} specifies that the table be created and held in memory instead
of being added to the active document. By default, the table is added to the
document. This option is useful if the table is intended to be added to a cell
of another table or to be used multiple times later.

{phang}
{opt noisily} specifies that {cmd:putdocx} {cmd:collect} show the {cmd:putdocx}
commands used to export to the {cmd:.docx} file.

{phang}
{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)} specifies that
{cmd:putdocx} {cmd:collect} save to {it:filename} the {cmd:putdocx} commands
used to export to the {cmd:.docx} file.  If {it:filename} already exists, it
can be overwritten by specifying {cmd:replace}.  If {it:filename} is specified
without an extension, {cmd:.do} is assumed.

{phang}
{opt tablename(tablename)} specifies a name for the table.  By naming the
table, you can make further edits with {cmd:putdocx} {cmd:table}.  The name
must be a valid name according to Stata's naming conventions; see
{findalias frnames}.

{pmore}
If the current collection contains multiple tables, the table names will
contain the prefix {it:tablename} and an integer as the suffix.  For example,
if you specify {cmd:tablename(myreg)} and the collection contains three
tables, the table names will be {cmd:myreg1}, {cmd:myreg2}, and {cmd:myreg3}.
Also, note that a name is a sequence of 1 to 32 letters, digits, and
underscores.  If you are exporting multiple tables, consider using a shorter
sequence to account for the integer suffix.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2l}{p_end}

{pstd}Display a table of the statistics and store them in a collection{p_end}
{phang2}{cmd:. table (var) (sex result), statistic(mean bpsystol bmi weight)}
   {cmd:statistic(sd bpsystol bmi weight) nformat(%7.2f) nototals}

{pstd}
Remove the header "Sex" and modify the label for the standard deviation{p_end} 
        {cmd:. collect style header sex, title(hide)}
        {cmd:. collect label levels result sd "SD", modify}

{pstd}
Create a {cmd:.docx} document in memory and export a table with items from the collection{p_end}
        {cmd:. putdocx begin}
        {cmd:. putdocx collect}

{pstd}
Save the document to disk{p_end}
        {cmd:. putdocx save health, replace}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:putdocx collect} stores the following in {cmd:s()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(dofile)}}name of the new do-file{p_end}
{p2colreset}{...}
