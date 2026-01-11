{smcl}
{* *! version 1.0.0  25mar2021}{...}
{vieweralsosee "[P] set sortrngstate" "mansection P setsortrngstate"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] creturn" "help creturn"}{...}
{vieweralsosee "[R] set" "help set"}{...}
{vieweralsosee "[P] set sortmethod" "help sortmethod"}{...}
{vieweralsosee "[D] sort" "help sort"}{...}
{viewerjumpto "Syntax" "set_sortrngstate##syntax"}{...}
{viewerjumpto "Description" "set_sortrngstate##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_sortrngstate##linkspdf"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[P] set sortrngstate} {hline 2}}Set the state of sort's
randomizer{p_end}
{p2col:}({mansection P setsortrngstate:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:set sortrngstate} {it:#}

{p 8 16 2}
{cmd:set sortrngstate} {it:statecode}

{p 8 16 2}
{cmd:local} {it:statecode} {cmd:=} {cmd:c(sortrngstate)}


{p 4 6 2}
{it:#} is any number between 0 and 2^{31}-1 (or 2,147,483,647).{p_end}
{p 4 6 2}
{it:statecode} is a random-number state previously obtained from
{helpb creturn} value {cmd:c(sortrngstate)}.


{marker description}{...}
{title:Description}

{pstd}
Stata's {cmd:sort} command jumbles the data into a random order before sorting
it.  This means that tied values of the sort variables may result in
observations being sorted differently across multiple runs of the same
{cmd:sort} command.  {cmd:set sortrngstate}, combined with the c-class system
parameter {cmd:c(sortrngstate)}, allows you to hold and restore the state of
the randomizer (really a jumbler) that {cmd:sort} uses prior to sorting.  It
affects the commands {cmd:sort} and {cmd:gsort}, as well as any commands that
use sorting as part of their computation.

{pstd}
This is a low-level utility that even the most sophisticated programmers are
unlikely to need.  If you are looking to perform reproducible sorts when you
have tied values of the key variables for some observations, instead see
{mansection D sortRemarksandexamplesSortingwithties:{it:Sorting with ties}}
in {bf:[D] sort}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection P setsortrngstateRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.
{p_end}
