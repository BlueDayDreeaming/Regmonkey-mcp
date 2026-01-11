{smcl}
{* *! version 1.0.1  09apr2021}{...}
{vieweralsosee "[P] set sortmethod" "mansection P setsortmethod"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] creturn" "help creturn"}{...}
{vieweralsosee "[R] set" "help set"}{...}
{vieweralsosee "[P] set sortrngstate" "help sortrngstate"}{...}
{vieweralsosee "[D] sort" "help sort"}{...}
{viewerjumpto "Syntax" "set_sortmethod##syntax"}{...}
{viewerjumpto "Description" "set_sortmethod##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_sortmethod##linkspdf"}{...}
{viewerjumpto "Remarks: Overview and version control" "set_sortmethod##remarks"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[P] set sortmethod} {hline 2}}Specify a sort method{p_end}
{p2col:}({mansection P setsortmethod:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:set sortmethod}
{c -(}{cmd:default} | {cmd:fsort} | {cmd:qsort}{c )-}


{p 4 6 2}
{cmd:fsort} is the current, faster sort.{p_end}
{p 4 6 2}
{cmd:qsort} is the sort prior to Stata 17.{p_end}
{p 4 6 2}
{cmd:default} is whichever of {cmd:fsort} or {cmd:qsort} was the 
default for the currently set user version.


{marker description}{...}
{title:Description}

{pstd}
The default sort method was changed in Stata 17 to offer faster performance.
The new method is designated {cmd:fsort}.  Prior to Stata 17, the method was
{cmd:qsort}.  {cmd:set sortmethod} lets you explicitly choose between the two
methods.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection P setsortmethodRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker remarks}{...}
{title:Remarks: Overview and version control}

{pstd}
The default sort method was changed in Stata 17 to offer improved sort
performance.  The new sorter is a modified quicksort with a three-way
partition and switches to an insertion sort algorithm when the problem size is
less than 8.  This method is designated {cmd:fsort}.  Prior to Stata 17, the
method was {cmd:qsort} -- a standard quicksort algorithm.

{pstd}
{cmd:sort} follows {help version:user version} control, so all existing
programs and ado-file commands will automatically use the new faster
{cmd:fsort} regardless of the version specified in the program.  Conversely,
version-controlled do-files will use whichever {cmd:sort} was the default at
the time of the version specified in the do-file.  Likewise, interactive use of
{cmd:sort} will use whichever version was the default for the current
{cmd:version}.
{p_end}
