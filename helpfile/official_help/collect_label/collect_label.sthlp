{smcl}
{* *! version 1.0.0  10apr2021}{...}
{viewerdialog "collect label dim" "dialog collect_label_dim"}{...}
{viewerdialog "collect label drop" "dialog collect_label_drop"}{...}
{viewerdialog "collect label levels" "dialog collect_label_levels"}{...}
{viewerdialog "collect label list" "dialog collect_label_list"}{...}
{viewerdialog "collect label save" "dialog collect_label_save"}{...}
{viewerdialog "collect label use" "dialog collect_label_use"}{...}
{vieweralsosee "[TABLES] collect label" "mansection TABLES collectlabel"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect dims" "help collect dims"}{...}
{vieweralsosee "[TABLES] collect levelsof" "help collect levelsof"}{...}
{viewerjumpto "Syntax" "collect_label##syntax"}{...}
{viewerjumpto "Menu" "collect_label##menu"}{...}
{viewerjumpto "Description" "collect_label##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_label##linkspdf"}{...}
{viewerjumpto "Options" "collect_label##options"}{...}
{viewerjumpto "Examples" "collect_label##examples"}{...}
{viewerjumpto "Stored results" "collect_label##results"}{...}
{p2colset 1 28 30 2}{...}
{p2col:{bf:[TABLES] collect label} {hline 2}}Manage custom labels in a collection{p_end}
{p2col:}({mansection TABLES collectlabel:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Label a dimension

{p 8 16 2}
{cmd:collect label dim}
{it:dim} {cmd:"}{it:label}{cmd:"}
[{cmd:,}
{opt name(cname)}
{cmd:modify}]


{pstd}
Label dimension levels

{p 8 16 2}
{cmd:collect label levels}
{it:dim} {it:level} {cmd:"}{it:label}{cmd:"}
[{it:level} {cmd:"}{it:label}{cmd:"} ...]
[{cmd:,} {opt name(cname)} {opt modify} {opt replace}]


{pstd}
Save labels to disk

{p 8 16 2}
{cmd:collect label save} {it:{help filename}}
[{cmd:,} {opt name(cname)}
{cmd:replace}]


{pstd}
Use labels from disk

{p 8 16 2}
{cmd:collect label use} {it:{help filename}}
[{cmd:,} {opt name(cname)}
{cmd:modify}
{cmd:replace}]


{pstd}
Drop labels for a dimension

{p 8 16 2}
{cmd:collect label drop} {it:dim}
[{cmd:,} {opt name(cname)}]


{pstd}
List labels for a dimension

{p 8 16 2}
{cmd:collect label list} {it:dim}
[{cmd:,} {opt name(cname)}
{cmd:all}]


{phang}
where {it:cname} is a collection name, {it:dim} is a dimension in the 
specified collection, and {it:level} is a level of this dimension.

{pstd}
If {it:{help filename}} is specified without an extension, {cmd:.stjson} is
assumed for both {cmd:collect label save} and {cmd:collect label use}.  If
{it:filename} contains embedded spaces, enclose it in double quotes.


{marker menu}{...}
{title:Menu}

{pstd}
{cmd:collect label dim}

{phang2}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{pstd}
{cmd:collect label levels}

{phang2}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{pstd}
{cmd:collect label save}

{phang2}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collection labels > Save labels}


{pstd}
{cmd:collect label use}

{phang2}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collection labels > Use labels}


{pstd}
{bf:collect label drop}

{phang2}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collection labels > Drop labels}


{pstd}
{bf:collect label list}

{phang2}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collection labels > List labels}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:label} {cmd:dim} defines the label for a dimension. If 
the label is specified as an empty string, any existing label for
the dimension is removed.

{pstd}
{cmd:collect} {cmd:label} {cmd:levels} defines labels for the levels of a
dimension. If the label is specified as an empty string, any existing label for 
the level is removed.

{pstd}
{cmd:collect} {cmd:label} {cmd:save} saves label definitions to the specified
file. 

{pstd}
{cmd:collect} {cmd:label} {cmd:use} adds the labels defined in an external file
to a collection.

{pstd}
{cmd:collect} {cmd:label} {cmd:drop} drops the dimension label and the 
labels for its levels.

{pstd}
{cmd:collect} {cmd:label} {cmd:list} lists the dimension label and the labels
for its levels.

