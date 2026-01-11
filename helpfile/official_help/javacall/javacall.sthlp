{smcl}
{* *! version 1.5.0  04feb2023}{...}
{vieweralsosee "[P] javacall" "mansection P javacall"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] Java intro" "help java intro"}{...}
{vieweralsosee "[P] Java integration" "help java integration"}{...}
{vieweralsosee "[P] Java plugin" "help java plugin"}{...}
{vieweralsosee "[P] Java utilities" "help java utilities"}{...}
{vieweralsosee "Stata-Java API Specification" "browse https://www.stata.com/java/api18/"}{...}
{vieweralsosee "Java Version 11 API Specification" "browse https://docs.oracle.com/en/java/javase/11/docs/api/"}{...}
{viewerjumpto "Syntax" "javacall##syntax"}{...}
{viewerjumpto "Description" "javacall##description"}{...}
{viewerjumpto "Links to PDF documentation" "javacall##linkspdf"}{...}
{viewerjumpto "Options" "javacall##options"}{...}
{p2colset 1 17 19 2}{...}
{p2col:{bf:[P] javacall} {hline 2}}Call a Java plugin{p_end}
{p2col:}({mansection P javacall:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{opt javacall} {it:class} {it:method} [{varlist}] {ifin}{cmd:,}
{c -(}{opt jars(jar_files)}|{opt classpath(classpath)}{c )-}
[{opt args(arg_list)}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:javacall} calls a Java plugin by invoking a static method.  The
{it:method} to be called must be implemented with a specific Java signature in
the following form:

	{cmd:static int} {it:java_method_name}{cmd:(String[] args)}

{pstd}
{cmd:javacall} requires the {it:class} to be a fully 
qualified name that includes the class's package specification.
For example, to call a method named {cmd:method1} from
class {bf:Class1}, which was part of package {bf:com.mydomain} and packaged
in {bf:myjarfile.jar}, the following command would be used:

	{com}. javacall com.mydomain.Class1 method1, jars(myjarfile.jar){txt}

{pstd}
{cmd:javacall} can parse a varlist, along with {helpb if} and {helpb in}
qualifiers.  The
{browse "https://www.stata.com/java/api18/com/stata/sfi/Data.html":Data}
class in the
{browse "https://www.stata.com/java/api18":Java-Stata API Specification}
has methods for interpreting those parsed values.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection P javacallRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt jars(jar_files)} specifies the JAR files to be added to the class path.
{it:jar_files} may be one JAR file or a list of JAR files separated either
by spaces or by semicolons.  Stata will search along the
{help sysdir:ado-path} for the specified JAR files and add them to the Java
class path for the plugin.  Either {opt jars()} or {opt classpath()} must be
specified.

{phang}
{opt classpath(classpath)} specifies the class path to use.  {it:classpath}
may be a single class path or multiple paths specified using a
platform-specific Java class path.  On Windows, multiple paths are
separated by semicolons.  On Mac and Unix, multiple paths are separated
by colons.  Either {cmd:jars()} or {cmd:classpath()} must be specified.

{pmore}
This option is provided as a convenience for use during the development
process.  For example, a developer might use this option to set the class path
to the directory where their compiler is generating {cmd:.class} files,
allowing newly compiled code to be tested quickly without the need to build a
JAR file.  After the development process is complete, a JAR file should be
created, and the {cmd:jars()} option should be used instead.

{phang}
{opt args(args_list)} specifies the {it:args_list} that will be passed to the
Java method as a string array.  If {opt args()} is not specified, the array
will be empty.
{p_end}
