{smcl}
{* *! version 1.2.0  04feb2023}{...}
{vieweralsosee "[P] Java integration" "mansection P Javaintegration"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] Java intro" "help java intro"}{...}
{vieweralsosee "[P] Java plugin" "help java plugin"}{...}
{vieweralsosee "[P] Java utilities" "help java utilities"}{...}
{vieweralsosee "[P] javacall" "help javacall"}{...}
{vieweralsosee "Stata-Java API Specification" "browse https://www.stata.com/java/api18/"}{...}
{vieweralsosee "Java Version 11 API Specification" "browse https://docs.oracle.com/en/java/javase/11/docs/api/"}{...}
{viewerjumpto "Syntax" "java integration##syntax"}{...}
{viewerjumpto "Description" "java integration##description"}{...}
{viewerjumpto "Links to PDF documentation" "java integration##linkspdf"}{...}
{viewerjumpto "Option" "java integration##option"}{...}
{viewerjumpto "Examples" "java integration##examples"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[P] Java integration} {hline 2}}Java integration for Stata{p_end}
{p2col:}({mansection P Javaintegration:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Syntax is presented under the following headings:

        {help java integration##syntax1:Calling Java from Stata}
        {help java integration##syntax2:Instance commands}


{marker syntax1}{...}
    {title:Calling Java from Stata}

{phang}
    Enter Java environment

{p 8 16 2}
{cmd:java}
[{varlist}]
{ifin}
[{cmd:,}
{opth shared:(Java integration##keyname:keyname)}]
[{cmd::}]


{phang}
    Execute Java simple statements

{p 8 16 2}
{cmd:java}
[{varlist}]
{ifin}
[{cmd:,}
{opth shared:(Java integration##keyname:keyname)}]
{cmd::} {help java integration##javaistmt:{it:istmt}}


{phang}
    Clear all instances of the Java environment

{p 8 16 2}
{cmd:java clear}


{p 4 6 2}
A colon ({cmd::}) tells the Java instances to exit the interactive mode if an
error is encountered.

{marker javaistmt}{...}
{p 4 6 2}
{it:istmt} is either one Java simple statement or several simple statements
separated by semicolons.


{marker syntax2}{...}
    {title:Instance commands}

{pstd}
The following commands can be issued inside the Java environment:

{phang}
    Exit the Java session

{p 8 16 2}
{cmd:end}


{phang}
    Show help information about the rest of the Java instance commands

{p 8 16 2}
{cmd:/help}


{phang}
    Set or display the class-path for the environment.  When called without an
    argument, the current class-path will be displayed.  The class-path must
    be set before calling anything depending on it; otherwise, you must call
    {cmd:/reset}.

{p 8 16 2}
{cmd:/cp} [{it:jar_file}{c |}{it:path}]

{phang}
    Read a Java file, and execute the source in Stata's Java environment

{p 8 16 2}
{cmd:/open} {it:file}{c |}{it:path}


{phang}
    Show all imported packages

{p 8 16 2}
{cmd:/imports}


{phang}
    Reset the instance as if it were completely new

{p 8 16 2}
{cmd:/reset}


{phang}
    Show all active and inactive variables

{p 8 16 2}
{cmd:/vars}


{phang}
    Show all method declarations and unresolved references if they exist

{p 8 16 2}
{cmd:/methods}


{phang}
    Show all type declarations and unresolved references if they exist

{p 8 16 2}
{cmd:/types}


{phang}
    Show all source snippets given in the current Java environment

{p 8 16 2}
{cmd:/list}


{marker description}{...}
{title:Description}

{pstd}
{cmd:java} creates an instance of a Java environment for executing Java code
within Stata.  In this environment, Java code does not need to be compiled or
bundled into a Java Archive (JAR) file.  This allows Java code to be executed
interactively, in do-files, and in ado-files.  Stata's datasets, matrices,
macros, scalars, and more can be accessed using the
{browse "https://www.stata.com/java/api18":Java-Stata API Specification}.

{pstd}
{cmd:java}[{cmd::}] creates a Java environment in which Java code can be
executed in a Read-Evaluate-Print-Loop environment, similar to JShell in
Java 9 and later versions.

{pstd}
{cmd:java:} {it:istmt} executes one Java simple statement or several
simple statements separated by semicolons.

{pstd}
{cmd:java} {cmd:clear} clears all instances of the Java environment.  This
means that the global environment and all environments associated with
ado-files will be destroyed.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection P JavaintegrationRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{marker keyname}{...}
{phang}
{opt shared(keyname)} specifies that a shareable instance of Java, 
named {it:keyname}, be invoked.  This allows you to share an instance across 
ado-files.  {it:keyname} must be a valid Stata name.
{p_end}


{marker examples}{...}
{title:Examples}

{pstd}Enter Java interactive environment and execute Java code{p_end}
	{cmd:java:}
	{cmd:int x = 1}
	{cmd:int y = 2}
	{cmd:int z = x + y}
	{cmd:System.out.println("z: " + z)}
	{cmd:ArrayList<Integer> arr = new ArrayList<>(Arrays.asList(3, 5, 2, 4, 1))}
	{cmd:Collections.sort(arr)}
	{cmd:System.out.println(arr.toString())}
	{cmd:end}

{pstd}Create and list variables{p_end}
	{cmd:java:}
	{cmd:int x = 1, y = 2}
	{cmd:/vars}
	{cmd:end}

{pstd}Run a Stream<String> match filter on {cmd:auto.dta}{p_end}
	{cmd:sysuse auto, clear}
	{cmd:java:}
	{cmd:LinkedList<String> arr = new LinkedList<>();}
	{cmd:int makeIndex = Data.getVarIndex("make");}
	{cmd:long obs = Data.getObsTotal();}
	{cmd:for (int i = 1; i <= obs; i++)} {cmd:{c -(}}
		{cmd:arr.add(Data.getStr(makeIndex, i));}
	{cmd:{c )-}}
	{cmd:/* Do any of the items match "po*...*ix" (Pont. Grand Prix) ? */}
	{cmd:boolean match = arr.stream().anyMatch(s ->}
			{cmd:s.toLowerCase().startsWith("po")}
			{cmd:&& s.toLowerCase().endsWith("ix"));}
	{cmd:end}
