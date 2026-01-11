{smcl}
{* *! version 1.0.5  14jan2023}{...}
{viewerdialog etable "dialog etable"}{...}
{vieweralsosee "[R] etable" "mansection R etable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "etable##syntax"}{...}
{viewerjumpto "Menu" "etable##menu"}{...}
{viewerjumpto "Description" "etable##description"}{...}
{viewerjumpto "Links to PDF documentation" "etable##linkspdf"}{...}
{viewerjumpto "Options" "etable##options"}{...}
{viewerjumpto "Examples" "etable##examples"}{...}
{viewerjumpto "Appendix" "etable##appendix"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[R] etable} {hline 2}}Create a table of estimation results{p_end}
{p2col:}({mansection R etable:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:etable}
[{cmd:,} {it:options}]

{marker opts_table}{...}
{synoptset 39 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt: {opth est:imates(etable##namelist:namelist)}}work with previously stored estimation results{p_end}
{synopt: {opt margins}}consume results from {cmd:margins}{p_end}
{synopt: {opt replay}}report table without consuming results{p_end}
{synopt: {opth col:umn(etable##colheader:column_header)}}select column header{p_end}
{synopt: {opth name:(etable##cname:cname)}}work with collection {it:cname}; default is {cmd:name(ETable)}{p_end}
{synopt: {opt append}}append to the collection{p_end}
{synopt: {opt replace}}replace the collection{p_end}

{syntab:Coefficients}
{synopt: {opth keep:(etable##coeflist:coeflist)}}report coefficients in order specified{p_end}
{synopt: {cmd:cstat(}{help etable##cstat:{it:cstat}}[{cmd:,} {help etable##cstatopts:{it:cstat_opts}}]{cmd:)}}report coefficient statistic{p_end}

{syntab:Model}
{synopt: {cmd:mstat(}{help etable##mstat:{it:mstat}}[{cmd:,} {help etable##mstatopts:{it:mstat_opts}}]{cmd:)}}report model statistic{p_end}

{syntab:Equations}
{synopt :{opth eq:uations(etable##eqlist:eqlist)}}report equations in order specified{p_end}
{synopt :{cmd:eqrecode(}{it:oldeq} {cmd:=} {it:neweq}{cmd:)}}recode equation{p_end}
{synopt :[{cmd:no}]{cmd:showeq}}display or suppress equations{p_end}

{syntab:Stars}
{synopt :{cmd:stars(}[{help etable##starspec:{it:starspec}}][{cmd:,} {help etable##starsopts:{it:stars_opts}}]{cmd:)}}customize rules for star labels{p_end}
{synopt :[{cmd:no}]{cmd:showstars}}display or suppress star labels{p_end}
{synopt :[{cmd:no}]{cmd:showstarsnote}}display or suppress note explaining star labels{p_end}

{syntab:Title}
{synopt :{opth title:(strings:string)}}add table title{p_end}
{synopt :{opth titlesty:les(etable##textstyles:text_styles)}}change table title styles{p_end}

{syntab:Notes}
{synopt :{opth note:(strings:string)}}add table note{p_end}
{synopt :{opth notesty:les(etable##textstyles:text_styles)}}change table note styles{p_end}

{syntab:Export}
{space 6}{cmd:export(}{help filename:{it:filename}}{char 46}{help etable##suffix:{it:suffix}}[{cmd:,} {help etable##exportopts:{it:export_opts}}]{cmd:)}{col 46}export table

{syntab:Options}
{synopt :[{cmd:no}]{opt varlab:el}}display or suppress variable names or labels{p_end}
{synopt :[{cmd:no}]{opt fvlab:el}}display or suppress factor values or labels{p_end}
{synopt :[{cmd:no}]{opt center}}center or right-align item cells{p_end}
{synopt :{cmd:label(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}specify the collection labels{p_end}
{synopt :{cmd:style(}{it:{help filename}}[{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt :{cmd:warn}}show {cmd:collect} warnings{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}{cmd:warn} does not appear in the dialog box.

{synoptset 39}{...}
{marker colheader}{...}
{synopthdr:column_header}
{synoptline}
{synopt :{cmd:depvar}}show dependent variable name; the default{p_end}
{synopt :{cmd:dvlabel}}show variable label for dependent variable{p_end}
{synopt :{cmd:command}}show command name{p_end}
{synopt :{cmd:title}}show command title{p_end}
{synopt :{cmd:estimates}}show estimates name{p_end}
{synopt :{cmd:index}}show result set index{p_end}
{synoptline}

{marker cstatopts}{...}
{synopthdr:cstat_opts}
{synoptline}
{synopt :{opth label:(strings:string)}}specify coefficient statistic label{p_end}
{synopt :{cmd:font(}[{help etable##fontfamily:{it:fontfamily}}][{cmd:,} {help etable##fontopts:{it:font_opts}}]{cmd:)}}specify font style{p_end}
{synopt :{opth smcl:(etable##smcl:smcl)}}specify formatting for SMCL files{p_end}
{synopt :{opth latex:(etable##latex:latex)}}specify LaTeX macro{p_end}
{synopt :{opth shading:(etable##sspec:sspec)}}set background color, foreground color, and fill pattern{p_end}
{synopt :{opth nformat:(%fmt)}}specify numeric format{p_end}
{synopt :{opth sformat:(etable##sfmt:sfmt)}}specify string format{p_end}
{synopt :{opt cidelimiter(char)}}use character as delimiter for confidence interval limits{p_end}
{synopt :{opt cridelimiter(char)}}use character as delimiter for credible interval limits{p_end}
{synoptline}

{marker mstatopts}{...}
{synopthdr:mstat_opts}
{synoptline}
{synopt :{opth label:(strings:string)}}specify model statistic label{p_end}
{synopt :{cmd:font(}[{help etable##fontfamily:{it:fontfamily}}][{cmd:,} {help etable##fontopts:{it:font_opts}}]{cmd:)}}specify font style{p_end}
{synopt :{opth smcl:(etable##smcl:smcl)}}specify formatting for SMCL files{p_end}
{synopt :{opth latex:(etable##latex:latex)}}specify LaTeX macro{p_end}
{synopt :{opth shading:(etable##sspec:sspec)}}set background color, foreground color, and fill pattern{p_end}
{synopt :{opth nformat(%fmt)}}specify numeric format{p_end}
{synopt :{opth sformat:(etable##sfmt:sfmt)}}specify string format{p_end}
{synoptline}

{marker fontopts}{...}
{synopthdr:font_opts}
{synoptline}
{synopt :{cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}}specify font size{p_end}
{synopt :{opth color:(etable##color:color)}}specify font color{p_end}
{synopt :{opth variant:(etable##variant:variant)}}specify font variant and capitalization{p_end}
{synopt :[{cmd:no}]{cmd:bold}}specify whether to format statistic as bold{p_end}
{synopt :[{cmd:no}]{cmd:italic}}specify whether to format statistic as italic{p_end}
{synopt :[{cmd:no}]{cmd:strikeout}}specify whether to strike out statistic{p_end}
{synopt :{opth underline:(etable##upattern:upattern)}}specify whether to underline statistic{p_end}
{synoptline}

{marker starsopts}{...}
{synopthdr:stars_opts}
{synoptline}
{synopt :{opth attach:(etable##cstat:cstat)}}attach star labels to coefficient statistic {it:cstat}{p_end}
{synopt :{opt inc:reasing}}compose stars note with increasing {it:p}-values; the default{p_end}
{synopt :{opt dec:reasing}}compose stars note with decreasing {it:p}-values{p_end}
{synopt :{opth pvname:(strings:string)}}{it:p}-value name for stars note{p_end}
{synopt :{opt delimiter(char)}}use character as delimiter for labels in stars note{p_end}
{synopt :{opth nformat(%fmt)}}numeric format for stars note{p_end}
{synopt :{opth prefix:(strings:string)}}prefix for stars note{p_end}
{synopt :{opth suffix:(strings:string)}}suffix for stars note{p_end}
{synopt :{opt clear}}remove previous star properties{p_end}
{synoptline}

{marker textstyles}{...}
{synopthdr:text_styles}
{synoptline}
{synopt :{cmd:font(}[{help etable##fontfamily:{it:fontfamily}}][{cmd:,} {help etable##textopts:{it:text_opts}}]{cmd:)}}specify font style{p_end}
{synopt :{opth smcl:(etable##smcl:smcl)}}specify formatting for SMCL files{p_end}
{synopt :{opth latex:(etable##latex:latex)}}specify LaTeX macro{p_end}
{synopt :{opth shading:(etable##sspec:sspec)}}set background color, foreground color, and fill pattern{p_end}
{synoptline}

{marker textopts}{...}
{synopthdr:text_opts}
{synoptline}
{synopt :{cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}}specify font size{p_end}
{synopt :{opth color:(etable##color:color)}}specify font color{p_end}
{synopt :{opth variant:(etable##variant:variant)}}specify font variant and capitalization{p_end}
{synopt :[{cmd:no}]{cmd:bold}}specify whether to format statistic as bold{p_end}
{synopt :[{cmd:no}]{cmd:italic}}specify whether to format statistic as italic{p_end}
{synopt :[{cmd:no}]{cmd:strikeout}}specify whether to strike out statistic{p_end}
{synopt :[{cmd:no}]{cmd:underline}}specify whether to underline statistic{p_end}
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
{synopt :{opth as:(etable##fileformat:fileformat)}}specify document type{p_end}
{synopt :{opt replace}}overwrite existing file{p_end}
{synopt :{help etable##docx_options:{it:docx_options}}}available when exporting to {cmd:.docx} files{p_end}
{synopt :{help etable##html_options:{it:html_options}}}available when exporting to {cmd:.html} files{p_end}
{synopt :{help etable##pdf_options:{it:pdf_options}}}available when exporting to {cmd:.pdf} files{p_end}
{synopt :{help etable##excel_options:{it:excel_options}}}available when exporting to {cmd:.xls} and {cmd:.xlsx} files{p_end}
{synopt :{help etable##tex_options:{it:tex_options}}}available when exporting to {cmd:.tex} files{p_end}
{synopt :{help etable##smcl_option:{it:smcl_option}}}available when exporting to {cmd:.smcl} files{p_end}
{synopt :{help etable##txt_option:{it:txt_option}}}available when exporting to {cmd:.txt} files{p_end}
{synopt :{help etable##md_option:{it:md_option}}}available when exporting to {cmd:.markdown} and {cmd:.md} files{p_end}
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
{help etable##app_upattern:{it:Appendix}}.
For example, {cmd:underline(none)} removes the underline from the statistic,
and {cmd:underline(single)} underlines the statistic.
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
{help etable##app_fpattern:{it:Appendix}}.

{marker color}{...}
{phang}
{it:bgcolor}, {it:fgcolor}, and {it:color}  may be one of the colors 
listed in the
{help etable##app_colors:{it:Appendix}};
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
{bf:Statistics > Summaries, tables, and tests > Table of estimation results}


{marker description}{...}
{title:Description}

{pstd}
The {cmd:etable} command allows you to easily create a table of
estimation results and export it to a variety of file types.
You can create a table complete with a title, notes, stars
for indicating significant results, and more.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R etableQuickstart:Quick start}

        {mansection R etableRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{marker namelist}{...}
{phang}
{opt estimates(namelist)} specifies the estimation results to be included in
the table.  These are the names specified with {helpb estimates store}.  By
default, {cmd:etable} creates a table with the active estimation results.

{phang}
{opt margins} creates a table with the results of the immediately preceding  
{opt margins} command.

{phang}
{opt replay} specifies that {opt etable} redisplay the table without
consuming results.

{phang}
{opt column(column_header)} specifies the content to be used in the column
headers.  {it:column_header} may be {cmd:depvar}, {cmd:dvlabel}, {cmd:command},
{cmd:title}, {cmd:estimates}, or {cmd:index}.

{phang2}
{cmd:depvar} specifies that {cmd:etable} use the dependent variable name for
the column headers.  This name is obtained from the {cmd:eclass} macro
{cmd:e(depvar)}.  Note that this macro may contain multiple names after
fitting a multivariate model.

{phang2}
{cmd:dvlabel} specifies that {cmd:etable} use the variable label for the
dependent variable name for the column headers.  {cmd:etable} uses the
variable label associated with the variable name in the {cmd:eclass} macro
{cmd:e(depvar)}.  If the variable does not have a variable label, the variable
name will be used.  {cmd:column(dvlabel)} will not be helpful when the
estimation command stores multiple names in {cmd:e(depvar)}.

{phang2}
{cmd:command} specifies that {cmd:etable} use the command name for the column
headers.  This name is obtained from the {cmd:eclass} macro {cmd:e(cmd)}.

{phang2}
{cmd:title} specifies that {cmd:etable} use the command title for the
column headers.  This title is obtained from the {cmd:eclass} macro
{cmd:e(title)}.

{phang2}
{cmd:estimates} specifies that {cmd:etable} use the name given to previously
stored estimation results for the column headers; these are the names specified
with {cmd:estimates} {cmd:store}.

{phang2}
{cmd:index} specifies that {cmd:etable} use the result set index for the column
headers.

{marker cname}{...}
{phang}
{opt name(cname)} specifies the collection from which estimation
results will be obtained, instead of the current collection.
The default is {cmd:name(ETable)}.

{phang}
{cmd:append} specifies that {cmd:etable} append the results into the
collection named in {cmd:name()}.

{phang}
{cmd:replace} permits {cmd:etable} to overwrite the existing collection.  This
option is implied for {cmd:name(ETable)} when {cmd:append} and {cmd:replay} are
not specified.

{dlgtab:Coefficients}

{marker coeflist}{...}
{phang}
{opt keep(coeflist)} specifies the coefficients to be included in the
table and the order in which to display them.  Names are separated from each 
other by blanks.  The default is to display all coefficients.

{marker cstatopts}{...}
{phang}
{cmd:cstat(}{it:cstat}[{cmd:,} {it:cstat_opts}]{cmd:)} specifies the
coefficient statistic to be included in the table.
Optionally, you may specify the label and style for this statistic.
{cmd:cstat()} may be repeated to request multiple coefficient
statistics.

{pmore}
The default is to display the coefficients ({cmd:_r_b}) and
their standard errors ({cmd:_r_se}), both formatted to three
decimals.  Standard errors are enclosed in parentheses.

{pmore}
Available coefficient statistics are

{marker cstat}{...}
{p2col 11 28 30 2:{it:cstat}}Description{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt _r_b}}coefficients reported by estimation{p_end}
{p2col 11 28 30 2:{opt _r_se}}standard errors of {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z}}test statistics for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z_abs}}absolute values of {cmd:_r_z}{p_end}
{p2col 11 28 30 2:{opt _r_p}}{it:p}-values for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_lb}}lower bounds of confidence intervals (CIs) for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ub}}upper bounds of CIs for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ci}}CIs for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_crlb}}lower bounds of credible intervals for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_crub}}upper bounds of credible intervals for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{opt _r_cri}}credible intervals of Bayesian estimates{p_end}
{p2col 11 28 30 2:{opt _hide}}hide coefficient statistics{p_end}
{p2line 10 2}

{phang2}
{it:cstat_opts} are
{opth label:(strings:string)},
{cmd:font(}[{it:fontfamily}][{cmd:,} {it:font_opts}]{cmd:)},
{opth smcl:(etable##smcl:smcl)},
{opth latex:(etable##latex:latex)},
{opth shading:(etable##sspec:sspec)},
{opth nformat(%fmt)},
{opth sformat:(etable##sfmt:sfmt)},
{opt cidelimiter(char)}, and 
{opt cridelimiter(char)}.

{phang3}
{opth label:(strings:string)} is used to modify the label for the specified
coefficient statistic.

{phang3}
{cmd:font(}[{it:fontfamily}][{cmd:,}
        {cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
	{opth color:(etable##color:color)}
	{opth variant:(etable##variant:variant)}
	[{cmd:no}]{cmd:bold}
	[{cmd:no}]{cmd:italic}
	[{cmd:no}]{cmd:strikeout}
	[{cmd:no}]{cmd:underline}
	{opt underline(upattern)}]{cmd:)}
specifies the font style for the coefficient statistic.
These font style properties are applicable when exporting the table to
Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files, unless otherwise
specified.

{p 16 20 2}
{it:fontfamily} specifies a valid font family.  This font style property is
applicable when publishing items from a collection to Microsoft Word,
Microsoft Excel, PDF, and HTML files.

{p 16 20 2}
{cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{p 16 20 2}
{opth color:(etable##color:color)} specifies the text color.

{p 16 20 2}
{opth variant:(etable##variant:variant)} specifies the font variant and
capitalization.

{p 16 20 2}
{opt bold} and {opt nobold} specify the font weight.  {opt bold} changes the
font weight to bold; {opt nobold} changes the font weight back to normal.

{p 16 20 2}
{opt italic} and {opt noitalic} specify the font style.  {opt italic} changes
the font style to italic; {opt noitalic} changes the font style back to
normal.

{p 16 20 2}
{opt strikeout} and {opt nostrikeout} specify whether to add a strikeout mark
to the coefficient statistic.  {opt strikeout} adds a strikeout mark to the
statistic; {opt nostrikeout} changes the statistic back to normal.

{p 16 20 2}
{opth underline:(etable##upattern:upattern)}, {opt underline}, and
{opt nounderline} specify how to underline the coefficient statistic.

{p 16 16 2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing to
HTML files.

{phang3}
{opth smcl:(etable##smcl:smcl)} specifies how to render the statistic value
for SMCL output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang3}
{opth latex:(etable##latex:latex)} specifies how to render the statistic value
for LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang3}
{opth shading:(etable##sspec:sspec)} sets the background color, foreground
color, and fill pattern.  The background color is applicable when exporting
the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files.  The
foreground color and fill pattern are applicable when exporting the table to
Microsoft Word and Microsoft Excel.

{phang3}
{opth nformat:(%fmt)} applies the Stata numeric format {cmd:%}{it:fmt} to
the coefficient statistic.

{phang3}
{opth sformat:(etable##sfmt:sfmt)} applies a string format to the coefficient
statistic.

{phang3}
{opt cidelimiter(char)} changes the delimiter between confidence
interval limits for coefficient statistic {cmd:_r_ci}.
The default is {cmd:cidelimiter(" ")}.

{phang3}
{opt cridelimiter(char)} changes the delimiter between credible
interval limits for coefficient statistic {cmd:_r_cri}.
The default is {cmd:cridelimiter(" ")}.

{dlgtab:Model}

{marker mstat}{...}
{marker mstatopts}{...}
{phang}
{cmd:mstat(}{it:mstat}[{cmd:,} {it:mstat_opts}]{cmd:)}
specifies the model statistics to be included in the table.

{phang2}
{it:mstat} may be a {it:result identifier} or a {it:named expression}.
{cmd:mstat()} may be repeated to request multiple model statistics.  The
default is to display the number of observations, with zero decimal digits.

{phang3}
{it:result identifier} is one of the following:

{p2col 15 28 30 2:Identifier}Result{p_end}
{p2line 14 2}
{p2col 15 28 30 2:{opt N}}number of observations{p_end}
{p2col 15 28 30 2:{opt aic}}Akaike's information criterion{p_end}
{p2col 15 28 30 2:{opt bic}}Schwarz's Bayesian information criterion{p_end}
{p2col 15 28 30 2:{opt F}}{it:F} statistic{p_end}
{p2col 15 28 30 2:{opt chi2}}chi-squared{p_end}
{p2col 15 28 30 2:{opt ll}}log likelihood of fitted model{p_end}
{p2col 15 28 30 2:{opt r2}}R-squared{p_end}
{p2col 15 28 30 2:{opt r2_a}}adjusted R-squared{p_end}
{p2col 15 28 30 2:{opt rank}}rank of fitted model{p_end}
{p2col 15 28 30 2:{opt scalar}}any {cmd:e()} scalar{p_end}
{p2col 15 28 30 2:{opt _hide}}hide model statistics{p_end}
{p2line 14 2}

{phang3}
{it:named expression} is specified as {it:name} {cmd:=} {it:exp}, where
{it:name} may be any valid Stata name and {it:exp} is a scalar expression,
typically an expression that involves one or more scalars in {cmd:e()}.  For
example, {cmd:aic=(-2*e(ll) + 2*e(rank))}.

{phang2}
{it:mstat_opts} are
{opth label:(strings:string)},
{cmd:font(}[{it:fontfamily}] [{cmd:,} {it:font_opts}]{cmd:)}, 
{opth smcl:(etable##smcl:smcl)},
{opth latex:(etable##latex:latex)},
{opth shading:(etable##sspec:sspec)},
{opth nformat:(%fmt)},
and
{opth sformat:(etable##sfmt:sfmt)}.

{phang3}
{opth label:(strings:string)} is used to modify the label for the specified
model statistic.

{phang3}
{cmd:font(}[{it:fontfamily}][{cmd:, size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
	{opth color:(etable##color:color)}
	{opth variant:(etable##variant:variant)}
	[{cmd:no}]{cmd:bold}
	[{cmd:no}]{cmd:italic}
	[{cmd:no}]{cmd:strikeout}
	[{cmd:no}]{cmd:underline}
	{opt underline(upattern)}]{cmd:)}
specifies the font style for the model statistic.
These font style properties are applicable when exporting the table to
Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files, unless otherwise
specified.

{p 16 20 2}
{it:fontfamily} specifies a valid font family.  This font style property is
applicable when publishing items from a collection to Microsoft Word,
Microsoft Excel, PDF, and HTML files.

{p 16 20 2}
{cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{p 16 20 2}
{opth color:(etable##color:color)} specifies the text color.

{p 16 20 2}
{opth variant:(etable##variant:variant)} specifies the font variant and
capitalization.

{p 16 20 2}
{opt bold} and {opt nobold} specify the font weight.
{opt bold} changes the font weight to bold; {opt nobold} changes the
font weight back to normal.

{p 16 20 2}
{opt italic} and {opt noitalic} specify the font style.
{opt italic} changes the font style to italic; {opt noitalic} changes
the font style back to normal.

{p 16 20 2}
{opt strikeout} and {opt nostrikeout} specify whether to add a strikeout
mark to the model statistic.
{opt strikeout} adds a strikeout mark to the statistic; 
{opt nostrikeout} changes the text back to normal.

{p 16 20 2}
{opth underline:(etable##upattern:upattern)},
{opt underline}, and {opt nounderline} specify how to underline the
model statistic.

{p 16 16 2}
Only one of {cmd:strikeout} or {cmd:underline} is allowed when publishing to
HTML files.

{phang3}
{opth smcl:(etable##smcl:smcl)} specifies how to render the statistic value
for SMCL output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang3}
{opth latex:(etable##latex:latex)} specifies how to render the statistic value
for LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang3}
{opth shading:(etable##sspec:sspec)}
sets the background color, foreground color, and fill pattern.

{phang3}
{opth nformat:(%fmt)} applies the Stata numeric format {cmd:%}{it:fmt} to
the model statistic.

{phang3}
{opth sformat:(etable##sfmt:sfmt)} applies a string format to the model
statistic.

{dlgtab:Equations}

{marker eqlist}{...}
{phang}
{opt equations(eqlist)} specifies the equations to be included in
the table and the order in which they are reported.

{phang}
{cmd:eqrecode(}{it:oldeq} {cmd:=} {it:neweq}{cmd:)} changes the equation name
from {it:oldeq} to {it:neweq}.  {cmd:eqrecode()} may be repeated to recode
multiple equations.

{phang}
{opt showeq} and {opt noshoweq} specify whether equations should be
displayed.  {opt showeq} displays the equations; {opt noshoweq}
suppresses the equations.

{dlgtab:Stars}

{marker starspec}{...}
{phang}
{cmd:stars(}[{it:#1} "{it:label1}"
	[{it:#2} "{it:label2}"
	[{it:#3} "{it:label3}"
	[{it:#4} "{it:label4}"
	[{it:#5} "{it:label5}"]]]]]
             [{cmd:,} {it:stars_opts}]{cmd:)}
manages the display of stars for indicating the significance of results.

{pmore}
The default is {cmd:stars(.05 "*" .01 "**", attach(_r_b))}, which will
display one star ({cmd:*}) for {it:p}-values less than 0.05 and two stars
({cmd:**}) for {it:p}-values less than 0.01; the stars will be attached to
the coefficients ({cmd:_r_b}).

{marker starsopts}{...}
{phang2}
{it:stars_opts} are
{opth attach:(etable##cstat:cstat)},  
{opt increasing},
{opt decreasing},
{opth pvname:(strings:string)},
{opt delimiter(char)},
{opth nformat:(%fmt)},
{opth prefix:(strings:string)},
{opth suffix:(strings:string)},
and {opt clear}.

{phang3}
{opth attach:(etable##cstat:cstat)} specifies that the star labels be attached
to coefficient statistic {it:cstat}.  The default is {cmd:attach(_r_b)}.

{phang3}
{cmd:increasing} and {cmd:decreasing} control the order of {it:p}-values in
the stars note.

{p 16 20 2}
{cmd:increasing} specifies that the stars note be composed with
increasing {it:p}-values.  This is the default.

{p 16 20 2}
{cmd:decreasing} specifies that the stars note be composed with
decreasing {it:p}-values.

{phang3}
{opth pvname:(strings:string)} specifies the name for the {it:p}-value in the
stars note that is displayed with {cmd:showstarsnote}.  The default is
{cmd:pvname(p)}.

{phang3}
{opt delimiter(char)} changes the delimiter between labels in the stars note.
The default is {cmd:cridelimiter(",")}.

{phang3}
{opth nformat:(%fmt)} specifies the numeric format for the numbers displayed
in the stars note.  The default is {cmd:nformat(%9.0g)}.

{phang3}
{opth prefix:(strings:string)} adds a prefix to the stars note.

{phang3}
{opth suffix:(strings:string)} adds a suffix to the stars note.

{phang3}
{opt clear} removes existing star properties.

{phang}
{opt showstars} and {opt noshowstars} specify whether star labels should
be displayed.  {opt showstars} displays star labels; {opt noshowstars}
suppresses the star labels.

{phang}
{opt showstarsnote} and {opt noshowstarsnote} specify whether to display
the note explaining what the star labels represent.
{opt showstarsnote} displays the note; {opt noshowstarsnote} suppresses
the note.

{pmore}
{opt showstarsnote} is ignored if {opt noshowstars} is in effect.

{dlgtab:Title}

{phang}
{opth title:(strings:string)} adds the text {it:string} as a title to the
table.

{phang}
{opt titlestyles(text_styles)} changes the style for the table title.
{it:text_styles} are the following:

{phang2}
{cmd:font(}[{it:fontfamily}][{cmd:,} {cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
	{opth color:(etable##color:color)}
	{opth variant:(etable##variant:variant)}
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
{cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{phang3}
{opth color:(etable##color:color)} specifies the text color.

{phang3}
{opth variant:(etable##variant:variant)} specifies the font variant and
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
{opth smcl:(etable##smcl:smcl)} specifies how to render the table title for
SMCL output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang2}
{opth latex:(etable##latex:latex)} specifies how to render the table title for
LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang2}
{opth shading:(etable##sspec:sspec)} sets the background color, foreground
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
        {cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
	{opth color:(etable##color:color)}
	{opth variant:(etable##variant:variant)}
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
{cmd:size(}{it:#} [{help etable##unit:{it:unit}}]{cmd:)}
specifies the font size as a number optionally followed by units.
This font style property is applicable when publishing items from a collection
to Microsoft Word, Microsoft Excel, PDF, and HTML files.

{phang3}
{opth color:(etable##color:color)} specifies the text color.

{phang3}
{opth variant:(etable##variant:variant)} specifies the font variant and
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
{opth smcl:(etable##smcl:smcl)} specifies how to render the table notes for
SMCL output.  This style property is applicable only when publishing items
from a collection to a SMCL file.

{phang2}
{opth latex:(etable##latex:latex)} specifies how to render the table notes for
LaTeX output.  This style property is applicable only when publishing items
from a collection to a LaTeX file.

{phang2}
{opth shading:(etable##sspec:sspec)} sets the background color, foreground
color, and fill pattern.   The background color is applicable when exporting
the table to Microsoft Word, Microsoft Excel, PDF, HTML, and LaTeX files.  The
foreground color and fill pattern are applicable when exporting the table to
Microsoft Word and Microsoft Excel.

{dlgtab:Export}

{* The use of {space} and {pmore2} is a hack to get the option line to display properly. *}{...}
{marker exportopts}{...}
{space 4}{cmd:export(}{it:{help filename}}{char 46}{help etable##suffix:{it:suffix}}[{cmd:,} {it:export_opts}]{cmd:)}
{pmore}
exports the table to the specified file.  {it:export_opts} are the following:

{phang2}
{opth as:(etable##fileformat:fileformat)} 
specifies the file format to which the table is to be exported.
This option is rarely specified because, by default, {cmd:etable}
determines the format from the suffix of the file being created.

{phang2}
{cmd:replace} permits {cmd:etable} to overwrite an existing file.

{phang2}
{cmd:noisily} specifies that {cmd:etable} show the commands used to export the
table to Microsoft Word, Microsoft Excel, and PDF files.  The {cmd:putdocx},
{cmd:putexcel}, or {cmd:putpdf} command used to export the table will be
displayed.

{phang2}
{cmd:dofile(}{it:{help filename}}[{cmd:, replace}]{cmd:)} specifies that
{cmd:etable} save to {it:filename} the commands used to export the table to
Microsoft Word, Microsoft Excel, and PDF files.

{pmore2}
If {it:filename} already exists, it can be overwritten by specifying
{cmd:replace}.  If {it:filename} is specified without an extension, {cmd:.do}
is assumed.

{phang2}
{cmd:append} specifies that {cmd:etable} append the table to an existing file.

{pmore2}
This option is applicable when you export the table to an HTML, a LaTeX, a
SMCL, a {cmd:txt}, or a Markdown file.  When you export to HTML and LaTeX
files, the {cmd:append} option implies the {cmd:tableonly} option.
Furthermore, when you export to HTML files, if the target CSS file already
exists, {cmd:etable} will also append to it.

{phang2}
{cmd:tableonly} specifies that only the table be exported to the specified
HTML or LaTeX document.  By default, {cmd:etable} produces complete HTML and
LaTeX documents.

{pmore2}
When you export to an HTML file, if the {cmd:cssfile()} option is not
specified, a CSS filename is constructed from {it:filename}, with the
extension replaced with {cmd:.css}.

{phang2}
{opt cssfile(cssfile)} specifies that {cmd:etable} define the styles in
{it:cssfile} instead of {it:filename} when you export to HTML.

{phang2}
{opt prefix(prefix)} specifies that {cmd:etable} use {it:prefix} to identify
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
{cmd:noopen} prevents {cmd:putexcel} from opening the Excel file in memory for
modification.  It does not appear on the dialog box.  For more information
about this option, see {manhelp putexcel RPT}.  This option is necessary only
when you need to force {cmd:etable} to produce do-files as it did when
{cmd:etable} was first introduced in Stata 17.

{dlgtab:Options}

{phang}
{cmd:varlabel} and {cmd:novarlabel} specify whether variable labels should be
displayed.  {cmd:varlabel} displays variable labels; {cmd:novarlabel} displays
variable names.

{phang}
{cmd:fvlabel} and {cmd:nofvlabel} specify whether value labels should be
displayed.  {cmd:fvlabel} displays value labels; {cmd:nofvlabel} displays
the values of the factor variable.

{phang}
{cmd:center} and {cmd:nocenter} specify how item cells are horizontally
aligned.  {cmd:center} specifies that item cells are centered; {cmd:nocenter}
specifies that item cells are right-aligned.

{phang}
{cmd:label(}{it:{help filename}}[{cmd:, replace}]{cmd:)} specifies the
{it:filename} containing the collection labels to use for your table.
Labels in {it:filename} will be loaded for the table, and default labels will
be used for any labels not specified in {it:filename}.

{pmore}
If you prefer to replace the labels used by {cmd:etable} with those
specified in {it:filename}, specify {cmd:replace}.  The {cmd:etable} labels
will be discarded, and only the labels in {it:filename} will be applied.

{phang}
{cmd:style(}{it:{help filename}}[{cmd:, override}]{cmd:)} specifies the
{it:filename} containing the collection styles to use for your table.
This might be a style you saved with {helpb collect style save} or a
{help predefined style} shipped with Stata.  The {cmd:etable} collection
styles will be discarded, and only the collection styles in {it:filename} will
be applied.  Note that the layout specification saved in {it:filename} will
not be applied; {cmd:etable} will always use its predefined layout.

{pmore}
If you prefer the {cmd:etable} collection styles but also want to apply any
styles in {it:filename}, specify {cmd:override}.  If there are conflicts
between the default collection styles and those in {it:filename}, the ones in
{it:filename} will take precedence.

{pmore}
The default is to use only the collection styles set in {cmd:c(etable_style)};
see {manhelp set_etable_style TABLES:set etable_style}.

{pstd}
The following option is available with {cmd:etable} but is not
shown in the dialog box:

{phang}
{cmd:warn} specifies that {cmd:etable} display warnings from {cmd:collect}.
By default, these warnings are suppressed.


{marker examples}{...}
{title:Examples: table of regression coefficients and standard errors}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lbw}{p_end}
{phang2}{cmd:. regress bwt age lwt i.smoke i.ptl}{p_end}

{pstd}Create a table with coefficients, standard errors, and the number of
observations{p_end}
{phang2}{cmd:. etable}{p_end}

{pstd}Same as above, but display the standard errors to 2 decimal places{p_end}
{phang2}{cmd:. etable, cstat(_r_b) cstat(_r_se, nformat(%7.2f))}{p_end}

{pstd}Same as above, but also display stars for significance and a note
indicating what the stars represent{p_end}
{phang2}{cmd:. etable, cstat(_r_b) cstat(_r_se, nformat(%7.2f)) showstars showstarsnote}{p_end}

{pstd}Same as above, but add the title "My title"{p_end}
{phang2}{cmd:. etable, cstat(_r_b) cstat(_r_se, nformat(%7.2f)) showstars showstarsnote title("My title")}{p_end}


{title:Examples: table comparing regression results}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lbw}{p_end}
{phang2}{cmd:. regress bwt age lwt}{p_end}
{phang2}{cmd:. estimates store model1}{p_end}
{phang2}{cmd:. regress bwt age lwt i.smoke i.ptl}{p_end}
{phang2}{cmd:. estimates store model2}{p_end}

{pstd}Create a table with coefficients, standard errors, number 
of observations, and R-squared from estimates stored
as {cmd:model1} and {cmd:model2}{p_end}
{phang2}{cmd:. etable, estimates(model1 model2) mstat(N) mstat(r2)}{p_end}

{pstd}Same as above, but use the index of results for the column headers{p_end}
{phang2}{cmd:. etable, estimates(model1 model2) mstat(N) mstat(r2) column(index)}{p_end}

{pstd}Same as above, but also export the table to {bf:myreg.tex}{p_end}
{phang2}{cmd:. etable, estimates(model1 model2) mstat(N) mstat(r2) column(index) export(myreg.tex)}{p_end}


{title:Examples: table with results from margins}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lbw}{p_end}
{phang2}{cmd:. logistic low age lwt i.smoke i.ht}{p_end}
{phang2}{cmd:. margins smoke ht}{p_end}

{pstd}Create a table with the average predicted probabilities and 
confidence intervals estimated by {cmd:margins}{p_end}
{phang2}{cmd:. etable, margins cstat(_r_b) cstat(_r_ci)}{p_end}

{pstd}Same as above, but use a comma as the delimiter between confidence
interval limits and hide the number of observations{p_end}
{phang2}{cmd:. etable, margins cstat(_r_b) cstat(_r_ci, cidelimiter(,)) mstat(_hide)}{p_end}


INCLUDE help app_color
