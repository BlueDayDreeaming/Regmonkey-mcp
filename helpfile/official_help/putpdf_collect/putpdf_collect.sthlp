{smcl}
{* *! version 1.0.3  16mar2022}{...}
{vieweralsosee "[RPT] putpdf collect" "mansection RPT putpdfcollect"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[RPT] putpdf intro" "help putpdf intro"}{...}
{vieweralsosee "[RPT] putpdf begin" "help putpdf begin"}{...}
{vieweralsosee "[RPT] putpdf pagebreak" "help putpdf pagebreak"}{...}
{vieweralsosee "[RPT] putpdf paragraph" "help putpdf paragraph"}{...}
{vieweralsosee "[RPT] putpdf table" "help putpdf table"}{...}
{vieweralsosee "[R] etable" "help etable"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{vieweralsosee "[TABLES] collect style putpdf" "mansection TABLES collect style putpdf"}{...}
{viewerjumpto "Syntax" "putpdf collect##syntax"}{...}
{viewerjumpto "Description" "putpdf collect##description"}{...}
{viewerjumpto "Links to PDF documentation" "putpdf collect##linkspdf"}{...}
{viewerjumpto "Options" "putpdf collect##options"}{...}
{viewerjumpto "Examples" "putpdf collect##examples"}{...}
{viewerjumpto "Stored results" "putpdf collect##results"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[RPT] putpdf collect} {hline 2}}Add a table from a collection to a PDF file{p_end}
{p2col:}({mansection RPT putpdfcollect:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:putpdf collect} [{cmd:,} {it:options}]

{synoptset 30}{...}
{synopthdr}
{synoptline}
{synopt:{opt name(cname)}}use collection {it:cname}{p_end}
{synopt:{opt mem:table}}keep table in memory rather than add it to document{p_end}
{synopt:{cmd:noisily}}show the {cmd:putpdf} commands used to export to the
PDF file{p_end}
{synopt:{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the
{cmd:putpdf} commands used for exporting to the named do-file{p_end}
{synopt:{opt tablename(tablename)}}specify a name for the table{p_end}
{synoptline}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
{cmd:putpdf} {cmd:collect} allows you to export a customized table from
a collection to a table in the active PDF file.  A collection contains a
set of results that have been collected from one or more Stata commands using
the {cmd:collect:} prefix or the {cmd:collect get} command.  With the suite of
{cmd:collect} commands, you can specify the layout and style of your table and
customize the table.

{pstd}
Unlike {cmd:putpdf} {cmd:table}, which allows you to create tables and modify
them as needed, {cmd:putpdf} {cmd:collect} is designed for exporting a table
that you have already finalized using the {cmd:collect} suite of commands.  To
learn more about creating customized tables, see
{mansection TABLES Intro:{bf:[TABLES] Intro}}.

{pstd}
{cmd:putpdf collect} also allows you to include tables created by {cmd:table}
and {cmd:etable} in your report.  The {cmd:table} command is a powerful
command for producing tabulations, tables of summary statistics, tables of
regression results, and more.  The {cmd:etable} command creates tables with
the active estimation results, results from {cmd:margins}, and results stored
with {cmd:estimates store}.  {cmd:table} and {cmd:etable} are unique in that
they automatically creates a collection.  Their results can be further styled
using the {cmd:collect} commands, or they can be included in your report as is
with {cmd:putpdf collect}.  See {manhelp table_intro R:table intro} and
{manhelp etable R} for more information on these commands.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection RPT putpdfcollectQuickstart:Quick start}

        {mansection RPT putpdfcollectRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt name(cname)} specifies a collection {it:cname} from which to export the
customized table.  By default, the customized table is taken from the current
collection.

{phang}
{opt memtable} specifies that the table be created and held in memory instead
of being added to the active document. By default, the table is added to the
document. This option is useful if the table is intended to be added to a cell
of another table or to be used multiple times later.

{phang}
{opt noisily} specifies that {cmd:putpdf} {cmd:collect} show the {cmd:putpdf}
commands used to export to the PDF file.

{phang}
{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)} specifies that
{cmd:putpdf} {cmd:collect} save to {it:filename} the {cmd:putpdf} commands
used to export to the PDF file.  If {it:filename} already exists, it
can be overwritten by specifying {cmd:replace}.  If {it:filename} is specified
without an extension, {cmd:.do} is assumed.

{phang}
{opt tablename(tablename)} specifies a name for the table.  By naming the
table, you can make further edits with {cmd:putpdf} {cmd:table}.  The name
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
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. logistic highbp i.sex i.race i.agegrp}{p_end}

{pstd}Collect the results stored in {cmd: r()} by {cmd:margins}{p_end}
{phang2}{cmd:. collect: margins sex race agegrp}{p_end}

{pstd}
Arrange the items in the collection, with variable names on the rows and
statistics (expected probabilities and CIs) on the columns{p_end}
        {cmd:. collect layout (colname) (result[_r_b _r_ci])}

{pstd}
Modify the label for the expected probabilities{p_end}
        {cmd:. collect label levels result _r_b "Prob.", modify}

{pstd}
Add a title to the table that will be exported and set the table width to 80% of
the default table width{p_end}
{phang2}{cmd:. collect style putpdf, title("Probability of having high blood pressure") width(80%)}

{pstd}
Create the {cmd:.pdf} document in memory{p_end}
        {cmd:. putpdf begin}

{pstd}
Export a table with items from the collection and save the document to disk{p_end}
	{cmd:. putpdf collect}
        {cmd:. putpdf save example.pdf}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:putpdf collect} stores the following in {cmd:s()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{synopt :{cmd:s(dofile)}}name of the new do-file{p_end}
{p2colreset}{...}
