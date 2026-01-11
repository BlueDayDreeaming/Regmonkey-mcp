{smcl}
{* *! version 1.1.2  31jan2023}{...}
{vieweralsosee "[P] PyStata module" "mansection P PyStatamodule"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "Stata-Python API Specification" "browse https://www.stata.com/python/"}{...}
{vieweralsosee "[P] PyStata intro" "help pystata intro"}{...}
{vieweralsosee "[P] PyStata integration" "help pystata integration"}{...}
{viewerjumpto "Description" "pystata_module##description"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[P] PyStata module} {hline 2}}Python package pystata to call Stata from Python{p_end}
{p2col:}({mansection P PyStatamodule:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
The pystata Python package allows you to call Stata from within Python.  It 
includes two sets of tools for interacting with Stata from within Python:

{p 8 11 2}
1. Three IPython magic commands:
{browse "https://www.stata.com/python/pystata18/notebook/Magic%20Commands1.html":{bf:stata}},
{browse "https://www.stata.com/python/pystata18/notebook/Magic%20Commands2.html":{bf:mata}}, and
{browse "https://www.stata.com/python/pystata18/notebook/Magic%20Commands3.html":{bf:pystata}}

{p 8 11 2}
2. A suite of API functions

{pstd}
The magic commands can be used to access Stata and Mata conveniently in an
{browse "https://ipython.org/":IPython} (interactive Python) kernel-based
environment, such as Jupyter Notebook and console, and Jupyter Lab and
console, and within other environments that support the IPython kernel, such
as Spyder IDE and PyCharm IDE.

{pstd}
The API functions can be used to interact with Stata and Mata from within both
IPython and non-IPython environments.  For example, they can be used when
accessing Python from a Jupyter Notebook or from a command line, such as
Python's IDLE, the Windows Command Prompt, a macOS terminal, or a Unix
terminal.

{pstd}
Online documentation for the pystata Python package is available at
{browse "https://www.stata.com/python/pystata18":https://www.stata.com/python/pystata}.

{pstd}
The magic commands and API functions both can be used together with the
{browse "https://www.stata.com/python/api18/":{bf:sfi}}
(Stata Function Interface) module, making it easier to interact between Stata
and Python.

{pstd}
Note that the pystata Python package is to call Stata from within the Python
environment. If you are instead interested in calling Python from within Stata,
see {manhelp pystata_integration P:PyStata integration}.
{p_end}
