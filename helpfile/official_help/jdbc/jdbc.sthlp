{smcl}
{* *! version 1.0.3  21feb2023}{...}
{vieweralsosee "[D] jdbc" "mansection D jdbc"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] odbc" "help odbc"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] export" "help export"}{...}
{vieweralsosee "[D] import" "help import"}{...}
{viewerjumpto "Syntax" "jdbc##syntax"}{...}
{viewerjumpto "Description" "jdbc##description"}{...}
{viewerjumpto "Links to PDF documentation" "jdbc##linkspdf"}{...}
{viewerjumpto "Options" "jdbc##options"}{...}
{viewerjumpto "Technical note" "jdbc##technote"}{...}
{viewerjumpto "Examples" "jdbc##examples"}{...}
{viewerjumpto "Stored results" "jdbc##results"}{...}
{p2colset 1 13 15 2}{...}
{p2col:{bf:[D] jdbc} {hline 2}}Load, write, or view data from a database
with a Java API{p_end}
{p2col:}({mansection D jdbc:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{phang}
Store JDBC connection settings for all jdbc commands

{p 8 13 2}
{cmd:jdbc} {opt conn:ect}
{c -(}{it:DataSourceName} {c |}
{cmd:,} {help jdbc##connect_options:{it:connect_options}}{c )-}


{phang}
Add JDBC connection settings as a data source name for the current Stata
session

{p 8 13 2}
{cmd:jdbc add} {it:DataSourceName}{cmd:,}
{help jdbc##connect_options:{it:connect_options}}


{phang}
Remove JDBC connection settings and data source name for the current Stata
session

{p 8 13 2}
{cmd:jdbc remove}
{c -(}{it:DataSourceName} {c |} {cmd:_all}{c )-}


{phang}
List stored data source names and URLs for the current Stata session

{p 8 13 2}
{cmd:jdbc list}


{phang}
List all databases for a given connection

{p 8 13 2}
{cmd:jdbc} {opt showd:bs}


{phang}
Retrieve available table names from specified data source

{p 8 13 2}
{cmd:jdbc} {opt show:tables}
[{cmd:"}{it:SearchString}{cmd:"}]


{phang}
List column names and data types associated with specified table

{p 8 13 2}
{cmd:jdbc} {opt des:cribe} {cmd:"}{it:TableName}{cmd:"}


{phang}
Import data from a database

{p 8 13 2}
{cmd:jdbc} {cmd:load}{cmd:,}
{c -(}{opt table("TableName")} {c |} {opt exec("SqlStmtList")}{c )-}
[{help jdbc##load_options:{it:load_options}}]


{phang}
Export data to a database

{p 8 13 2}
{cmd:jdbc} {cmd:insert}
[{varlist}]
{ifin}{cmd:,}
{opt table("TableName")}
[{help jdbc##insert_options:{it:insert_options}}]


{phang}
Allow SQL statements to be issued directly to a database

{p 8 13 2}
{cmd:jdbc} {cmd:exec} {cmd:"}{it:SqlStmtList}{cmd:"}


{phang}
{it:DataSourceName} is a name used to store connection settings.{p_end}
{phang}
{it:SearchString} is a database table name search string; SQL wildcard
characters like {cmd:%} and {cmd:_} are allowed.{p_end}
{phang}
{it:TableName} is the name of a table in the database.{p_end}
{phang}
{it:SqlStmtList} may be one valid SQL statement or a list of 
SQL statements separated by semicolons.{p_end}

{synoptset 32 tabbed}{...}
{marker connect_options}{...}
{synopthdr :connect_options}
{synoptline}
{p2coldent :* {opt jar("JarFileName")}}JAR file name of JDBC driver{p_end}
{p2coldent :* {opt jarpath("DirectoryName")}}directory where the driver JAR file is stored along with driver dependencies{p_end}
{p2coldent :* {opt driverclass("ClassName")}}Java class name for JDBC driver{p_end}
{p2coldent :* {opt url("URL")}}database URL{p_end}
{p2coldent :* {opt user("UserID")}}user ID of user establishing connection{p_end}
{p2coldent :* {opt password("Password")}}password of user establishing connection{p_end}
{synopt :{opt connprop("ConnectionProperty")}}driver-specific connection property{p_end}
{synopt :{opt clear}}clear current connection settings from memory; available
only with {cmd:jdbc connect}{p_end}
{synoptline}
{p 4 6 2}
* Either {opt jar("JarFileName")} or {opt jarpath("DirectoryName")} and
{opt driverclass("ClassName")}, {opt url("URL")}, {opt user("UserID")},
and {opt password("Password")} are required with {cmd:jdbc add}.
These options are also required with {cmd:jdbc connect}
when {it:DataSourceName} is not specified.

{marker load_options}{...}
{synopthdr :load_options}
{synoptline}
{p2coldent :* {opt table("TableName")}}name of table stored in the database{p_end}
{p2coldent :* {opt exec("SqlStmtList")}}SQL SELECT statements to generate a table to be read into Stata{p_end}
{synopt :{opt rows(#)}}fetch {it:#} result set rows from database; default is {cmd:rows(10)}{p_end}
{synopt :{opt clear}}replace data in memory{p_end}
{synopt :{cmd:case(}{cmdab:l:ower} {c |} {cmdab:u:pper} {c |} {cmdab:pre:serve}{cmd:)}}import variable names as lowercase or uppercase; the default is to preserve the case{p_end}
{synoptline}
{p 4 6 2}
* Either {opt table("TableName")} or {opt exec("SqlStmtList")} must be
specified.

{marker insert_options}{...}
{synopthdr :insert_options}
{synoptline}
{p2coldent :* {opt table("TableName")}}name of table stored in the database{p_end}
{synopt :{opt rows(#)}}build memory result set with {it:#} of rows; default is {cmd:rows(1)}{p_end}
{synopt :{opt overwrite}}clear data in table before data in memory are written to the table{p_end}
{synoptline}
{p 4 6 2}
* {opt table("TableName")} is required.

{phang}
{it:JarFileName} is the name of the JDBC driver JAR file.{p_end}
{phang}
{it:ClassName} is the Java class name stored in the JDBC driver
JAR file.{p_end}
{phang}
{it:URL} is the database URL.{p_end}
{phang}
{it:UserID} is the user ID.{p_end}
{phang}
{it:Password} is the user's password.{p_end}


{marker description}{...}
{title:Description}

{pstd}
{cmd:jdbc} allows you to load data from a database, execute SQL statements on
a database, and insert data into a database using Java Database Connectivity
(JDBC).  JDBC is an application programming interface (API) for the
programming language Java and defines how a client (Stata) can access a
database.  {cmd:jdbc} is oriented toward relational databases or nonrelational
database-management systems that have rectangular data.  NoSQL databases will
not work with {cmd:jdbc}.

{pstd}
{cmd:jdbc connect} stores all database connection settings for subsequent
{cmd:jdbc} commands.

{pstd}
{cmd:jdbc add} stores database connection settings as a data source name
for a Stata session.

{pstd}
{cmd:jdbc remove} removes a stored data source name for a Stata session.

{pstd}
{cmd:jdbc list} displays all stored data source names for a Stata session.

{pstd}
{cmd:jdbc showdbs} produces a list of all databases for a given URL.

{pstd}
{cmd:jdbc showtables} retrieves a list of table names available from a
specified database.

{pstd}
{cmd:jdbc describe} lists column names and data types associated with a
specified table.

{pstd}
{cmd:jdbc load} reads a database table into Stata's memory.  You can load a
table specified in the {cmd:table()} option or load an ODBC table generated by
an SQL SELECT statement specified in the {cmd:exec()} option.

{pstd}
{cmd:jdbc insert} writes data from memory to a database table.  The data can
be appended to an existing table or replace an existing table.

{pstd}
{cmd:jdbc exec} allows for most SQL statements to be issued directly to any
database.  Statements that produce output, such as SELECT, have their output
neatly displayed.  By using Stata's ado-language, you can also generate SQL
commands on the fly to do positional updates or whatever the situation
requires.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D jdbcQuickstart:Quick start}

        {mansection D jdbcRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{pstd}
Options are presented under the following headings:

        {help jdbc##opts_connect:Options for jdbc connect and jdbc add}
        {help jdbc##opts_load:Options for jdbc load}
        {help jdbc##opts_insert:Options for jdbc insert}


{marker opts_connect}{...}
{title:Options for jdbc connect and jdbc add}

{phang}
{opt jar("JarFileName")} specifies the JDBC driver JAR file installed along
your {help sysdir:ado-path}.  Either {cmd:jar()} or {cmd:jarpath()} is
required with {cmd:jdbc add}.  Also, if {it:DataSourceName} is not specified,
either {cmd:jar()} or {cmd:jarpath()} is required with {cmd:jdbc connect} for
{cmd:jdbc showdbs}, {cmd:jdbc showtables}, {cmd:jdbc describe},
{cmd:jdbc load}, {cmd:jdbc insert}, and {cmd:jdbc exec} to work.  {opt jar()}
may not be combined with {opt jarpath()}. 

{phang}
{opt jarpath("DirectoryName")} specifies the directory where the JDBC driver
JAR files are installed along your {help sysdir:ado-path}.  Either
{cmd:jarpath()} or {cmd:jar()} is required with {cmd:jdbc add}.  Also, if
{it:DataSourceName} is not specified, either {cmd:jarpath()} or {cmd:jar()}
is required with {cmd:jdbc connect} for {cmd:jdbc showdbs},
{cmd:jdbc showtables}, {cmd:jdbc describe}, {cmd:jdbc load},
{cmd:jdbc insert}, and {cmd:jdbc exec} to work.  {cmd:jarpath()} may not be
combined with {cmd:jar()}.   

{phang}
{opt driverclass("ClassName")} specifies the Java class name stored in the
JDBC driver JAR file installed along your ado-path.  {cmd:driverclass()} is
required with {cmd:jdbc add}.  Also, if {it:DataSourceName} is not specified,
{cmd:driverclass()} is required with {cmd:jdbc connect} for
{cmd:jdbc showdbs}, {cmd:jdbc showtables}, {cmd:jdbc describe},
{cmd:jdbc load}, {cmd:jdbc insert}, and {cmd:jdbc exec} to work.

{phang}
{opt url("URL")} specifies the URL to the database the user is attempting to
establish the connection to.  {cmd:url()} is required with {cmd:jdbc add}.
Also, if {it:DataSourceName} is not specified, {cmd:url()} is required with
{cmd:jdbc connect} for {cmd:jdbc showdbs}, {cmd:jdbc showtables},
{cmd:jdbc describe}, {cmd:jdbc load}, {cmd:jdbc insert}, and {cmd:jdbc exec}
to work.  The driver {it:URL} syntax is as follows:

{pmore}
{cmd:jdbc:Database_type://Host:Port/Database_name?connection_properties}

{phang}
{opt user("UserID")} specifies the user ID of the user attempting to establish
the connection to a database.  {cmd:user()} is required with {cmd:jdbc add}.
Also, if {it:DataSourceName} is not specified, {cmd:user()} is required with
{cmd:jdbc connect} for {cmd:jdbc showdbs}, {cmd:jdbc showtables},
{cmd:jdbc describe}, {cmd:jdbc load}, {cmd:jdbc insert}, and {cmd:jdbc exec}
to work.

{phang}
{opt password("Password")} specifies the password of the user attempting to
establish the connection to a database.  {cmd:password()} is required with
{cmd:jdbc add}.  Also, if {it:DataSourceName} is not specified,
{cmd:password()} is required with {cmd:jdbc connect} for {cmd:jdbc showdbs},
{cmd:jdbc showtables}, {cmd:jdbc describe}, {cmd:jdbc load},
{cmd:jdbc insert}, and {cmd:jdbc exec} to work.

{phang}
{opt connprop("ConnectionProperty")} specifies the driver-specific connection
properties.  A connection property is a key value pair that is separated by a
colon and delimited by a semicolon.  For example,

{pmore}
{cmd:jdbc connect,} ... {cmd:connprop("characterEncoding:ISO‑8859-1;")}

{pmore}
These properties can also be set in the {cmd:url()} option.

{phang}
{cmd:clear} clears the current connection settings from memory.  This option
may only be specified with {cmd:jdbc connect} and may not be combined with any
other {cmd:connect} options.


{marker opts_load}{...}
{title:Options for jdbc load}

{phang}
{opt table("TableName")} specifies the name of the table stored in a specified
database.  Either the {cmd:table()} option or the {cmd:exec()} option -- but
not both -- is required with the {cmd:jdbc load} command.

{phang}
{opt exec("SqlStmtList")} allows you to issue an SQL SELECT statement to
generate a table to be read into Stata.  Multiple SQL statements can be
issued, with the last SQL statement being a SELECT.  Each statement should be
delimited by a semicolon.  For example,

        {cmd}local sql                                      ///
            "CREATE TEMPORARY TABLE t(a INT, b INT);   ///
	    INSERT INTO t VALUES (1,2);                ///
            SELECT * FROM t;"
        jdbc load, exec("`sql'"){txt}

{pmore}
An error message is returned if the SQL statements are invalid SQL.  Either
the {cmd:table()} option or the {cmd:exec()} option -- but not both -- is
required with the {cmd:jdbc load} command.

{phang}
{opt rows(#)} specifies the number of rows to be fetched from the database
result set for each network call.  This option may help improve command
performance.  The default is {cmd:rows(10)}.  Some drivers do not support this
feature.  Note that setting {cmd:rows()} to a large number might require you
to change the amount of heap memory allocated for the JVM with the
{helpb Java utilities:java set heapmax} command.

{phang}
{cmd:clear} permits the data to be loaded, even if there are data already in
memory, and even if that data have changed since the data were last saved.

{phang}
{cmd:case(lower} {c |} {cmd:upper} {c |} {cmd:preserve)} specifies the case of
the variable names after loading.  The default is {cmd:case(preserve)}.


{marker opts_insert}{...}
{title:Options for jdbc insert}

{phang}
{opt table("TableName")} specifies the name of the table stored in a specified
database.

{phang}
{opt rows(#)} specifies the number of result set rows to be sent to the
database for each network call.  This option may help improve command
performance.  The default result set size is 1.  This option does not work
with datasets that contain {cmd:strL}s.  Some drivers do not support this
feature.  Note that setting the {opt rows(#)} to a large number might require
you to change the amount of heap memory allocated for the JVM with the
{helpb Java utilities:java set heapmax} command.

{phang}
{opt overwrite} allows data to be dropped from a database table before the
Stata data in memory are written to the table.  All data from the table are
erased, not just the data from the variable columns that will be replaced.


{marker technote}{...}
{title:Technical note}

{pmore}
Storing your database name, user ID, and password in a Stata do-file,
ado-file, or log file can be a security risk.  Your database vendor might have
software called a wallet that can store this information securely on your
machine.


{marker examples}{...}
{title:Examples}

{pstd}
Create a connection string for the JDBC driver in Stata{p_end}
{phang2}{cmd:. jdbc connect, jar("mysql-connector-java-8.0.22.jar")}
        {cmd:driverclass("com.mysql.cj.jdbc.Driver")}
        {cmd:url("jdbc:mysql://localhost:3306/myDB")}
        {cmd:user("stata") password("stata_pass")}

{pmore}
Going forward, any {cmd:jdbc} command issued will use this
information to connect to the database {cmd:myDB}.

{pstd}
List the table names available from the {cmd:myDB} database{p_end}
{phang2}{cmd:. jdbc showtables}

{pstd}
Display the column names and JDBC data types from the {cmd:auto} table{p_end}
{phang2}{cmd:. jdbc describe "auto"}

{pstd}
Load the {cmd:auto} table into Stata's memory{p_end}
{phang2}{cmd:. jdbc load, table("auto")}{p_end}
{phang2}{cmd:. describe}

{pstd}
Same as above, but only load the {cmd:mpg} column from the {cmd:auto} table
{p_end}
{phang2}{cmd:. jdbc load, exec("SELECT mpg FROM auto;")}{p_end}
{phang2}{cmd:. describe}

{pstd}
Insert data in memory into the {cmd:auto} table{p_end}
{phang2}{cmd:. jdbc insert, table(auto)}

{pstd}
Same as above, but overwrite the data in memory{p_end}
{phang2}{cmd:. jdbc insert, table(auto) overwrite}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:jdbc} {cmd:showdbs} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(n_dbs)}}number of databases displayed{p_end}

{pstd}
{cmd:jdbc} {cmd:showtables} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(n_tables)}}number of tables displayed{p_end}

{pstd}
{cmd:jdbc} {cmd:describe} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(k)}}number of columns displayed{p_end}

{pstd}
{cmd:jdbc} {cmd:load} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(k)}}number of variables loaded{p_end}
{synopt:{cmd:r(N)}}number of observations loaded{p_end}

{pstd}
{cmd:jdbc} {cmd:insert} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(k)}}number of columns inserted{p_end}
{synopt:{cmd:r(N)}}number of rows inserted{p_end}
{p2colreset}{...}
