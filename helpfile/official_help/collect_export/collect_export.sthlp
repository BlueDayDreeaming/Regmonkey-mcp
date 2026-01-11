{smcl}
{* *! version 1.1.0  14jan2023}{...}
{viewerdialog "collect export" "dialog collect_export"}{...}
{vieweralsosee "[TABLES] collect export" "mansection TABLES collectexport"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style html" "help collect style html"}{...}
{vieweralsosee "[TABLES] collect style putdocx" "help collect style putdocx"}{...}
{vieweralsosee "[TABLES] collect style putpdf" "help collect style putpdf"}{...}
{vieweralsosee "[RPT] putdocx collect" "help putdocx collect"}{...}
{vieweralsosee "[RPT] putexcel" "help putexcel"}{...}
{vieweralsosee "[RPT] putpdf collect" "help putpdf collect"}{...}
{viewerjumpto "Syntax" "collect_export##syntax"}{...}
{viewerjumpto "Menu" "collect_export##menu"}{...}
{viewerjumpto "Description" "collect_export##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_export##linkspdf"}{...}
{viewerjumpto "Options" "collect_export##options"}{...}
{viewerjumpto "Examples" "collect_export##examples"}{...}
{viewerjumpto "Stored results" "collect_export##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[TABLES] collect export} {hline 2}}Export table from a
collection{p_end}
{p2col:}({mansection TABLES collectexport:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect export}
{it:filename}{cmd:.}{it:suffix}
[{cmd:,}
{it:export_options} {it:document_options}]


{synoptset 27}{...}
{synopthdr:export_options}
{synoptline}
{synopt :{opt name(cname)}}export collection {it:cname}{p_end}
{synopt :{opt as(fileformat)}}specify document type{p_end}
{synopt :{opt replace}}overwrite existing file{p_end}
{synoptline}

{pstd}
By default, {cmd:collect} {cmd:export} will try to determine the document type
from {it:suffix} using the following table:

    {it:suffix}     option              File type
{synoptline}
    {cmd:docx}      {cmd:as(docx)}      Microsoft Word
    {cmd:html}      {cmd:as(html)}      HTML 5 with CSS
    {cmd:pdf}       {cmd:as(pdf)}       PDF (Portable Document Format)
    {cmd:xlsx}      {cmd:as(xlsx)}      Microsoft Excel 2007/2010 or newer
    {cmd:xls}       {cmd:as(xls)}       Microsoft Excel 1997/2003
    {cmd:tex}       {cmd:as(latex)}     LaTeX
    {cmd:smcl}      {cmd:as(smcl)}      SMCL (Stata Markup and Control Language)
    {cmd:txt}       {cmd:as(txt)}       plain text
    {cmd:markdown}  {cmd:as(markdown)}  Markdown
    {cmd:md}        {cmd:as(markdown)}  Markdown
{synoptline}

{synopthdr:document_options}
{synoptline}
{synopt :{it:{help collect_export##docx_opttbl:docx_options}}}when exporting
to {cmd:.docx} files{p_end}
{synopt :{it:{help collect_export##html_opttbl:html_options}}}when exporting
to {cmd:.html} files{p_end}
{synopt :{it:{help collect_export##pdf_opttbl:pdf_options}}}when exporting to
{cmd:.pdf} files{p_end}
{synopt :{it:{help collect_export##excel_opttbl:excel_options}}}when
exporting to {cmd:.xls} and {cmd:.xlsx} files{p_end}
{synopt :{it:{help collect_export##tex_opttbl:tex_options}}}when exporting to {cmd:.tex} files{p_end}
{synopt :{it:{help collect_export##smcl_opttbl:smcl_option}}}when exporting to {cmd:.smcl} files{p_end}
{synopt :{it:{help collect_export##txt_opttbl:txt_option}}}when exporting to {cmd:.txt} files{p_end}
{synopt :{it:{help collect_export##md_opttbl:md_option}}}when exporting to
{cmd:.markdown} and {cmd:.md} files{p_end}
{synoptline}

{marker docx_opttbl}{...}
{synopthdr:docx_options}
{synoptline}
{synopt :{opt noi:sily}}show the {opt putdocx} commands used to export to the
{cmd:.docx} file{p_end}
{synopt :{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the
{cmd:putdocx} commands used for exporting to the named do-file{p_end}
{synoptline}

{marker html_opttbl}{...}
{synopthdr:html_options}
{synoptline}
{synopt :{opt prefix(prefix)}}use {it:prefix} to identify style classes{p_end}
{synopt :{opt cssfile(cssfile)}}define the styles in {it:cssfile} instead of
{it:filename}{p_end}
{synopt :{opt tableonly}}export only the table to the specified file{p_end}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}

{marker pdf_opttbl}{...}
{synopthdr:pdf_options}
{synoptline}
{synopt :{opt noi:sily}}show the {cmd:putpdf} commands used to export to the
PDF file{p_end}
{synopt :{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the
{cmd:putpdf} commands used for exporting to the named do-file{p_end}
{synoptline}

{marker excel_opttbl}{...}
{synopthdr:excel_options}
{synoptline}
{synopt :{opt noi:sily}}show the {cmd:putexcel} commands used to export to the
Excel file{p_end}
{synopt :{cmd:dofile(}{it:{help filename}}[{cmd:,} {cmd:replace}]{cmd:)}}save
the {cmd:putexcel} commands used for exporting to the named do-file{p_end}
{synopt :{opt cell(cell)}}specify the Excel upper-left cell as the starting
position to export the table; the default is {cmd:cell(A1)}{p_end}
{synopt :{opt modify}}modify Excel file{p_end}
{synopt :{cmd:sheet(}{it:sheetname}[{cmd:,} {cmd:replace}]{cmd:)}}specify the
worksheet to use; the default sheet name is {cmd:Sheet1}{p_end}
{synopt :{opt noopen}}do not open Excel file in memory{p_end}
{synoptline}
{p 4 6 2}
{opt noopen} does not appear in the dialog box.

{marker tex_opttbl}{...}
{synopthdr:tex_options}
{synoptline}
{synopt :{cmd:tableonly}}export only the table to the specified file{p_end}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}

{marker smcl_opttbl}{...}
{synopthdr:smcl_option}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}

{marker txt_opttbl}{...}
{synopthdr:txt_option}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}

{marker md_opttbl}{...}
{synopthdr:md_option}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:export} exports a table from a collection to a specified
document type.

{pstd}
You can also include a table in a report created by {cmd:putdocx},
{cmd:putpdf}, or {cmd:putexcel}; see
{manhelp putdocx_collect RPT:putdocx collect},
{manhelp putpdf_collect RPT:putpdf collect}, and
{manhelp putexcel RPT}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectexportQuickstart:Quick start}

        {mansection TABLES collectexportRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{pstd}
Options are presented under the following headings:

        {help collect_export##export_options:{it:export_options}}
        {help collect_export##docx_options:{it:docx_options}}
        {help collect_export##html_options:{it:html_options}}
        {help collect_export##pdf_options:{it:pdf_options}}
        {help collect_export##excel_options:{it:excel_options}}
        {help collect_export##tex_options:{it:tex_options}}
        {help collect_export##smcl_option:{it:smcl_option}}
        {help collect_export##txt_option:{it:txt_option}}
        {help collect_export##md_option:{it:md_option}}


{marker export_options}{...}
{title:export_options}

{phang}
{opt name(cname)} specifies a collection to export instead of the current
collection.

{phang}
{opt as(fileformat)} specifies the file format to which the collection is to
be exported.  This option is rarely specified because, by default,
{cmd:collect} {cmd:export} determines the format from the suffix of the file
being created.

{phang}
{cmd:replace} permits {cmd:collect} {cmd:export} to overwrite an existing
file.


{marker docx_options}{...}
{title:docx_options}

{phang}
{cmd:noisily} specifies that {cmd:collect} {cmd:export} show the {cmd:putdocx}
commands used to export to the {cmd:.docx} file.

{phang}
{cmd:dofile(}{it:{help filename}}[{cmd:,} {cmd:replace}]{cmd:)} specifies that
{cmd:collect} {cmd:export} save to {it:filename} the {cmd:putdocx} commands
used to export to the {cmd:.docx} file.  If {it:filename} already exists, it
can be overwritten by specifying {cmd:replace}.  If {it:filename} is specified
without an extension, {cmd:.do} is assumed.


{marker html_options}{...}
{title:html_options}

{phang}
{opt prefix(prefix)} specifies that {cmd:collect} {cmd:export} use {it:prefix}
to identify style classes for the exported HTML table.

{phang}
{opt cssfile(cssfile)} specifies that {cmd:collect} {cmd:export} define the
styles in {it:cssfile} instead of {it:filename}.

{phang}
{cmd:tableonly} specifies that only the table be exported to the specified
file. With this option, the produced file may be included in other HTML
documents.  By default, {cmd:collect} {cmd:export} produces a complete HTML
document.

{pmore}
If option {cmd:cssfile()} is not specified, a CSS filename is constructed from
{it:filename}, with the extension replaced with {cmd:.css}.

{phang}
{cmd:append} specifies that {cmd:collect export} append the table to an
existing file.

{pmore}
This option implies option {cmd:tableonly}.

{pmore}
If the target CSS file already exists, {cmd:collect export} will
also append to it.


{marker pdf_options}{...}
{title:pdf_options}

{phang}
{cmd:noisily} specifies that {cmd:collect} {cmd:export} show the {cmd:putpdf}
commands used to export to the PDF file.

{phang}
{cmd:dofile(}{it:{help filename}}[{cmd:,} {cmd:replace}]{cmd:)} specifies that
{cmd:collect} {cmd:export} save to {it:filename} the {cmd:putpdf} commands
used to export to the PDF file.  If {it:filename} already exists, it
can be overwritten by specifying {cmd:replace}. If {it:filename} is specified
without an extension, {cmd:.do} is assumed.


{marker excel_options}{...}
{title:excel_options}

{phang}
{cmd:noisily} specifies that {cmd:collect} {cmd:export} show the
{cmd:putexcel} commands used to export to the {cmd:.xls} or {cmd:.xlsx} file.

{phang}
{cmd:dofile(}{it:{help filename}}[{cmd:,} {cmd:replace}]{cmd:)} specifies that
{cmd:collect} {cmd:export} save to {it:filename} the {cmd:putexcel} commands
used to export to the {cmd:.xls} or {cmd:.xlsx} file.  If {it:filename}
already exists, it can be overwritten by specifying {cmd:replace}.  If
{it:filename} is specified without an extension, {cmd:.do} is assumed.

{phang}
{opt cell(cell)} specifies an Excel upper-left cell as the starting position
to publish the table. The default is {cmd:cell(A1)}.

{phang}
{cmd:modify} permits {cmd:putexcel} {cmd:set} to modify an Excel file.  For
more information about this option, see {manhelp putexcel RPT}.

{phang}
{cmd:sheet(}{it:sheetname} [{cmd:,} {cmd:replace}]{cmd:)} saves to the
worksheet named {it:sheetname}. For more information about this option, see
{manhelp putexcel RPT}.

{phang}
{cmd:noopen} prevents {cmd:collect export} from using option {cmd:open}
in the call to {cmd:putexcel} {cmd:set}.

{pmore}
    By default, {cmd:collect export} uses the {cmd:putexcel set} option
    {cmd:open} to open the Excel file in memory for modification.  This
    tends to improve the speed of the export if many cells or style
    edits are in the collection.  For more information about the {cmd:open}
    option, see {manhelp putexcel RPT}.

{pmore}
    {cmd:noopen} is necessary only when you need to force
    {cmd:collect export} to produce do-files as it did when
    {cmd:collect export} was first introduced in Stata 17.


{marker tex_options}{...}
{title:tex_options}

{phang}
{cmd:tableonly} specifies that only the table be exported to the specified
    file.  With this option, the produced file may be included in other
    LaTeX documents via the {cmd:\input} or {cmd:\include} macro.

{phang}
{cmd:append} specifies that {cmd:collect export} append the table to an
existing file.

{pmore}
This option implies option {cmd:tableonly}.


{marker smcl_option}{...}
{title:smcl_option}

{phang}
{cmd:append} specifies that {cmd:collect export} append the table to an
existing file.


{marker txt_option}{...}
{title:txt_option}

{phang}
{cmd:append} specifies that {cmd:collect export} append the table to an
existing file.


{marker md_option}{...}
{title:md_option}

{phang}
{cmd:append} specifies that {cmd:collect export} append the table to an
existing file.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign}{p_end}
{phang2}{cmd:. collect: regress mpg price i.foreign##c.trunk}{p_end}
{phang2}{cmd:. collect layout (colname) (cmdset#result[_r_b _r_se])}{p_end}

{pstd}Export a table from the current collection to a Microsoft Word file{p_end}
{phang2}{cmd:. collect export tworegs.docx}{p_end}

{pstd}Export the table to a LATEX file{p_end}
{phang2}{cmd:. collect export tworegs.tex}{p_end}

{pstd}Export the table to a PDF file{p_end}
{phang2}{cmd:. collect export tworegs.pdf}{p_end}

{pstd}Export the table to an HTML file{p_end}
{phang2}{cmd:. collect export tworegs.html}{p_end}

{pstd}Export the table to a Microsoft Excel file{p_end}
{phang2}{cmd:. collect export tworegs.xls}{p_end}

{pstd}Export the table to a Markdown file{p_end}
{phang2}{cmd:. collect export tworegs.md}{p_end}

{pstd}Export the table to a plain text file{p_end}
{phang2}{cmd:. collect export tworegs.txt}{p_end}

{pstd}Export the table to a SMCL file{p_end}
{phang2}{cmd:. collect export tworegs.smcl}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:export} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(filename)}}name of the file{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(noisily)}}{cmd:1} if option {cmd:noisily} specified, {cmd:0} otherwise{p_end}
{synopt:{cmd:s(dofile)}}name of the new do-file{p_end}
{synopt:{cmd:s(cssfile)}}name of the new css-file{p_end}
{p2colreset}{...}