{pstd}
All {cmd:collect} {cmd:label} subcommands operate on the current collection 
by default.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectlabelQuickstart:Quick start}

        {mansection TABLES collectlabelRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{pstd}
Options are presented under the following headings:

        {help collect_label##options_label_dim:Options for collect label dim}
        {help collect_label##options_label_levels:Options for collect label levels}
        {help collect_label##options_label_save:Options for collect label save}
        {help collect_label##options_label_use:Options for collect label use}
        {help collect_label##options_label_drop:Option for collect label drop}
        {help collect_label##options_label_list:Options for collect label list}


{marker options_label_dim}{...}
{title:Options for collect label dim} 

{phang}
{opt name(cname)} specifies the collection to which the dimension label
is to be applied. By default, the dimension label is applied to the current
collection.

{phang}
{opt modify} specifies that an existing (nonempty) dimension label 
is to be modified.  By default, {opt collect label dim} applies 
labels only to dimensions with empty labels.  


{marker options_label_levels}{...}
{title:Options for collect label levels}

{phang}
{opt name(cname)} specifies the collection to which the level labels
are to be applied. By default, the level labels are applied to the current
collection.

{phang}
{opt modify} specifies that existing (nonempty) labels on dimension 
levels are to be modified.  By default, new labels specified using 
{opt collect label levels} are applied only to levels without existing 
labels, and those with existing labels will remain unchanged.

{phang}
{opt replace} specifies that all existing labels for the levels 
of dimension {it:dim} be dropped and only the new level labels be 
applied.


{marker options_label_save}{...}
{title:Options for collect label save}

{phang}
{opt name(cname)} specifies the collection from which labels are to be 
saved. By default, the labels from the current collection are saved.

{phang}
{opt replace} permits {opt collect} {opt label} {opt save} to 
overwrite an existing file.


{marker options_label_use}{...}
{title:Options for collect label use}

{phang}
{opt name(cname)} specifies the collection to which the labels in
{it:filename} will be applied. By default, the labels in 
{it:filename} will be applied to the current collection.

{phang}
{opt modify} specifies that existing (nonempty) labels on 
dimensions and dimension levels are to be modified.  By default, 
the labels in {it:filename} are applied only to dimensions 
and levels of dimensions without existing labels, and those with 
existing labels remain unchanged.

{phang}
{opt replace} specifies that all existing labels on dimensions and 
dimension levels be dropped and only the new labels in {it:filename} 
be used.


{marker options_label_drop}{...}
{title:Option for collect label drop}

{phang}
{opt name(cname)} specifies the collection for which labels are to be
dropped. By default, labels are dropped for the dimension in the current
collection.


{marker options_label_list}{...}
{title:Options for collect label list}

{phang}
{opt name(cname)} specifies the collection for which labels are to be
listed. By default, labels are listed for the dimension in the current
collection.

{phang}
{opt all} specifies that all levels of {it:dim} be shown
in the list, including those without a label.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol bmi}{p_end}
{phang2}{cmd:. collect _r_b: regress bpsystol bmi age}{p_end}

{pstd}List the label for the dimension {cmd:colname}
and the labels for its levels{p_end}
{phang2}{cmd:. collect label list colname}

{pstd}Modify the label for the level {cmd:_cons} of the dimension
{cmd:colname}{p_end}
{phang2}{cmd:. collect label values colname _cons "Constant", modify}

{pstd}Label the levels of the dimension {cmd:cmdset},
which identifies the commands issued above{p_end}
{phang2}{cmd:. collect label values cmdset 1 "Model 1" 2 "Model 2"}

{pstd}Save all defined labels from the current collection to
{cmd:mylabels.stjson}, replacing the file if it exists{p_end}
{phang2}{cmd:. collect label save mylabels, replace}


{marker results}{...}
{title:Stored results}

{pstd}
All {cmd:collect} {cmd:label} subcommands stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(collection)}}name of collection{p_end}
{synopt:{cmd:s(dimname)}}dimension name{p_end}

{pstd}
{cmd:collect} {cmd:label} {cmd:list} additionally stores the following in
{cmd:s()}:

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:s(label)}}dimension label{p_end}
{synopt:{cmd:s(level}{it:#}{cmd:)}}level of dimension{p_end}
{synopt:{cmd:s(label}{it:#}{cmd:)}}label for level of dimension{p_end}
{synopt:{cmd:s(k)}}number of dimension levels with a label{p_end}
{p2colreset}{...}
