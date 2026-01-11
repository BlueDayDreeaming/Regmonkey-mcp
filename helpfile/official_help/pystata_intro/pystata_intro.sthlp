{smcl}
{* *! version 1.1.1  23jan2023}{...}
{vieweralsosee "[P] PyStata intro" "mansection P PyStataintro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "Stata-Python API Specification" "browse https://www.stata.com/python/"}{...}
{vieweralsosee "[P] PyStata integration" "help pystata integration"}{...}
{vieweralsosee "[P] PyStata module" "help pystata module"}{...}
{viewerjumpto "Description" "pystata_intro##description"}{...}
{p2colset 1 22 24 2}{...}
{p2col:{bf:[P] PyStata intro} {hline 2}}Introduction to using Python and Stata together{p_end}
{p2col:}({mansection P PyStataintro:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Stata provides two ways for Python and Stata to interact, and we refer to
these mechanisms collectively as PyStata.

{pstd}
First, Python can be invoked from a running Stata session so that Python's
extensive language features can be leveraged from within Stata.  We call this
Python integration.  With Python integration, you can embed and execute Python
code interactively, or in do-files and ado-files.  You can read more about
using Python from within Stata in
{manhelp pystata_integration P:PyStata integration}.

{pstd}
Second, Stata can be invoked from a standalone Python environment via the
{help pystata module:pystata} Python package.  It includes three
{browse "https://ipython.org/":IPython} (interactive Python) magic commands
and a suite of API functions for interacting with Stata from within Python.
With these tools, you can access Stata and Mata conveniently in an IPython
kernel-based environment (for example, Jupyter Notebook and console, and
Jupyter Lab and console), in other environments that support the IPython
kernel (for example, Spyder IDE and PyCharm IDE), or when accessing Python
from a command line (for example, Windows Command Prompt, macOS terminal,
Unix terminal, and Python's IDLE).  See
{manhelp pystata_module P:PyStata module} for more details about calling Stata
from within Python.

{pstd}
Whether you are integrating Python into Stata or Stata into Python, you can
use the {browse "https://www.stata.com/python/api18/":{bf:sfi}} (Stata Function
Interface) module to interact Python's capabilities with Stata's core
features.  Within the module, classes are defined to provide access to Stata's
current dataset, frames, macros, scalars, matrices, value labels,
characteristics, global Mata matrices, and more.  Refer to Stata's
{browse "https://www.stata.com/python/api18/":Python API documentation} for
more details.
{p_end}
