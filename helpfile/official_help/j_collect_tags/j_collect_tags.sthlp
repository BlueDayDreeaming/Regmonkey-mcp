{smcl}
{* *! version 1.0.1  14apr2021}{...}
{vieweralsosee "[TABLES] collect get" "mansection TABLES collect get"}{...}
{vieweralsosee "[TABLES] Intro 2" "mansection TABLES Intro2"}{...}

{marker define}{...}
{title:Adding tags to collected results}

{pstd}
Values in a collection are organized according to tags.  These
tags are later used to lay out and customize a table.  Stata
automatically adds tags to each value in the collection when the
results are collected.  You may add your own tags as well. 
  
{pstd}
A tag comprises dimensions and levels and is written as 
{cmd:{it:dimension}[{it:level}]}.  For example, if you are collecting
results from a regression model and want to tag these results 
with the dimension {cmd:model} and the level {cmd:1}, you can type

{phang2}{cmd:model[1]}

{pstd}
The level may also be a string, so you can instead type

{phang2}{cmd:model[reduced]}

{pstd}
If the string includes spaces, it must be enclosed in quotation marks
such as

{phang2}{cmd:model["M 1"]}

{pstd}
You may attach more than one tag to your collected results.  You could
type, for instance,

{phang2}{cmd:model[1] group[A]}

{pstd}
See {manlink TABLES Intro 2} to learn more about tags, dimensions, and 
levels. 
{p_end}
