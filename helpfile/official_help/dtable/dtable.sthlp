{smcl}
{* *! version 1.0.1  15may2023}{...}
{viewerdialog dtable "dialog dtable"}{...}
{vieweralsosee "[R] dtable" "mansection R dtable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] table summary" "help table summary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "dtable##syntax"}{...}
{viewerjumpto "Menu" "dtable##menu"}{...}
{viewerjumpto "Description" "dtable##description"}{...}
{viewerjumpto "Links to PDF documentation" "dtable##linkspdf"}{...}
{viewerjumpto "Options" "dtable##options"}{...}
{viewerjumpto "Examples" "dtable##examples"}{...}
{viewerjumpto "Appendix" "dtable##appendix"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[R] dtable} {hline 2}}Create a table of descriptive statistics{p_end}
{p2col:}({mansection R dtable:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:dtable}
[{varlist}]
{ifin}
[{help dtable##weight:{it:weight}}]
[{cmd:,} {it:options}]

{marker opts_table}{...}
{synoptset 39 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{cmd:by(}{varname}[{cmd:,} {help dtable##byopts:{it:by_opts}}]{cmd:)}}group results by categories of {it:varname}{p_end}
{synopt :{opth col:umn(dtable##colopts:col_opts)}}change column header styles and titles{p_end}

{syntab:Survey}
{synopt :{cmd:svy}}use survey settings{p_end}
{synopt :{cmd:subpop(}[{varname}] [{it:{help if}}]{cmd:)}}identify a survey subpopulation{p_end}

{syntab:Sample}
{synopt :{opt nosamp:le}}suppress sample frequency statistics{p_end}
{synopt :{opt samp:le}{cmd:(}[{help dtable##sample:{it:title}}][{cmd:,} {help dtable##sampopts:{it:samp_opts}}]{cmd:)}}select sample frequency statistics{p_end}

{syntab:Continuous}
{synopt :{opt cont:inuous}{cmd:(}[{help dtable##continuous:{it:varlist}_c}][{cmd:,} {help dtable##contopts:{it:cont_opts}}]{cmd:)}}select continuous variable statistics{p_end}

{syntab:Factors}
{synopt :{opt fact:or}{cmd:(}[{help dtable##factor:{it:varlist}_f}][{cmd:,} {help dtable##factopts:{it:fact_opts}}]{cmd:)}}select factor-variable statistics{p_end}

{syntab:Composite}
{synopt :{opt def:ine}{cmd:(}{it:name} {cmd:=} {help dtable##elements:{it:elements}}[{cmd:,} {help dtable##defopts:{it:def_opts}}]{cmd:)}}define a composite result{p_end}

{syntab:Formats}
{synopt :{opt nformat}{cmd:(}{help fmt:{bf:%}{it:fmt}} [{help dtable##results:{it:results}}]{cmd:)}}specify numeric format{p_end}
{synopt :{opt sformat}{cmd:(}{help dtable##sfmt:{it:sfmt}} [{help dtable##results:{it:results}}]{cmd:)}}specify string format{p_end}

{syntab:Title}
{synopt :{opth title:(strings:string)}}add table title{p_end}
{synopt :{opth titlesty:les(dtable##textstyles:text_styles)}}change table title styles{p_end}

{syntab:Notes}
{synopt :{opth note:(strings:string)}}add table note{p_end}
{synopt :{opth notesty:les(dtable##textstyles:text_styles)}}change table note styles{p_end}

{syntab:Export}
{space 6}{cmd:export(}{help filename:{it:filename}}{char 46}{help dtable##suffix:{it:suffix}}[{cmd:,} {help dtable##exportopts:{it:export_opts}}]{cmd:)}{col 46}export table

{syntab:Options}
{synopt :[{cmd:no}]{opt varlab:el}}display or suppress variable names or labels{p_end}
{synopt :[{cmd:no}]{opt fvlab:el}}display or suppress factor values or labels{p_end}
{synopt :[{cmd:no}]{opt list:wise}}specify how to handle missing values{p_end}
{synopt :{opth halign:(dtable##hvalue:hvalue)}}specify horizontal alignment of item cells{p_end}
{synopt :{opth name:(dtable##cname:cname)}}work with collection {it:cname}; default is {cmd:name(DTable)}{p_end}
{synopt :{opt replace}}replace the collection{p_end}
{synopt :{opth label(filename)}}specify the collection labels{p_end}
{synopt :{cmd:style(}{it:{help filename}}[{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt :{cmd:warn}}show {cmd:collect} warnings{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}{cmd:warn} does not appear in the dialog box.

{marker byopts}{...}
{synoptset 39}{...}
{synopthdr:by_opts}
{synoptline}
{synopt :[{cmd:no}]{opt tests}}show or suppress tests across groups{p_end}
{synopt :[{cmd:no}]{opt testnotes}}show or suppress notes about tests across groups{p_end}
{synopt :[{cmd:no}]{opt tot:als}}show or suppress statistics for the total sample{p_end}
{synopt :[{cmd:no}]{opt miss:ing}}show or suppress numeric missing values in {it:varname}{p_end}
{synoptline}

{marker colopts}{...}
{synopthdr:col_opts}
{synoptline}
{synopt :{cmd:summary(}[{it:title}][{cmd:,} {help dtable##hcolopts:{it:hcol_opts}}]{cmd:)}}change header styles for the summary column{p_end}
{synopt :{cmd:by(}[{it:by_style}][{cmd:,} {help dtable##byhcolopts:{it:by_hcol_opts}}]{cmd:)}}change header styles for the {cmd:by()} variable columns; {it:by_style} may be {cmd:label}, {cmd:name}, or {cmd:hide}{p_end}
{synopt :{cmd:test(}[{it:title}][{cmd:,} {help dtable##hcolopts:{it:hcol_opts}}]{cmd:)}}change header styles for the test column{p_end}
{synopt :{cmd:total(}[{it:title}][{cmd:,} {help dtable##hcolopts:{it:hcol_opts}}]{cmd:)}}change header styles for the total sample column{p_end}
{synoptline}

{marker hcolopts}{...}
{synopthdr:hcol_opts}
{synoptline}
{synopt :[{cmd:no}]{cmd:hide}}show or hide the column header title{p_end}
{synopt :{opth halign:(dtable##hvalue:hvalue)}}specify horizontal alignment of column header cells{p_end}
{synopt :{help dtable##textstyles:{it:text_styles}}}change column header text styles{p_end}
{synoptline}
{p 4 6 2}{cmd:nohide} and {cmd:hide} do not appear in the dialog box for
{cmd:summary()}.

{marker byhcolopts}{...}
{synopthdr:by_hcol_opts}
{synoptline}
{synopt :[{cmd:no}]{opt fvlab:el}}display {cmd:by()} variable values or value labels{p_end}
{synopt :{opth halign:(dtable##hvalue:hvalue)}}specify horizontal alignment of column header cells{p_end}
{synopt :{help dtable##textstyles:{it:text_styles}}}change column header text styles{p_end}
{synoptline}

{marker textstyles}{...}
{synopthdr:text_styles}
{synoptline}
{synopt :{cmd:font(}[{help dtable##fontfamily:{it:fontfamily}}][{cmd:,} {help dtable##fontopts:{it:font_opts}}]{cmd:)}}specify font style{p_end}
{synopt :{opth smcl:(dtable##smcl:smcl)}}specify formatting for SMCL files{p_end}
{synopt :{opth latex:(dtable##latex:latex)}}specify LaTeX macro{p_end}
{synopt :{opth shading:(dtable##sspec:sspec)}}set background color, foreground color, and fill pattern{p_end}
{synoptline}

{marker fontopts}{...}
{synopthdr:font_opts}
{synoptline}
{synopt :{cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}}specify font size{p_end}
{synopt :{opth color:(dtable##color:color)}}specify font color{p_end}
{synopt :{opth variant:(dtable##variant:variant)}}specify font variant and capitalization{p_end}
{synopt :[{cmd:no}]{cmd:bold}}specify whether to format text as bold{p_end}
{synopt :[{cmd:no}]{cmd:italic}}specify whether to format text as italic{p_end}
{synopt :[{cmd:no}]{cmd:strikeout}}specify whether to strike out text{p_end}
{synopt :[{cmd:no}]{cmd:underline}}specify whether to underline text{p_end}
{synopt :{opth underline:(dtable##upattern:upattern)}}specify underline pattern for text{p_end}
{synoptline}

{marker sampopts}{...}
{synopthdr:samp_opts}
{synoptline}
{synopt :{opth stat:istics(dtable##nstats:nstats)}}select sample frequency statistics{p_end}
{synopt :{opt place(place)}}select location for sample frequency statistics; {it:place} may be {opt items}, {opt inlab:els}, or {opt seplab:els}{p_end}
{synopt :{help dtable##textstyles:{it:text_styles}}}change row header text styles{p_end}
{synoptline}

{marker contopts}{...}
{synopthdr:cont_opts}
{synoptline}
{synopt :{opth stat:istics(dtable##cstats:cstats)}}select continuous variable statistics{p_end}
{synopt :{opth test:(dtable##ctest:ctest)}}select continuous variable test{p_end}
{synopt :{help dtable##textstyles:{it:text_styles}}}change row header text styles{p_end}
{synoptline}

{marker factopts}{...}
{synopthdr:fact_opts}
{synoptline}
{synopt :{opth stat:istics(dtable##fstats:fstats)}}select factor-variable statistics{p_end}
{synopt :{opth test:(dtable##ftest:ftest)}}select factor-variable test{p_end}
{synopt :{help dtable##textstyles:{it:text_styles}}}change row header text styles{p_end}
{synoptline}

{marker defopts}{...}
{synopthdr:def_opts}
{synoptline}
{synopt :{opt delimiter(char)}}use character as delimiter between {it:elements}{p_end}
{synopt :[{cmd:no}]{cmd:trim}}preserve or trim extra spaces from numeric formats{p_end}
{synopt :[{cmd:no}]{cmd:override}}preserve or override trim property of elements{p_end}
{synopt :{cmd:replace}}redefine {it:name} if it already exists{p_end}
{synoptline}

{marker suffix}{...}
{marker fileformat}{...}
    {it:suffix}{col 20}{it:fileformat}{col 35}Output format
    {hline 69}
    {cmd:docx}{col 20}{cmd:as(docx)}{col 35}Microsoft Word
    {cmd:html}{col 20}{cmd:as(html)}{col 35}HTML 5 with CSS
    {cmd:pdf}{col 20}{cmd:as(pdf)}{col 35}PDF
    {cmd:xlsx}{col 20}{cmd:as(xlsx)}{col 35}Microsoft Excel 2007/2010 or newer
    {cmd:xls}{col 20}{cmd:as(xls)}{col 35}Microsoft Excel 1997/2003
    {cmd:tex}{col 20}{cmd:as(latex)}{col 35}LaTeX
    {cmd:smcl}{col 20}{cmd:as(smcl)}{col 35}SMCL
    {cmd:txt}{col 20}{cmd:as(txt)}{col 35}plain text
    {cmd:markdown}{col 20}{cmd:as(markdown)}{col 35}Markdown
    {cmd:md}{col 20}{cmd:as(markdown)}{col 35}Markdown
    {hline 69}

{marker exportopts}{...}
{synopthdr:export_opts}
{synoptline}
{synopt :{opth as:(dtable##fileformat:fileformat)}}specify document type{p_end}
{synopt :{opt replace}}overwrite existing file{p_end}
{synopt :{help dtable##docx_options:{it:docx_options}}}available when exporting to {cmd:.docx} files{p_end}
{synopt :{help dtable##html_options:{it:html_options}}}available when exporting to {cmd:.html} files{p_end}
{synopt :{help dtable##pdf_options:{it:pdf_options}}}available when exporting to {cmd:.pdf} files{p_end}
{synopt :{help dtable##excel_options:{it:excel_options}}}available when exporting to {cmd:.xls} and {cmd:.xlsx} files{p_end}
{synopt :{help dtable##tex_options:{it:tex_options}}}available when exporting to {cmd:.tex} files{p_end}
{synopt :{help dtable##smcl_option:{it:smcl_option}}}available when exporting to {cmd:.smcl} files{p_end}
{synopt :{help dtable##txt_option:{it:txt_option}}}available when exporting to {cmd:.txt} files{p_end}
{synopt :{help dtable##md_option:{it:md_option}}}available when exporting to {cmd:.markdown} and {cmd:.md} files{p_end}
{synoptline}

{marker docx_options}{...}
{synopthdr:docx_options}
{synoptline}
{synopt :{opt noi:sily}}show the {cmd:putdocx} commands used to export to the Microsoft Word file{p_end}
{synopt :{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the {cmd:putdocx} commands used for exporting to the named do-file{p_end}
{synoptline}

{marker html_options}{...}
{synopthdr:html_options}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synopt :{opt tableonly}}export only the table to the specified file{p_end}
{synopt :{opt cssfile(cssfile)}}define the styles in {it:cssfile} instead of {it:filename}{p_end}
{synopt :{opt prefix(prefix)}}use {it:prefix} to identify style classes{p_end}
{synoptline}

{marker pdf_options}{...}
{synopthdr:pdf_options}
{synoptline}
{synopt :{opt noi:sily}}show the {cmd:putpdf} commands used to export to the PDF file{p_end}
{synopt :{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the {cmd:putpdf} commands used for exporting to the named do-file{p_end}
{synoptline}

{marker excel_options}{...}
{synopthdr:excel_options}
{synoptline}
{synopt :{opt noi:sily}}show the {cmd:putexcel} commands used to export to the Excel file{p_end}
{synopt :{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save the {cmd:putexcel} commands used for exporting to the named do-file{p_end}
{synopt :{cmd:sheet(}{it:sheetname}[{cmd:, replace}]{cmd:)}}specify the worksheet to use; the default sheet name is {cmd:Sheet1}{p_end}
{synopt :{opt cell(cell)}}specify the Excel upper-left cell as the starting position to export the table; the default is {cmd:cell(A1)}{p_end}
{synopt :{opt modify}}modify Excel file{p_end}

{synopt :{opt noopen}}do not open Excel file in memory{p_end}
{synoptline}
{p 4 6 2}
{cmd:noopen} does not appear in the dialog box.

{marker tex_options}{...}
{synopthdr:tex_options}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synopt :{opt tableonly}}export only the table to the specified file{p_end}
{synoptline}

{marker smcl_option}{...}
{synopthdr:smcl_option}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}

{marker txt_option}{...}
{synopthdr:txt_option}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}

{marker md_option}{...}
{synopthdr:md_option}
{synoptline}
{synopt :{opt append}}append to an existing file{p_end}
{synoptline}
{p2colreset}{...}

{phang}
{it:varlist} may contain {cmd:i.} notation, including level selection.
Time-series operators and interactions are not allowed.{p_end}

{marker weight}{...}
{phang}
{cmd:fweight}s, {cmd:aweight}s, {cmd:iweight}s, and {cmd:pweight}s are
allowed; see {help weight}.{p_end}

{marker results}{...}
{phang}
{it:results} is a list of names taken from
{help dtable##nstats:{it:nstats}},
{help dtable##cstats:{it:cstats}},
{help dtable##ctest:{it:ctest}},
{help dtable##fstats:{it:fstats}},
{help dtable##ftest:{it:ftest}},
and composite results.{p_end}

{marker hvalue}{...}
{phang}
{it:hvalue} may be {cmd:left}, {cmd:center}, or {cmd:right}.{p_end}

{marker fontfamily}{...}
{phang}
{it:fontfamily} specifies a valid font family.

{marker unit}{...}
{phang}
{it:unit} may be {cmd:in} (inch), {cmd:pt} (point), or {cmd:cm} (centimeter).
An inch is equivalent to 72 points and 2.54 centimeters.
The default is {cmd:pt}.

INCLUDE help variant

{marker upattern}{...}
{phang}
{it:upattern} may be any of the patterns listed in the
{help dtable##app_upattern:{it:Appendix}}.
For example, {cmd:underline(none)} removes the underline from the text,
and {cmd:underline(single)} underlines the text.
All other {it:upattern}s are available only when publishing items from a
collection to Microsoft Word.

{marker smcl}{...}
{phang}
{it:smcl} specifies the name of the SMCL directive to render text for SMCL
output.  The supported SMCL directives are {cmd:input}, {cmd:error},
{cmd:result}, and {cmd:text}.

{marker latex}{...}
{phang}
{it:latex} specifies the name of a LaTeX macro to render text for LaTeX
output.  Example LaTeX macro names are {cmd:textbf}, {cmd:textsf},
{cmd:textrm}, and {cmd:texttt}.  Custom LaTeX macros are also allowed.  If
{it:text} is to be rendered in a cell, title, or note, then {it:latex} is
translated to the following when you export to LaTeX:

            {cmd:\}{it:latex} {cmd:{c -(}}{it:text}{cmd:{c )-}}

{marker sspec}{...}
{phang}
{it:sspec} is

{pmore}
[{opt background(bgcolor)} {opt foreground(fgcolor)} {opt pattern(fpattern)}]

{pmore2}
{it:bgcolor} specifies the background color.

{pmore2}
{it:fgcolor} specifies the foreground color.

{marker fpattern}{...}
{pmore2}
{it:fpattern} specifies the fill pattern.
A complete list of fill patterns is shown in the
{help dtable##app_fpattern:{it:Appendix}}.

{marker color}{...}
{phang}
{it:bgcolor}, {it:fgcolor}, and {it:color}  may be one of the colors 
listed in the
{help dtable##app_colors:{it:Appendix}};
a valid
RGB value in the form {it:### ### ###}, for example, 
{cmd:171 248 103}; or a valid RRGGBB hex value in the form 
{it:######}, for example, {cmd:ABF867}.

{marker sfmt}{...}
{phang}
{it:sfmt} is the specification for a string format in option {cmd:sformat()}
and may contain a mix of text and {cmd:%s}.  Here {cmd:%s} refers to the
statistic value that is formatted as specified using {cmd:nformat()}.  The
text will be placed around the statistic as it is placed around {cmd:%s} in
this option.  For instance, to place parentheses around the statistic, you can
specify {cmd:sformat("(%s)")}.

{pmore}
Two text characters must be specified using a special character sequence if
you want them to be displayed in your collection.  To include {cmd:%}, type
{cmd:%%}.  To include {cmd:\}, type {cmd:\\}.  For instance, to place a
percent sign after a statistic, you can specify {cmd:sformat("%s%%")}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Table of descriptive statistics}


{marker description}{...}
{title:Description}

{pstd}
The {cmd:dtable} command allows you to easily create a table of descriptive
(summary) statistics, commonly known as "Table 1". Optionally, you can add
{it:p}-values from test statistics comparing groups on summary statistics.
You can also create a table complete with a title, notes, and more, and then
export it to a variety of file types.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R dtableQuickstart:Quick start}

        {mansection R dtableRemarksandexamples:Remarks and examples}

        {mansection R dtableMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{cmd:by(}{varname} [{cmd:,} {it:by_opts}]{cmd:)} specifies that the statistics
be displayed separately for each unique value of {it:varname}; {it:varname}
may be numeric or string.

{phang2}
{it:by_opts} are the following:

{phang3}
{cmd:tests} and {cmd:notests} specify whether to show the tests comparing
groups.  {cmd:tests} displays the tests comparing groups; {cmd:notests}
suppresses them.

{pmore3}
When {cmd:tests} is combined with the {cmd:missing} suboption, the test will 
be performed with the missing values composing an additional group.
By default, missing values are excluded from tests.

{phang3}
{cmd:testnotes} and {cmd:notestnotes} specify whether to show a note detailing
each test comparing groups.  {cmd:testnotes} displays the notes;
{cmd:notestnotes} suppresses them.

{phang3}
{cmd:totals} and {cmd:nototals} specify whether to show the statistics for the
total sample.  {cmd:totals} displays the statistics for the total sample;
{cmd:nototals} suppresses them.

{phang3}
{cmd:missing} and {cmd:nomissing} specify whether to show numeric missing
values in {it:varname}.  {cmd:missing} displays the numeric missing values;
{cmd:nomissing} suppresses them.

{pmore3}
When {cmd:missing} is combined with the {cmd:tests} suboption, missing values 
will also be included in the test performed. By default, missing values are
excluded from tests.

{marker column}{...}
{phang}
{opt column(col_opts)} specifies the column header styles and titles.
{it:col_opts} are one or more of the following.

{phang2}
{cmd:summary(}[{it:title}] [{cmd:,} [{cmd:no}]{cmd:hide}
       {opt halign(hvalue)} {it:text_styles}]{cmd:)} specifies the column
header and styles when global option {cmd:by()} is not specified.
The default {it:title} is {cmd:Summary}.

{phang3}
{cmd:hide} and {cmd:nohide} specify whether to show the title.
{cmd:hide} suppresses the title; 
{cmd:nohide} displays the title.

{phang3}
{opt halign(hvalue)} specifies how the column header cell is horizontally
aligned.  {it:hvalue} may be {cmd:left}, {cmd:center}, or {cmd:right}.

{phang3}
{help dtable##textstyles:{it:text_styles}} affect the text styles for the
column header.

{phang2}
{cmd:by(}[{it:by_style}][{cmd:,} [{cmd:no}]{cmd:fvlabel}
      {opt halign(hvalue)} {it:text_styles}]{cmd:)} specifies the {cmd:by()}
variable's column header and styles.

{phang3}
{it:by_style} specifies the column header style for the {cmd:by()}
variable.  {it:by_style} may be {cmd:label}, {cmd:name}, or {cmd:hide}.

{p 16 20 2}
{cmd:label} specifies that the {cmd:by()} variable's label be used.
If the {cmd:by()} variable does not have a label, then the name is used.

{p 16 20 2}
{cmd:name} specifies that the {cmd:by()} variable's name be used.

{p 16 20 2}
{cmd:hide} specifies that the {cmd:by()} variable not be shown in the column
header.

{phang3}
{cmd:fvlabel} and {cmd:nofvlabel} specify whether value labels for the
levels of the {cmd:by()} variable should be displayed.
{cmd:fvlabel} displays the value labels;
{cmd:nofvlabel} displays the values.

{phang3}
{opt halign(hvalue)} specifies how the column header cells are
horizontally aligned.
{it:hvalue} may be {cmd:left}, {cmd:center}, or {cmd:right}.

{phang3}
{help dtable##textstyles:{it:text_styles}} affect the text styles for the
column header.

{phang2}
{cmd:test(}[{it:title}] [{cmd:,} [{cmd:no}]{cmd:hide}
     {opt halign(hvalue)} {it:text_styles}]{cmd:)} specifies the column header
and text styles for the test column.  The default {it:title} is {cmd:Test}.

{phang3}
{cmd:hide} and {cmd:nohide} specify whether to show the title for the test
column.  {cmd:hide} suppresses the title; {cmd:nohide} displays the title.

{phang3}
{opt halign(hvalue)} specifies how the test column header cell is horizontally
aligned.  {it:hvalue} may be {cmd:left}, {cmd:center}, or {cmd:right}.

{phang3}
{help dtable##textstyles:{it:text_styles}}
affect the text styles for the test column header.

{phang2}
{cmd:total(}[{it:title}] [{cmd:,} [{cmd:no}]{cmd:hide}
	{opt halign(hvalue)} {it:text_styles}]{cmd:)} specifies the column
header and text styles for the total sample.
The default {it:title} is {cmd:Total}.

{phang3}
{cmd:hide} and {cmd:nohide} specify whether to show the title for the total
sample.  {cmd:hide} suppresses the title; {cmd:nohide} displays the title.

{phang3}
{opt halign(hvalue)} specifies how the total sample column header cell is
horizontally aligned.  {it:hvalue} may be {cmd:left}, {cmd:center}, or
{cmd:right}.

{phang3}
{help dtable##textstyles:{it:text_styles}}
affect the text styles for the total sample column header.

{marker textstyles}{...}
{phang}
{it:text_styles} are
{cmd:font(}[{it:fontfamily}][{cmd:,} {it:font_opts}]{cmd:)}, 
{opth smcl:(dtable##smcl:smcl)},
{opth latex:(dtable##latex:latex)}, and
{opth shading:(dtable##sspec:sspec)}.

{phang2}
{cmd:font(}[{it:fontfamily}][{cmd:,}
	{cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}
	{opth color:(dtable##color:color)}
	{opth variant:(dtable##variant:variant)}
	[{cmd:no}]{cmd:bold}
	[{cmd:no}]{cmd:italic}
	[{cmd:no}]{cmd:strikeout}
	[{cmd:no}]{cmd:underline}
	{opt underline(upattern)}]{cmd:)}
specifies the font style.
These font style properties are applicable when exporting the table to
Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files, unless otherwise
specified.

{phang3}
{it:fontfamily} specifies a valid font family.  This font style property is
applicable when publishing items from a collection to Microsoft Word,
Microsoft Excel, PDF, and HTML files.

{phang3}
{cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{phang3}
{opth color:(dtable##color:color)} specifies the text color.

{phang3}
{opth variant:(dtable##variant:variant)} specifies the font variant and
capitalization.

{phang3}
{opt bold} and {opt nobold} specify the font weight.  {opt bold} changes the
font weight to bold; {opt nobold} changes the font weight back to normal.

{phang3}
{opt italic} and {opt noitalic} specify the font style.  {opt italic} changes
the font style to italic; {opt noitalic} changes the font style back to
normal.

{phang3}
{opt strikeout} and {opt nostrikeout} specify whether to add a strikeout mark
to the text.  {opt strikeout} adds a strikeout mark to the text;
{opt nostrikeout} changes the text back to normal.

{phang3}
{opth underline:(dtable##upattern:upattern)}, {cmd:underline}, and
{cmd:nounderline} specify how to underline the text.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing to
HTML files.

{phang2}
{opth smcl:(dtable##smcl:smcl)} specifies how to render the text for SMCL
output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang2}
{opth latex:(dtable##latex:latex)} specifies how to render the text for LaTeX
output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang2}
{opth shading:(dtable##sspec:sspec)} sets the background color, foreground
color, and fill pattern.  The background color is applicable when exporting
the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files.  The
foreground color and fill pattern are applicable when exporting the table to
Microsoft Word and Microsoft Excel.

{dlgtab:Survey}

{phang}
{opt svy} specifies that {opt dtable} use the survey design information from
{opt svyset}.  This means all statistics will be computed using the specified
survey weights, where applicable.  This option changes the list of supported
tests in {opt continuous()} and {opt factor()}.

{phang}
{cmd:subpop(}[{varname}] [{it:{help if}}]{cmd:)} specifies that estimates be
computed for the single subpopulation identified by the observations for which
{it:varname} ≠ 0 and that also meet the {cmd:if} conditions.  Typically,
{it:varname} = 1 defines the subpopulation, and {it:varname} = 0 indicates
observations not belonging to the subpopulation.  For observations whose
subpopulation status is uncertain, {it:varname} should be set to a missing
value; such observations are dropped from the estimation sample.  This option
implies the {cmd:svy} option.

{pmore}
See
{bf:{mansection SVY Subpopulationestimation:[SVY] Subpopulation estimation}}
for more information.

{dlgtab:Sample}

{marker sample}{...}
{phang}
{cmd:nosample} and {cmd:sample()} control the display of sample
frequency statistics.

{phang2}
{cmd:nosample} prevents reporting any sample frequency
statistic.

{phang2}
{cmd:sample(}[{it:title}][{cmd:,} {opt statistics(nstats)}
     {opt place(place)} {it:text_styles}]{cmd:)}
specifies sample frequency statistics, their row header title, and how
they are composed in the table. 

{phang3}
{it:title} specifies the row header for the sample frequency
statistics.
The default {it:title} is {cmd:N}.

{phang3}
{opt statistics(nstats)} specifies the sample frequency statistics to report.

{marker nstats}{...}
{p 16 20 2}
{it:nstats} may include the following sample frequency statistics and any
composite result defined from them.

                         {it:nstats}         Definition
                         {hline 36}
                         {opt freq:uency}      frequency
                         {opt sumw}           sum of weights

                         {opt perc:ent}        percentage
                         {opt prop:ortion}     proportion

                         {opt rawperc:ent}     unweighted percentage
                         {opt rawprop:ortion}  unweighted proportion
                         {hline 36}

{p 20 20 2}
Without weights, the default sample frequency statistic is 
{cmd:frequency}.

{p 20 20 2}
With weights, the default sample frequency statistic is 
{cmd:sumw}.

{p 20 20 2}
With option {cmd:by()}, {cmd:percent} is added to the default sample
frequency statistic.

{phang3}
{opt place(place)} controls where the sample frequency statistics
are reported in the table.

{p 16 20 2}
{cmd:place(items)}, the default, specifies that the sample frequency
statistics be reported in the first row of items in the table.

{p 16 20 2}
{cmd:place(inlabels)} specifies that the sample frequency
statistics be added to the column header labels.

{p 16 20 2}
{cmd:place(seplabels)} specifies that the sample frequency statistics
be stacked in the column header as separate labels.

{phang3}
{help dtable##textstyles:{it:text_styles}} specifies the text styles for
{it:title}.

{dlgtab:Continuous}

{marker continuous}{...}
{phang}
{cmd:continuous(}[{it:varlist}_c][{cmd:,} {opt statistics(cstats)}
   {opt test(ctest)} {it:text_styles}]{cmd:)}
specifies continuous variables, their row header text styles, their
statistics, and their test.  If {it:varlist}_c is not specified, then the
specified text styles, statistics, and test become the default for all
continuous variables in {it:varlist}.

{pmore}
This option is repeatable, and when multiple text styles, statistics,
or tests apply to a variable, the rightmost specification is applied.

{phang2}
{opt statistics(cstats)} specifies the statistics to report for
{it:varlist}_c.

{marker cstats}{...}
{phang3}
{it:cstats} may contain the following continuous variable statistics and any
composite result defined from them.

                     {it:cstats}         Definition
                     {hline 51}
                     {opt mean}           mean
                     {opt semean}         standard error of the mean
                     {opt sebinom:ial}     standard error of the mean, binomial
                     {opt sepois:son}      standard error of the mean, Poisson

                     {opt var:iance}       variance
                     {opt sd}             standard deviation
                     {opt skew:ness}       skewness
                     {opt kurt:osis}       kurtosis
                     {opt cv}             coefficient of variation
                     {opt svycv}          coefficient of variation (svy)

                     {opt geomean}        geometric mean
                     {opt geosd}          geometric standard deviation

                     {opt count}          number of nonmissing values

                     {opt med:ian}         median
                     {cmd:p}{it:#}             {it:#}th percentile
                     {opt q1}             first quartile
                     {opt q2}             second quartile
                     {opt q3}             third quartile
                     {opt iqr}            interquartile range

                     {opt min}            minimum value
                     {opt max}            maximum value
                     {opt range}          range

                     {opt first}          first value
                     {opt last}           last value
                     {opt firstnm}        first nonmissing value
                     {opt lastnm}         last nonmissing value

                     {opt tot:al}          total
                     {opt rawtot:al}       unweighted total
                     {hline 51}

{pmore3}
The default continuous variable statistics are {cmd:mean} and {cmd:sd}.

{phang2}
{opt test(ctest)}
specifies that {it:ctest} be computed for the continuous variables in
{it:varlist}_c.  This option has no effect if the {cmd:by()} option is not
specified.

{marker ctest}{...}
{phang3}
{it:ctest} is one of the following:

                   {it:ctest}     Definition
                   {hline 56}
                   {cmd:regress}   main effects test from a linear regression
                   {cmd:poisson}   main effects test from a Poisson regression
                   {cmd:lnormal}   main effects test from a log-normal regression

                   {cmd:kwallis}   Kruskal-Wallis rank test

                   {cmd:none}      suppress the test
                   {hline 56}

{pmore3}
{cmd:kwallis} is not allowed with weights or the {cmd:svy} option.

{pmore3}
The default test for continuous variables is {cmd:regress}.

{pmore3}
For nonsurvey data, {cmd:regress} is equivalent to a one-way
ANOVA, and when the {cmd:by()} variable has two levels, {cmd:regress}
is equivalent to a pooled {it:t} test.

{phang2}
{help dtable##textstyles:{it:text_styles}}
specifies the row header text styles for {it:varlist}_c.

{dlgtab:Factors}

{marker factor}{...}
{phang}
{cmd:factor(}[{it:varlist}_f][{cmd:,} {opt statistics(fstats)}
     {opt test(ftest)} {it:text_styles}]{cmd:)}
specifies factor variables, their row header text styles, their statistics,
and their test.  If {it:varlist}_f is not specified, then the specified text
styles, statistics, and test become the default for all factor variables in
{it:varlist}.

{pmore}
This option is repeatable, and when multiple text styles, statistics,
or tests apply to a variable, the rightmost specification is applied.

{phang2}
{opt statistics(fstats)} specifies the statistics to report for
{it:varlist}_f.

{marker fstats}{...}
{phang3}
{it:fstats} may contain the following factor-variable statistics and any
composite result defined from them.

                   {it:fstats}           Definition
                   {hline 60}
                   {opt fvfreq:uency}      frequency of each factor-variable level
                   {opt fvperc:ent}        percentage within each factor-variable
		                      level
                   {opt fvprop:ortion}     proportion within each factor-variable
		                      level

                   {opt fvrawfreq:uency}   unweighted frequency of each
		                      factor-variable
		                      level
                   {opt fvrawperc:ent}     unweighted percentage within each
		                      factor-variable level
                   {opt fvrawprop:ortion}  unweighted proportion within each
		                      factor-variable level
                   {hline 60}

{pmore3}
The default factor-variable statistics are {cmd:fvfrequency} and
{cmd:fvpercent}.

{phang2}
{opt test(ftest)} specifies that {it:ftest} be computed for the factor
variables in {it:varlist}_f.  This option has no effect if the {cmd:by()}
option is not specified.

{marker ftest}{...}
{phang3}
{it:ftest} is one of the following:

                   {it:ftest}            Definition
                   {hline 55}
                   {cmd:pearson}          Pearson's chi-squared test

                   {cmd:fisher}           Fisher's exact test
                   {cmd:lrchi2}           likelihood-ratio chi-squared test
                   {cmd:gamma}            Goodman and Kruskal's gamma
                   {cmd:kendall}          Kendall's {bf:τ} 
                   {cmd:cramer}           Cram{c e'}r's {it:V}

                   {cmd:svylr}            survey-adjusted likelihood-ratio test
                   {cmd:svywald}          survey-adjusted Wald test
                   {cmd:svyllwald}        survey-adjusted log-linear Wald test

                   {cmd:none}             suppress the test
                   {hline 55}

{pmore3}
{cmd:fisher}, {cmd:lrchi2}, {cmd:gamma}, {cmd:kendall}, and {cmd:cramer} are
not allowed with {cmd:aweight}s, {cmd:iweight}s, {cmd:pweight}s, or the
{cmd:svy} option.

{pmore3}
{cmd:svylr}, {cmd:svywald}, and {cmd:svyllwald} are allowed only with the
{cmd:svy} option.

{pmore}
The default test for factor variables is {cmd:pearson}.

{phang2}
{help dtable##textstyles:{it:text_styles}} specifies the row header text
styles for {it:varlist}_f.

{dlgtab:Composite}

{marker elements}{...}
{phang}
{cmd:define(}{it:name}{cmd:=}{it:elements}[{cmd:,} {it:def_opts}]{cmd:)}
defines a composite result.  Composite results give more control over how
statistics are composed and formatted in a table cell.

{pmore}
{it:name} is the name you choose for the new composite result.

{pmore}
{it:elements} is a list of statistics and other composite
results.

{phang2}
{it:def_opts} are
{opt delimiter(char)}, [{cmd:no}]{cmd:trim}, [{cmd:no}]{cmd:override}, and
{cmd:replace}.

{phang3}
{opt delimiter(char)} changes the delimiter between elements.
The default is {cmd:delimiter(" ")}.

{phang3}
{cmd:notrim} and {cmd:trim} control the handling of extra spaces caused by
numeric formats applied to the elements.
{cmd:notrim} preserves the extra spaces;
{cmd:trim}, the default, removes the extra spaces.

{phang3}
{cmd:nooverride} and {cmd:override} control handling of the trim
property when an element is a composite result.
{cmd:nooverride}, the default, does not change the trim property of elements;
{cmd:override} applies the specified trim property to all elements.

{phang3}
{cmd:replace} permits you to redefine {it:name} if it already exists.

{dlgtab:Formats}

{marker nformat}{...}
{phang}
{cmd:nformat(}{help fmt:{bf:%}{it:fmt}} [{it:results}]{cmd:)}
changes the numeric format, such as the number of decimal places, for
specified results.  If {it:results} are not specified, the numeric
format is changed for all results.

{pmore}
{it:results} is a list of names taken from
{help dtable##nstats:{it:nstats}},
{help dtable##cstats:{it:cstats}},
{help dtable##ctest:{it:ctest}},
{help dtable##fstats:{it:fstats}},
{help dtable##ftest:{it:ftest}},
and composite results.

{pmore}
This option is repeatable, and when multiple formats apply to one result,
the rightmost specification is applied.

{pmore}
This option does not affect the format of factor variables
specified in {it:varlist} or the {cmd:factor()} option.  The
default format of these variables is taken from the dataset.

{marker sformat}{...}
{phang}
{cmd:sformat(}{it:sfmt} [{it:results}]{cmd:)} changes the string format for
specified results.  You can, for instance, add symbols or text to the 
values reported in the table by modifying the string format.

{pmore}
{it:sfmt} may contain a mix of text and {cmd:%s}.  Here {cmd:%s} refers to the
numeric value that is formatted as specified using {cmd:nformat()}.  The text
will be placed around the numeric values in your table as it is placed around
{cmd:%s} in this option. For instance, to place parentheses around the percent
statistics, you can specify {cmd:sformat("(%s)" fvpercent percent)}.

{pmore}
Two text characters must be specified using a special character sequence if
you want them to be displayed in your table. To include {cmd:%}, type
{cmd:%%}.  To include {cmd:\}, type {cmd:\\}.  For instance, to place a
percent sign following percent statistics, you can specify
 {cmd:sformat("%s%%" fvpercent percent)}.

{pmore}
This option is repeatable, and when multiple formats apply to one result,
the rightmost specification is applied.

{dlgtab:Title}

{phang}
{opth title:(strings:string)} adds the text {it:string} as a title to the
table.

{phang}
{opt titlestyles(text_styles)} changes the style for the table title.
{it:text_styles} are the following:

{phang2}
{cmd:font(}[{it:fontfamily}][{cmd:,} {cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}
	{opth color:(dtable##color:color)}
	{opth variant:(dtable##variant:variant)}
	[{cmd:no}]{cmd:bold}
	[{cmd:no}]{cmd:italic}
	[{cmd:no}]{cmd:strikeout}
	[{cmd:no}]{cmd:underline}]{cmd:)}
specifies the font style.  These font style properties are applicable when
exporting the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX
files, unless otherwise specified.

{phang3}
{it:fontfamily} specifies a valid font family.  This font style property is
applicable when publishing items from a collection to Microsoft Word,
Microsoft Excel, PDF, and HTML files.

{phang3}
{cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{phang3}
{opth color:(dtable##color:color)} specifies the text color.

{phang3}
{opth variant:(dtable##variant:variant)} specifies the font variant and
capitalization.

{phang3}
{opt bold} and {opt nobold} specify the font weight.  {opt bold} changes the
font weight to bold; {opt nobold} changes the font weight back to normal.

{phang3}
{opt italic} and {opt noitalic} specify the font style.  {opt italic} changes
the font style to italic; {opt noitalic} changes the font style back to normal.

{phang3}
{opt strikeout} and {opt nostrikeout} specify whether to add a strikeout mark
to the title.  {opt strikeout} adds a strikeout mark to the title;
{opt nostrikeout} changes the title back to normal.

{phang3}
{opt underline} and {opt nounderline} specify whether to underline the table
title.  {opt underline} adds a single line under the title; {opt nounderline} 
removes the underline.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing to
HTML files.

{phang2}
{opth smcl:(dtable##smcl:smcl)} specifies how to render the table title for
SMCL output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang2}
{opth latex:(dtable##latex:latex)} specifies how to render the table title for
LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang2}
{opth shading:(dtable##sspec:sspec)} sets the background color, foreground
color, and fill pattern.  The background color is applicable when exporting
the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files.  The
foreground color and fill pattern are applicable when exporting the table to
Microsoft Word and Microsoft Excel.

{dlgtab:Notes}

{phang}
{opth note:(strings:string)} adds the text {it:string} as a note to the table.
{cmd:note()} may be specified multiple times to add multiple notes.  Each note
is placed on a new line.

{phang}
{opt notestyles(text_styles)} changes the style for the table notes.
{it:text_styles} are the following:

{phang2}
{cmd:font(}[{it:fontfamily}][{cmd:,}
        {cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}
	{opth color:(dtable##color:color)}
	{opth variant:(dtable##variant:variant)}
	[{cmd:no}]{cmd:bold}
	[{cmd:no}]{cmd:italic}
	[{cmd:no}]{cmd:strikeout}
	[{cmd:no}]{cmd:underline}]{cmd:)}
specifies the font style.  These font style properties are applicable when
exporting the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX
files, unless otherwise specified.

{phang3}
{it:fontfamily} specifies a valid font family.  This font style property is
applicable when publishing items from a collection to Microsoft Word,
Microsoft Excel, PDF, and HTML files.

{phang3}
{cmd:size(}{it:#} [{help dtable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{phang3}
{opth color:(dtable##color:color)} specifies the text color.

{phang3}
{opth variant:(dtable##variant:variant)} specifies the font variant and
capitalization.

{phang3}
{cmd:bold} and {cmd:nobold} specify the font weight.  {cmd:bold} changes the
font weight to bold; {cmd:nobold} changes the font weight back to normal.

{phang3}
{cmd:italic} and {cmd:noitalic} specify the font style.  {cmd:italic} changes
the font style to italic; {cmd:noitalic} changes the font style back to normal.

{phang3}
{cmd:strikeout} and {cmd:nostrikeout} specify whether to add a strikeout mark
to the notes.  {cmd:strikeout} adds a strikeout mark to the note;
{cmd:nostrikeout} changes the note back to normal.

{phang3}
{cmd:underline} and {cmd:nounderline} specify whether to underline the table
notes.  {cmd:underline} adds a single line under the notes; {cmd:nounderline} 
removes the underline.

{pmore2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing to
HTML files.

{phang2}
{opth smcl:(dtable##smcl:smcl)} specifies how to render the table notes for
SMCL output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang2}
{opth latex:(dtable##latex:latex)} specifies how to render the table notes for
LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang2}
{opth shading:(dtable##sspec:sspec)} sets the background color, foreground
color, and fill pattern.   The background color is applicable when exporting
the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files.  The
foreground color and fill pattern are applicable when exporting the table to
Microsoft Word and Microsoft Excel.

{dlgtab:Export}

{* The use of {space} and {pmore2} is a hack to get the option line to display properly. *}{...}
{marker exportopts}{...}
{space 4}{cmd:export(}{it:{help filename}}{char 46}{help dtable##suffix:{it:suffix}}[{cmd:,} {it:export_opts}]{cmd:)}
{pmore}
exports the table to the specified file.  {it:export_opts} are the following:

{phang2}
{opth as:(dtable##fileformat:fileformat)} 
specifies the file format to which the table is to be exported.
This option is rarely specified because, by default, {cmd:dtable}
determines the format from the suffix of the file being created.

{phang2}
{cmd:replace} permits {cmd:dtable} to overwrite an existing file.

{phang2}
{cmd:noisily} specifies that {cmd:dtable} show the commands used to export the
table to Microsoft Word, Microsoft Excel, and PDF files.  The {cmd:putdocx},
{cmd:putexcel}, or {cmd:putpdf} command used to export the table will be
displayed.

{phang2}
{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)} specifies that
{cmd:dtable} save to {it:filename} the commands used to export the table to
Microsoft Word, Microsoft Excel, and PDF files.

{pmore2}
If {it:filename} already exists, it can be overwritten by specifying
{cmd:replace}.  If {it:filename} is specified without an extension, {cmd:.do}
is assumed.

{phang2}
{cmd:append} specifies that {cmd:dtable} append the table to an existing file.

{pmore2}
This option is applicable when you export the table to an HTML, a LaTeX, a
SMCL, a {cmd:txt}, or a Markdown file.  When you export to HTML and LaTeX
files, the {cmd:append} option implies the {cmd:tableonly} option.
Furthermore, when you export to HTML files, if the target CSS file already
exists, {cmd:dtable} will also append to it.

{phang2}
{cmd:tableonly} specifies that only the table be exported to the specified
HTML or LaTeX document.  By default, {cmd:dtable} produces complete HTML and
LaTeX documents.

{pmore2}
When you export to an HTML file, if the {cmd:cssfile()} option is not
specified, a CSS filename is constructed from {it:filename}, with the
extension replaced with {cmd:.css}.

{phang2}
{opt cssfile(cssfile)} specifies that {cmd:dtable} define the styles in
{it:cssfile} instead of {it:filename} when you export to HTML.

{phang2}
{opt prefix(prefix)} specifies that {cmd:dtable} use {it:prefix} to identify
style classes when you export to HTML.

{phang2}
{cmd:sheet(}{it:sheetname}[{cmd:, replace}]{cmd:)} saves to the worksheet
named {it:sheetname}.  For more information about this option, see
{manhelp putexcel RPT}.

{phang2}
{opt cell(cell)} specifies an Excel upper-left cell as the starting position
to publish the table.  The default is {cmd:cell(A1)}.

{phang2}
{cmd:modify} permits {cmd:putexcel} {cmd:set} to modify an Excel file.
For more information about this option, see {manhelp putexcel RPT}.

{phang2}
{cmd:noopen} prevents {cmd:putexcel} from opening the Excel file in
memory for modification.  It does not appear on the dialog box.
For more information about this option, see {manhelp putexcel RPT}.

{dlgtab:Options}

{phang}
{cmd:varlabel} and {cmd:novarlabel} specify whether variable labels for
the continuous and factor variables should be displayed.
{cmd:varlabel} displays the variable label;
{cmd:novarlabel} displays variable names.

{phang}
{cmd:fvlabel} and {cmd:nofvlabel} specify whether value labels for the
factor variables should be displayed.
{cmd:fvlabel} displays value labels;
{cmd:nofvlabel} displays the values.

{phang}
{cmd:listwise} and {cmd:nolistwise} specify how to handle missing values
across the continuous and factor variables.  {cmd:listwise} handles missing
values through listwise deletion, meaning that the entire observation is
omitted from the sample if any continuous or factor variable is missing for
that observation; {cmd:nolistwise} specifies that {cmd:dtable} omit an
observation only if all the continuous and factor variables are missing for
that observation.

{phang}
{opt halign(hvalue)} specifies how the item cells are horizontally aligned.
{it:hvalue} may be {cmd:left}, {cmd:center}, or {cmd:right}.

{marker cname}{...}
{phang}
{opt name(cname)} specifies the collection for {cmd:dtable} to work with.  The
default is {cmd:name(DTable)}.

{phang}
{cmd:replace} permits {cmd:dtable} to overwrite the existing collection.  This
option is implied for {cmd:name(DTable)}.

{phang}
{opth label:(filename)} specifies the
{it:filename} containing the collection labels to use for your table.
Labels in {it:filename} will be loaded for the table, and default labels will
be used for any labels not specified in {it:filename}.

{phang}
{cmd:style(}{it:{help filename}}[{cmd:, override}]{cmd:)} specifies the
{it:filename} containing the collection styles to use for your table.
This might be a style you saved with {helpb collect style save} or a
{help predefined style} shipped with Stata.  The {cmd:dtable} collection
styles will be discarded, and only the collection styles in {it:filename} will
be applied.  Note that the layout specification saved in {it:filename} will
not be applied; {cmd:dtable} will always use its predefined layout.

{pmore}
If you prefer the {cmd:dtable} collection styles but also want to apply any
styles in {it:filename}, specify {cmd:override}.  If there are conflicts
between the default collection styles and those in {it:filename}, the ones in
{it:filename} will take precedence.

{pmore}
The default is to use only the collection styles set in {cmd:c(dtable_style)};
see {manhelp set_dtable_style TABLES:set dtable_style}.

{pstd}
The following option is available with {cmd:dtable} but is not
shown in the dialog box:

{phang}
{cmd:warn} specifies that {cmd:dtable} display warnings from {cmd:collect}.
By default, these warnings are suppressed.


{marker examples}{...}
{title:Examples: table of descriptive statistics}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}

{pstd}Create a table describing continuous variables weight, {cmd:bmi}, and
{cmd:bpsystol}, and factor-variable {cmd:agegrp}{p_end}
{phang2}{cmd:. dtable weight bmi bpsystol i.agegrp}

{pstd}Same as above, but report quartiles for continuous variables {cmd:bmi}
and {cmd:bpsystol}{p_end}
{phang2}{cmd:. dtable weight bmi bpsystol i.agegrp,}
        {cmd:continuous(bmi bpsystol, statistics(q1 q2 q3))}


{title:Examples: table of descriptive statistics across groups}

{pstd}Create a table with means and standard deviations of weight and {cmd:bmi}
for each level of {cmd:highbp}{p_end}
{phang2}{cmd:. dtable weight bmi, by(highbp)}

{pstd}Same as above, and report mean-comparison tests{p_end}
{phang2}{cmd:. dtable weight bmi, by(highbp, tests)}

{pstd}Same as above, but also export the table to {cmd:mytable.pdf}{p_end}
{phang2}{cmd:. dtable weight bmi, by(highbp, tests) export(mytable.pdf)}


{title:Examples: table of descriptive statistics using survey data}

{pstd}Create a table of descriptive statistics using survey weights{p_end}
{phang2}{cmd:. dtable weight bmi bpsystol i.agegrp, svy}

{pstd}Same as above, but restrict the sample to the subpopulation where
sex equals 2{p_end}
{phang2}{cmd:. dtable weight bmi bpsystol i.agegrp, svy subpop(if sex==2)}


INCLUDE help app_color
