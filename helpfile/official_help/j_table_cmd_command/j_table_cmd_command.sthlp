{smcl}
{* *! version 1.0.1  13apr2021}{...}
{vieweralsosee "[R] table" "mansection R table"}{...}

{title:Specifying a command to be run by {cmd:table}}

{pstd}
{helpb table} allows you to run another Stata command and place 
stored results from that command into the table.

{pstd} 
You simply type the full command, including options, that you wish
to run.  The only restriction is that the command may not include an 
{cmd:if} clause, {cmd:in} range, or weight specification.  However, 
{cmd:if}, {cmd:in}, and weights may be specified directly with 
{cmd:table}.
{p_end}

