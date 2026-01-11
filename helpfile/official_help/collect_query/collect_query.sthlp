{smcl}
{* *! version 1.0.2  05apr2022}{...}
{vieweralsosee "[TABLES] collect query" "mansection TABLES collectquery"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style autolevels" "help collect style autolevels"}{...}
{vieweralsosee "[TABLES] collect style column" "help collect style column"}{...}
{vieweralsosee "[TABLES] collect style row" "help collect style row"}{...}
{viewerjumpto "Syntax" "collect_query##syntax"}{...}
{viewerjumpto "Description" "collect_query##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_query##linkspdf"}{...}
{viewerjumpto "Option" "collect_query##option"}{...}
{viewerjumpto "Examples" "collect_query##examples"}{...}
{viewerjumpto "Stored results" "collect_query##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[TABLES] collect query} {hline 2}}Query collection style properties{p_end}
{p2col:}({mansection TABLES collectquery:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Query automatic levels for a dimension

{p 8 16 2}
{cmd:collect query autolevels}
{it:dim}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query row header style properties

{p 8 16 2}
{cmd:collect query row}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query column header style properties

{p 8 16 2}
{cmd:collect query column}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query table header style properties

{p 8 16 2}
{cmd:collect query table}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query dimension header style properties

{p 8 16 2}
{cmd:collect query header} 
[{it:dim} [{it:level}]]
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for HTML files

{p 8 16 2}
{cmd:collect query html}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for Microsoft Word files

{p 8 16 2}
{cmd:collect query putdocx}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for PDF files

{p 8 16 2}
{cmd:collect query putpdf}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for LaTeX files

{p 8 16 2}
{cmd:collect query tex}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for displaying base levels

{p 8 16 2}
{cmd:collect query showbase}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for displaying empty cells

{p 8 16 2}
{cmd:collect query showempty}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for displaying omitted coefficients

{p 8 16 2}
{cmd:collect query showomit}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query cell appearance styles

{p 8 16 2}
{cmd:collect query cell} [{it:tag}] 
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection style for intercept position

{p 8 16 2}
{cmd:collect query _cons}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for identifying significant results 

{p 8 16 2}
{cmd:collect query stars}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for table titles 

{p 8 16 2}
{cmd:collect query title}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection styles for table notes

{p 8 16 2}
{cmd:collect query notes}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection composite results

{p 8 16 2}
{cmd:collect query composite}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{pstd}
Query collection composite result definition

{p 8 16 2}
{cmd:collect query composite} {it:clevel}
[{cmd:,} {opth name:(collect_query##cname:cname)}]


{marker cname}{...}
{pstd}
where {it:cname} is a collection name,
{it:dim} is a dimension in the specified collection,
{it:level} is a level of the specified dimension,
{it:clevel} is a composite result,
and
{it:tag} identifies cells in the table.
{it:tag} is one or more {it:dim}{cmd:[}{it:level}{cmd:]} joined
by {it:#}.


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:query} displays the settings of various collection
parameters.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectqueryQuickstart:Quick start}

        {mansection TABLES collectqueryRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{opt name(cname)} specifies the collection for which settings should be
displayed. By default, settings are displayed for the current collection.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. collect style use table-1, replace}{p_end}


{pstd}Check whether base levels will be displayed for main effects,
interactions, or neither{p_end}

{phang2}{cmd:. collect query showbase}{p_end}


{pstd}For dimension {cmd:result}, check whether the dimension name, label, 
or neither will be displayed in table headers. Also, check whether values 
or labels for the levels of this dimension will be displayed or hidden from the
table headers.{p_end}

{phang2}{cmd:. collect query header result}{p_end}


{pstd}Check whether row header elements will be stacked in a single column or in
separate columns, what delimiter will be used for interaction terms, and other
row header style properties.{p_end}

{phang2}{cmd:. collect query row}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:query} {cmd:autolevels} stores the following in {cmd:s()}:

{synoptset 25 tabbed}{...}
{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(dimname)}}name of dimension{p_end}
{synopt :{cmd:s(levels)}}levels of dimension to be automatically
displayed{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:row} after {cmd:collect} {cmd:style} {cmd:row} 
{cmd:split} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(span)}}{cmd:true} or {cmd:false}{p_end}
{synopt :{cmd:s(position)}}{cmd:left} or {cmd:right}{p_end}
{synopt :{cmd:s(dups)}}{cmd:repeat}, {cmd:first}, or {cmd:center}{p_end}
{synopt :{cmd:s(spacer)}}{cmd:on} or {cmd:off}; whether a blank line is added
between stacked row dimensions{p_end}
{synopt :{cmd:s(binder)}}binder used to separate factor variables from their
levels{p_end}
{synopt :{cmd:s(nobinder)}}{cmd:on} or {cmd:off}; whether to bind factor
variables and their levels{p_end}
{synopt :{cmd:s(bardelimiter)}}delimiter for interaction terms containing the
{cmd:|} symbol{p_end}
{synopt :{cmd:s(atdelimiter)}}delimiter for interaction terms containing the
{cmd:@} symbol{p_end}
{synopt :{cmd:s(delimiter)}}delimiter for interaction terms composed in a
single cell{p_end}
{synopt :{cmd:s(nodelimiter)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(arrangement)}}{cmd:split}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:row} after {cmd:collect} {cmd:style} {cmd:row}
{cmd:stack} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(abbreviate)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(truncate)}}{cmd:tail}, {cmd:middle}, or {cmd:head}{p_end}
{synopt :{cmd:s(wrap)}}{it:#} of lines allowed for long headers, {cmd:0} if not
specified{p_end}
{synopt :{cmd:s(wrapon)}}{cmd:word} or {cmd:length}{p_end}
{synopt :{cmd:s(length)}}maximum display length for stacked headers{p_end}
{synopt :{cmd:s(indent)}}{cmd:on} or {cmd:off}; whether stacked headers are to be
indented{p_end}
{synopt :{cmd:s(spacer)}}{cmd:on} or {cmd:off}; whether a blank line is added
between stacked row dimensions{p_end}
{synopt :{cmd:s(binder)}}binder used to separate factor variables from their
levels{p_end}
{synopt :{cmd:s(nobinder)}}{cmd:on} or {cmd:off}; whether to bind factor variables
and their levels{p_end}
{synopt :{cmd:s(bardelimiter)}}delimiter for interaction terms containing the
{cmd:|} symbol{p_end}
{synopt :{cmd:s(atdelimiter)}}delimiter for interaction terms containing the
{cmd:@} symbol{p_end}
{synopt :{cmd:s(delimiter)}}delimiter for interaction terms composed in a single
cell{p_end}
{synopt :{cmd:s(nodelimiter)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(arrangement)}}{cmd:stack}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:column} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(width)}}{cmd:asis} or {cmd:equal}{p_end}
{synopt :{cmd:s(extraspace)}}{it:#} of spaces used to pad columns{p_end}
{synopt :{cmd:s(position)}}{cmd:top} or {cmd:bottom}{p_end}
{synopt :{cmd:s(dups)}}{cmd:repeat}, {cmd:first}, or {cmd:center}{p_end}
{synopt :{cmd:s(binder)}}binder used to separate factor variables from their
levels{p_end}
{synopt :{cmd:s(bardelimiter)}}delimiter for interaction terms containing the
{cmd:|} symbol{p_end}
{synopt :{cmd:s(atdelimiter)}}delimiter for interaction terms containing the
{cmd:@} symbol{p_end}
{synopt :{cmd:s(delimiter)}}delimiter for interaction terms composed in a single
cell{p_end}
{synopt :{cmd:s(nodelimiter)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:table} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(dimbinder)}}delimiter used to separate dimensions from their
levels{p_end}
{synopt :{cmd:s(dimdelimiter)}}delimiter for table headers{p_end}
{synopt :{cmd:s(binder)}}binder used to separate factor variables from their
levels{p_end}
{synopt :{cmd:s(bardelimiter)}}delimiter for interaction terms containing the
{cmd:|} symbol{p_end}
{synopt :{cmd:s(atdelimiter)}}delimiter for interaction terms containing the
{cmd:@} symbol{p_end}
{synopt :{cmd:s(delimiter)}}delimiter for interaction terms composed in a single
cell{p_end}
{synopt :{cmd:s(nodelimiter)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:header} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(dimname)}}name of dimension, if specified{p_end}
{synopt :{cmd:s(dimlevel)}}level of dimension, if specified{p_end}
{synopt :{cmd:s(title)}}{cmd:label}, {cmd:name}, or {cmd:hide}{p_end}
{synopt :{cmd:s(level)}}{cmd:label}, {cmd:value}, or {cmd:hide}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:html} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(useth)}}{cmd:true} or {cmd:false}{p_end}
{synopt :{cmd:s(bcollapse)}}{cmd:true} or {cmd:false}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:putdocx} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(title)}}table title{p_end}
{synopt :{cmd:s(width)}}table width{p_end}
{synopt :{cmd:s(indent)}}table indentation from left margin{p_end}
{synopt :{cmd:s(cellspacing)}}spacing between adjacent cells and edges of the
table{p_end}
{synopt :{cmd:s(halign)}}{cmd:left}, {cmd:right}, or {cmd:center}{p_end}
{synopt :{cmd:s(layout)}}{cmd:fixed}, {cmd:autofitwindow}, or {cmd:autofitcontents}{p_end}
{synopt :{cmd:s(cellmargin_top)}}margin between text and top cell
border{p_end}
{synopt :{cmd:s(cellmargin_bottom)}}margin between text and bottom cell
border{p_end}
{synopt :{cmd:s(cellmargin_left)}}margin between text and left cell
border{p_end}
{synopt :{cmd:s(cellmargin_right)}}margin between text and right cell
border{p_end}
{synopt :{cmd:s(note}{it:#}{cmd:)}}note {it:#}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:putpdf} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(title)}}table title{p_end}
{synopt :{cmd:s(width)}}table width{p_end}
{synopt :{cmd:s(indent)}}table indentation from left margin{p_end}
{synopt :{cmd:s(halign)}}{cmd:left}, {cmd:right}, or {cmd:center}{p_end}
{synopt :{cmd:s(spacing_before)}}spacing before table{p_end}
{synopt :{cmd:s(spacing_after)}}spacing after table{p_end}
{synopt :{cmd:s(note}{it:#}{cmd:)}}note {it:#}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:tex} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(centering)}}{cmd:true} or {cmd:false}{p_end}
{synopt :{cmd:s(begintable)}}{cmd:true} or {cmd:false}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:showbase} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(showbase)}}{cmd:off}, {cmd:factor}, or {cmd:all}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:showempty} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(showempty)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:showomit} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(showomit)}}{cmd:on} or {cmd:off}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:cell} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(cridelimiter)}}delimiter for credible intervals{p_end}
{synopt :{cmd:s(cidelimiter)}}delimiter for confidence intervals{p_end}
{synopt :{cmd:s(sformat)}}string format{p_end}
{synopt :{cmd:s(nformat)}}numeric format{p_end}
{synopt :{cmd:s(valign)}}vertical alignment{p_end}
{synopt :{cmd:s(halign)}}horizontal alignment{p_end}
{synopt :{cmd:s(shading_pattern)}}fill pattern{p_end}
{synopt :{cmd:s(shading_foreground)}}foreground color{p_end}
{synopt :{cmd:s(shading_background)}}background color{p_end}
{synopt :{cmd:s(latex)}}LaTeX macro{p_end}
{synopt :{cmd:s(smcl)}}SMCL directive{p_end}
{synopt :{cmd:s(font_underline)}}underline pattern{p_end}
{synopt :{cmd:s(font_strikeout)}}{cmd:normal} or {cmd:strikeout}{p_end}
{synopt :{cmd:s(font_variant)}}{cmd:allcaps}, {cmd:smallcaps}, or {cmd:normal}{p_end}
{synopt :{cmd:s(font_style)}}whether text is formatted as italic{p_end}
{synopt :{cmd:s(font_weight)}}whether text is formatted as bold{p_end}
{synopt :{cmd:s(font_color)}}font color{p_end}
{synopt :{cmd:s(font_size)}}font size{p_end}
{synopt :{cmd:s(font_family)}}font family{p_end}
{synopt :{cmd:s(dborder_color)}}color for diagonal cell borders{p_end}
{synopt :{cmd:s(dborder_pattern)}}pattern for diagonal cell borders{p_end}
{synopt :{cmd:s(dborder_direction)}}{cmd:down}, {cmd:up}, or {cmd:both}{p_end}
{synopt :{cmd:s(margin_left_width)}}margin between text and left cell border{p_end}
{synopt :{cmd:s(margin_right_width)}}margin between text and right cell border{p_end}
{synopt :{cmd:s(margin_top_width)}}margin between text and top cell border{p_end}
{synopt :{cmd:s(margin_bottom_width)}}margin between text and bottom cell border{p_end}
{synopt :{cmd:s(border_left_color)}}color for left cell borders{p_end}
{synopt :{cmd:s(border_left_pattern)}}pattern for left cell borders{p_end}
{synopt :{cmd:s(border_left_width)}}width for left cell borders{p_end}
{synopt :{cmd:s(border_right_color)}}color for left cell borders{p_end}
{synopt :{cmd:s(border_right_pattern)}}pattern for left cell borders{p_end}
{synopt :{cmd:s(border_right_width)}}width for left cell borders{p_end}
{synopt :{cmd:s(border_top_color)}}color for left cell borders{p_end}
{synopt :{cmd:s(border_top_pattern)}}pattern for left cell borders{p_end}
{synopt :{cmd:s(border_top_width)}}width for left cell borders{p_end}
{synopt :{cmd:s(border_bottom_color)}}color for left cell borders{p_end}
{synopt :{cmd:s(border_bottom_pattern)}}pattern for left cell borders{p_end}
{synopt :{cmd:s(border_bottom_width)}}width for left cell borders{p_end}
{synopt :{cmd:s(tag)}}tags identifying table cells to which styles were applied{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:_cons} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(position)}}{cmd:first} or {cmd:last}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:stars} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(type)}}{cmd:result} or {cmd:dimension}{p_end}
{synopt :{cmd:s(results)}}{it:resultID}{p_end}
{synopt :{cmd:s(attach)}}{it:attachres}{p_end}
{synopt :{cmd:s(fortags)}}{it:taglist}{p_end}
{synopt :{cmd:s(value1)}}star cutoff value 1{p_end}
{synopt :{cmd:s(label1)}}star label 1{p_end}
{synopt :{cmd:s(value2)}}star cutoff value 2{p_end}
{synopt :{cmd:s(label2)}}star label 2{p_end}
{synopt :{cmd:s(value3)}}star cutoff value 3{p_end}
{synopt :{cmd:s(label3)}}star label 3{p_end}
{synopt :{cmd:s(value4)}}star cutoff value 4{p_end}
{synopt :{cmd:s(label4)}}star label 4{p_end}
{synopt :{cmd:s(value5)}}star cutoff value 5{p_end}
{synopt :{cmd:s(label5)}}star label 5{p_end}
{synopt :{cmd:s(shownote)}}{cmd:on} or {cmd:off}; whether to show the stars note
after the table{p_end}
{synopt :{cmd:s(pvname)}}note {it:p}-value name{p_end}
{synopt :{cmd:s(nformat)}}note numeric format{p_end}
{synopt :{cmd:s(delimiter)}}note delimiter between labels{p_end}
{synopt :{cmd:s(prefix)}}note prefix, if specified{p_end}
{synopt :{cmd:s(suffix)}}note suffix, if specified{p_end}
{synopt :{cmd:s(note)}}the stars note{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:title} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(shading_pattern)}}fill pattern{p_end}
{synopt :{cmd:s(shading_foreground)}}foreground color{p_end}
{synopt :{cmd:s(shading_background)}}background color{p_end}
{synopt :{cmd:s(latex)}}LaTeX macro{p_end}
{synopt :{cmd:s(smcl)}}SMCL directive{p_end}
{synopt :{cmd:s(font_underline)}}underline pattern{p_end}
{synopt :{cmd:s(font_strikeout)}}{cmd:normal} or {cmd:strikeout}{p_end}
{synopt :{cmd:s(font_variant)}}{cmd:allcaps}, {cmd:smallcaps}, or {cmd:normal}{p_end}
{synopt :{cmd:s(font_style)}}whether text is formatted as italic{p_end}
{synopt :{cmd:s(font_weight)}}whether text is formatted as bold{p_end}
{synopt :{cmd:s(font_color)}}font color{p_end}
{synopt :{cmd:s(font_size)}}font size{p_end}
{synopt :{cmd:s(font_family)}}font family{p_end}
{synopt :{cmd:s(title)}}custom title{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:notes} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(shading_pattern)}}fill pattern{p_end}
{synopt :{cmd:s(shading_foreground)}}foreground color{p_end}
{synopt :{cmd:s(shading_background)}}background color{p_end}
{synopt :{cmd:s(latex)}}LaTeX macro{p_end}
{synopt :{cmd:s(smcl)}}SMCL directive{p_end}
{synopt :{cmd:s(font_underline)}}underline pattern{p_end}
{synopt :{cmd:s(font_strikeout)}}{cmd:normal} or {cmd:strikeout}{p_end}
{synopt :{cmd:s(font_variant)}}{cmd:allcaps}, {cmd:smallcaps}, or {cmd:normal}{p_end}
{synopt :{cmd:s(font_style)}}whether text is formatted as italic{p_end}
{synopt :{cmd:s(font_weight)}}whether text is formatted as bold{p_end}
{synopt :{cmd:s(font_color)}}font color{p_end}
{synopt :{cmd:s(font_size)}}font size{p_end}
{synopt :{cmd:s(font_family)}}font family{p_end}
{synopt :{cmd:s(note1)}}first note{p_end}
{synopt :{cmd:s(note2)}}second note{p_end}
{synopt :{cmd:s(note3)}}third note{p_end}
{synopt :{cmd:s(note}{it:#}{cmd:)}}{it:#}th note{p_end}
{synopt :{cmd:s(k_notes)}}number of notes{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:composite} stores the following in {cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(levels)}}composite result levels{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}

{pstd}
{cmd:collect} {cmd:query} {cmd:composite} {it:level} stores the following in
{cmd:s()}:

{p2col 5 25 27 2: Macros}{p_end}
{synopt :{cmd:s(override)}}{cmd:on} or {cmd:off}; whether to override trim properties of elements{p_end}
{synopt :{cmd:s(trim)}}{cmd:on} or {cmd:off}; whether to remove extra spaces from numeric format{p_end}
{synopt :{cmd:s(delimiter)}}delimiter placed between elements{p_end}
{synopt :{cmd:s(elements)}}composite result elements{p_end}
{synopt :{cmd:s(composite)}}composite result level{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
{p2colreset}{...}
