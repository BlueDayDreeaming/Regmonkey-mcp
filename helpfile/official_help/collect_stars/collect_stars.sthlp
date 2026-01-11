{smcl}
{* *! version 1.0.2  05apr2022}{...}
{viewerdialog "collect stars" "dialog collect_stars"}{...}
{vieweralsosee "[TABLES] collect stars" "mansection TABLES collectstars"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect clear" "help collect clear"}{...}
{vieweralsosee "[TABLES] collect drop" "help collect drop"}{...}
{vieweralsosee "[TABLES] collect query" "help collect query"}{...}
{viewerjumpto "Syntax" "collect_stars##syntax"}{...}
{viewerjumpto "Menu" "collect_stars##menu"}{...}
{viewerjumpto "Description" "collect_stars##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_stars##linkspdf"}{...}
{viewerjumpto "Options" "collect_stars##options"}{...}
{viewerjumpto "Example" "collect_stars##example"}{...}
{viewerjumpto "Stored results" "collect_stars##results"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[TABLES] collect stars} {hline 2}}Add stars for significant results
in a collection{p_end}
{p2col:}({mansection TABLES collectstars:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:collect stars} {it:resultIDs}
  [{it:#1} {cmd:"}{it:label1}{cmd:"}
  [{it:#2} {cmd:"}{it:label2}{cmd:"}
  [{it:#3} {cmd:"}{it:label3}{cmd:"}
  [{it:#4} {cmd:"}{it:label4}{cmd:"}
  [{it:#5} {cmd:"}{it:label5}{cmd:"}]]]]]
  [{cmd:,} {it:{help collect_stars##optstable:options}}]


{phang}
{it:resultIDs} are levels in the {cmd:result} dimension whose values 
determine the stars to be applied.

{phang}
Value-label pairs are rearranged such that 
{it:#1} < {it:#2} < {it:#3} < {it:#4} < {it:#5}. 

{phang}
For value {it:v} corresponding to one of the results in {it:resultIDs}, 

{pmore2}
if {it:v} {ul:>} {it:#5}, no new stars value is created

{pmore2}
if {it:v} < {it:#5}, the new stars value is set to "{it:label5}"

{pmore2}
if {it:v} < {it:#4}, the new stars value is set to "{it:label4}"

{pmore2}
if {it:v} < {it:#3}, the new stars value  is set to "{it:label3}"

{pmore2}
if {it:v} < {it:#2}, the new stars value is set to "{it:label2}"

{pmore2}
if {it:v} < {it:#1}, the new stars value  is set to "{it:label1}"

{marker optstable}{...}
{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt name(cname)}}specify stars for collection {it:cname}{p_end}
{synopt :{opt clear}}remove previous style properties{p_end}
{synopt :{opt attach(attachres)}}specify that stars be appended to items in {it:attachres}{p_end}
{synopt :{opt fortags(taglist)}}specify tags identifying items for which to generate new star items{p_end}
{synopt :{opt result}}tag new items with {cmd:result[stars]}{p_end}
{synopt :{opt dimension}}tag new items using {cmd:stars[label]}{p_end}

{syntab:Options}
{synopt :{ul:{cmd:no}}{cmd:shownote}}specify whether to display the stars note{p_end}
{synopt :{opt inc:reasing}}compose stars note with increasing {it:p}-values; the default{p_end}
{synopt :{opt dec:reasing}}compose stars note with decreasing {it:p}-values{p_end}
{synopt :{opt pvname(string)}}specify a name for {it:p}-value in the stars note{p_end}
{synopt :{opt delimiter(string)}}specify label delimiter in the stars note{p_end}
{synopt :{opth nformat(%fmt)}}specify numeric format for cutoff values in the stars note{p_end}
{synopt :{opt prefix(string)}}specify a prefix for the stars note{p_end}
{synopt :{opt suffix(string)}}specify a suffix for the stars note{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Build and style table}


{marker description}{...}
{title:Description}

{pstd}
{cmd:collect} {cmd:stars} manages the creation of stars for indicating the 
significance of results in a collection.  You can also add a note to the table
to explain the significance represented by the stars.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectstarsQuickstart:Quick start}

        {mansection TABLES collectstarsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection to which stars are to be applied.  
By default, stars are applied to the current collection.

{phang}
{cmd:clear} removes existing {cmd:collect} {cmd:stars} properties.

{phang}
{opt attach(attachres)} specifies that items with result levels in
{it:attachres} be appended with the associated star label when rendered
to a table.

{phang}
{opt fortags(taglist)} specifies conditions for selecting which values 
are to be used to create stars.  Values with tags in {it:taglist} will be used
to generate new stars.

{pmore}
Within the {it:taglist}, if tags are joined by {cmd:#}, values having all of 
these tags are selected; if tags are separated by a space, values with any of 
these tags are selected.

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

{phang}
{cmd:result} and {cmd:dimension} control how {cmd:collect stars}
adds items when labeling significant results.  These options are
mutually exclusive.

{phang2}
{cmd:result} specifies the factory default behavior, and this option is
necessary only if the following {cmd:dimension} behavior is in effect and you
want to change back to the {cmd:result} behavior.

{phang2}
{cmd:dimension} specifies that dimension {cmd:stars} be added to the
collection.  Items will be tagged with {cmd:stars[value]}, and the labels will
be tagged with {cmd:stars[label]}.  Use this option for layouts where results
are to be stacked within columns, and use new dimension {cmd:stars} in the
column specification of the layout.

{dlgtab:Options}

{phang}
{cmd:noshownote} and {cmd:shownote} control whether to show the stars
note.

{pmore}
{cmd:noshownote} suppresses the stars note.  This is the default.

{pmore}
{cmd:shownote} specifies to show the stars note.

{phang}
{opt increasing} and {opt decreasing} control the order of {it:p}-values in
the stars note.

{phang2}
{opt increasing} specifies that the stars note be composed with increasing
{it:p}-values.  This is the default.

{phang2}
{opt decreasing} specifies that the stars note be composed with decreasing
{it:p}-values.

{phang}
{opt pvname(string)} specifies a name for {it:p}-value} in the stars note.
The default is {cmd:pvname(p)}.

{phang}
{opt delimiter(string)} specifies the delimiter between labels in the
stars note.  The default is {cmd:delimiter(",")}.

{phang}
{opth nformat(%fmt)} specifies the numeric format for the cutoff values in
the stars note.  The default is {cmd:nformat(%9.0g)}.

{phang}
{opt prefix(string)} specifies the prefix for the stars note.
The prefix is empty by default.

{phang}
{opt suffix(string)} specifies the suffix for the stars note.
The suffix is empty by default.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. webuse nhanes2}{p_end}
{phang2}{cmd:. quietly: collect: regress bpsystol bmi i.region age}{p_end}
{phang2}{cmd:. collect style showbase off}{p_end}
{phang2}{cmd:. collect layout (colname) (result[_r_b _r_p])}{p_end}

{pstd}Instead of displaying {it:p}-values, display stars next to coefficients
({cmd:_r_b}) to indicate significance; show *** if p < 0.01, ** if p < 0.05,
and * if p < 0.1; and otherwise, add additional spaces to align the results
{p_end}
{phang2}{cmd:. collect stars _r_p 0.01 "***" 0.05 "** " 0.1 "* " 1 "   ", attach(_r_b)}{p_end}
{phang2}{cmd:. collect layout (colname) (result[_r_b])}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:collect} {cmd:stars} stores the following in {cmd:s()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:s(collection)}}name of collection{p_end}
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
{p2colreset}{...}
