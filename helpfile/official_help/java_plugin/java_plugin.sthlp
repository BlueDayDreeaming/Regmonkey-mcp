{smcl}
{* *! version 1.2.0  04feb2023}{...}
{vieweralsosee "[P] Java plugin" "mansection P Javaplugin"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] Java intro" "help java intro"}{...}
{vieweralsosee "[P] Java integration" "help java integration"}{...}
{vieweralsosee "[P] Java utilities" "help java utilities"}{...}
{vieweralsosee "[P] javacall" "help javacall"}{...}
{vieweralsosee "Stata-Java API Specification" "browse https://www.stata.com/java/api18"}{...}
{vieweralsosee "Java Version 11 API Specification" "browse https://docs.oracle.com/en/java/javase/11/docs/api/"}{...}
{viewerjumpto "Description" "java_plugin##description"}{...}
{viewerjumpto "Links to PDF documentation" "java_plugin##linkspdf"}{...}
{viewerjumpto "Remarks" "java_plugin##remarks"}{...}
{p2colset 1 20 22 2}{...}
{p2col:{bf:[P] Java plugin} {hline 2}}Introduction to Java plugins{p_end}
{p2col:}({mansection P Javaplugin:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Java plugins are Java programs that you can call from Stata.  When called from
Stata, a Java plugin can interact with Stata's datasets, matrices, macros,
scalars, and more.  Programmers familiar with Java can use Java's extensive
language features.  There are also many third-party libraries available.  If
you are not an experienced Java programmer and you intend to implement a Java
plugin, you should start by learning Java.  Once you become a proficient Java
programmer, writing a Java plugin for Stata should be relatively easy.

{pstd}
If you are interested in writing plugins for Stata in another
language such as C or C++, see {manhelp plugin P}.

{pstd}
Also see {helpb java utilities:[P] Java utilities} for system information
for your Java environment.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection P JavapluginRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.
{p_end}


{marker remarks}{...}
{title:Remarks}

{pstd}
A Java plugin is called or executed using Stata's {cmd:javacall} command.  For
a Java plugin to be useful, it needs to have access to a set of Stata's core
features.  Stata provides Java packages that allow plugins to interact with
Stata; refer to
{browse "https://www.stata.com/java/api18/":Java-Stata API Specification} for
details.  When compiling your Java plugin to use these features, the
{cmd:sfi-api.jar} file needs to be added to the class path of your Java
compiler.  This file is located in {cmd:utilities/jar/}, which can be found in
the directory where Stata was installed.

{pstd}
Once Java source code has been compiled, a Java plugin can be executed from 
Stata by bundling your plugin in a JAR file and then placing the JAR file in
Stata's {help sysdir:ado-path}.  See {manhelp javacall P} for examples and
additional details about loading plugins.

{pstd}
Java plugins can be redistributed just like any other Stata program.  To
redistribute your Java plugin through Stata's {helpb net} command, you must
bundle your compiled program into a JAR file because {cmd:net} copies
{cmd:.class} files as text instead of binary.  Additionally, you should always
write a Stata ado-program as a wrapper to {cmd:javacall} to parse your syntax.

{pstd}
A typical Java standalone program has an entry point through a {cmd:main()}
method, which looks like this:

        {cmd:static void main(String[] args)}

{pstd}
To call a Java plugin from Stata, you must define a similar entry point.
However, there are two important distinctions.  First, you may name your
method whatever you like, as long as it conforms to standard Java naming
requirements.  Second, your method must have a return type of {cmd:int}
instead of {cmd:void}.  Here is an example of a valid method signature that
Stata can call:

        {cmd:static int mymethod(String[] args)}

{pstd}
Let's assume that {cmd:mymethod()} exists and that the compiled Java files
have been placed in an appropriate location.  To call {cmd:mymethod()}, we use
Stata's {cmd:javacall} command.  {cmd:javacall} allows you to invoke any
static method in the class path if that method follows the correct signature
as described above.  For details on class-path behavior, see
{manhelp javacall P}.
{p_end}
