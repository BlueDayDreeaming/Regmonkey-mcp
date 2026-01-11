{smcl}
{* *! version 1.5.0  04feb2023}{...}
{vieweralsosee "[P] Java intro" "mansection P Javaintro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] Java integration" "help java integration"}{...}
{vieweralsosee "[P] Java plugin" "help java plugin"}{...}
{vieweralsosee "[P] Java utilities" "help java utilities"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] javacall" "help javacall"}{...}
{vieweralsosee "Stata-Java API Specification" "browse https://www.stata.com/java/api18"}{...}
{vieweralsosee "Java Version 11 API Specification" "browse https://docs.oracle.com/en/java/javase/11/docs/api/"}{...}
{viewerjumpto "Description" "java_intro##description"}{...}
{p2colset 1 19 21 2}{...}
{p2col:{bf:[P] Java intro} {hline 2}}Introduction to Java plugins{p_end}
{p2col:}({mansection P Javaintro:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Access to the Java platform in Stata comes in two forms,
{help Java integration} and {help java_plugin:Java plugins}.

{pstd}
Java integration is a drop-in environment similar to JShell, where
Java code can be executed directly in Stata. This allows Java code to be
invoked and executed interactively, in do-files, and in ado-files.
Note that JShell is a console application available in
Java Development Kit version 9 and later that allows for interactive
Java programming and prototyping. While Stata's implementation is similar
to JShell, it is by design not the same.

{pstd}
Java plugins are Java programs that must be compiled and bundled into a Java
Archive file.  These files are invoked using the {cmd:javacall} command, which
requires that a special method be defined that serves as an entry point for
the plugin.  For details about the signature of this method, see
{manhelp javacall P}.

{pstd}
Whether you use Java integration or Java plugins, Stata provides Java packages
to facilitate communication between the Java platform and Stata; refer to
{browse "https://www.stata.com/java/api18":Java-Stata API Specification}
for details.

{pstd}
Also see {manhelp java_utilities P:Java utilities} for system information
for your Java environment.
{p_end}
