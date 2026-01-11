{smcl}
{* *! version 1.0.1  25aug2021}{...}
{vieweralsosee "[TABLES] Glossary" "mansection TABLES Glossary"}{...}
{viewerjumpto "Description" "tables_glossary##description"}{...}
{viewerjumpto "Glossary" "tables_glossary##glossary"}{...}
{p2colset 1 22 24 2}{...}
{p2col:{bf:[TABLES] Glossary} {hline 2}}Glossary of terms{p_end}
{p2col:}({mansection TABLES Glossary:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}Commonly used terms are defined here.


{marker glossary}{...}
{title:Glossary}

{marker automatic_levels}{...}
{phang}
{bf:automatic levels}.
        Automatic levels are
        {help tables_glossary##tags:levels} of the {cmd:result}
        dimension (types of statistics) that are selected to be
        automatically included in the table if specific levels are not
        requested at the time the table is
        {help tables_glossary##layout:laid out}. Automatic levels can
        be selected at the time results are collected by using
        {cmd:collect get} or the {cmd:collect} prefix.  Alternatively,
        automatic results can be selected at any time by using
        {cmd:collect style autolevels}.

{marker automatic_results}{...}
{phang}
{bf:automatic results}.
        See {help tables_glossary##automatic_levels:{it:automatic levels}}.

{marker collection}{...}
{phang}
{bf:collection}.
	A collection contains results from one or more Stata commands.
	The results in a collection can be used to create a table.
        Within the collection, the values returned by the Stata 
	commands are organized by 
	{help tables_glossary##tags:tags, dimensions, and levels},
	which are used to determine how the values are arranged 
	in a table.

{marker current}{...}
{phang}
{bf:current collection}.
	Stata can have many 
	{help tables_glossary##collection:collections}
	in memory at a time.  The current collection is the active
	collection -- the collection to which {cmd:collect} 
	subcommands are applied.  By default, any new 
	results collected with the {cmd:collect} prefix are placed in 
	the current collection.  Any style changes and label changes are 
	applied to this collection.  A new table built using 
	{cmd:collect layout}, exported using {cmd:collect export},
	or saved using {cmd:collect save} is based on this collection.

{phang}
{bf:dimensions}.
	See {help tables_glossary##tags:{it:tags, dimensions, and levels}}.

{phang}
{bf:item}.
	An item is a value in a collection.  See
	{help tables_glossary##value:{it:value}}.

{marker layout}{...}
{phang}
{bf:layout}.
	The layout is the arrangement of a table.  The layout is determined by 
	rows, columns, and separate tables.  When creating a table from a 
	{help tables_glossary##collection:collection}, you specify the 
	layout by identifying 
	{help tables_glossary##tags:dimensions} to be placed on
	the rows, columns, and potentially separate tables.

{phang}
{bf:levels}.
	See {help tables_glossary##tags:{it:tags, dimensions, and levels}}.

{phang}
{bf:tags}.
        See {help tables_glossary##tags:{it:tags, dimensions, and levels}}.

{marker tags}{...}
{phang}
{bf:tags, dimensions, and levels}.
	Tags are assigned to all values in a collection when you either 
	{helpb collect_get:collect:} or {helpb collect get} results.
	Custom tags can be added when collecting results.  You
	can retrieve any value from a collection by specifying its tags 
	on a {cmd:collect layout} command.  More typically, you specify lists 
	of tags to create a table.

{pmore}
	Here are some examples of tags:

{p2colset 12 25 22 2}{...}
{p2col:{cmd:result[r2]}}specifies the R-squared result{p_end}
{p2col:{cmd:foreign[1]}}specifies {cmd:foreign} = 1{p_end}
{p2col:{cmd:colname[mpg]}}specifies the covariate mpg{p_end}

{pmore}
	Tags comprise two parts, a dimension and level.  Here are the 
	parts of {cmd:result[r2]}:

{p2col:{cmd:result[r2]}}tag{p_end}
{p2col:{cmd:result}}dimension -- the dimension of tag {cmd:result[r2]}{p_end}
{p2col:{cmd:r2}}level -- a level of dimension {cmd:result}{p_end}

{pmore}
	Dimensions can contain multiple tags; each tag will have its own 
	level.  Consider the following:

{p2col:{cmd:result[N]}}another tag in dimension {cmd:result}{p_end}
{p2col:{cmd:N}}another level of dimension {cmd:result}{p_end}

{pmore}
	Dimensions must have valid names; see {findalias frnames}.

{pmore}
	Levels can be integers or strings, and the strings may contain 
	spaces.  If a level contains spaces, it must be quoted, for example, 
	"my level".

{pmore}
	Some {cmd:collect} command arguments and options require a single tag:

            {cmd:result[r2]}

{pmore}
	Most {cmd:collect} command arguments and options accept tag lists,
	for example,

            {cmd:result[r2] result[N]}

{pmore}
	or, equivalently,

            {cmd:result[r2 N]}

{pmore}
	You can also just type a dimension name,

            {cmd:result}

{pmore}
	Wherever tag lists are allowed, a dimension name alone specifies a 
	list of all the tags in the dimension.  If {cmd:result} has levels 
	{cmd:r2}, {cmd:N}, {cmd:ll}, {cmd:rmse}, then {cmd:result} is 
	interpreted as

            {cmd:result[r2] result[N] result[ll] result[rmse]}

{marker value}{...}
{phang}
{bf:value}.
        In a collection, a value is a number that can be used to fill a
        cell in a table.  The values are obtained from the
        stored results of Stata commands that are included in the
        collection.  Values are organized by
        {help tables_glossary##tags:tags, dimensions, and levels}.
{p_end}
