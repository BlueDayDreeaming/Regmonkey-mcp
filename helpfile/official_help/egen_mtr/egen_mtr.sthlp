{smcl}
{* *! version 1.3.1  15mar2022}{...}
{vieweralsosee "previously documented" "help prdocumented"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] collapse" "help collapse"}{...}
{vieweralsosee "[D] generate" "help generate"}{...}
{viewerjumpto "Syntax" "egen_mtr##syntax"}{...}
{viewerjumpto "Description" "egen_mtr##description"}{...}
{p2colset 1 19 21 2}{...}
{p2col:{bf:[D] egen mtr()} {hline 2}}Extensions to generate{p_end}
{p2col:}({browse "http://www.stata.com/manuals16/degen.pdf":View complete PDF manual entry}){p_end}
{p2colreset}{...}

{pstd}
{cmd:egen mtr()} continues to work but, as of Stata 17, is no longer an
official part of Stata and is no longer being updated.  Marginal tax rates are 
available for years 1930 {ul:<} {it:year} {ul:<} 2016.  This is the original 
help file, which we will no longer update, so some links may no longer work.


{marker syntax}{...}
{title:Syntax}

{p 8 14 2}
{cmd:egen} {dtype} {newvar} {cmd:=} {it:fcn}{cmd:(}{it:arguments}{cmd:)} {ifin} 
[{cmd:,} {it:options}]

{phang}
{cmd:by} is allowed with some of the {cmd:egen} functions, as noted below.

{phang}
where depending on the {it:fcn}, {it:arguments} refers to an expression,
{it:varlist}, or {it:numlist}, and the {it:options} are also {it:fcn}
dependent, and where {it:fcn} is

{phang2}
{opt mtr(year income)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It returns the U.S. marginal income tax
rate for a married couple with taxable income {it:income} in year {it:year},
where 1930 {ul:<} {it:year} {ul:<} 2016.  {it:year} and {it:income} may be
specified as variable names or constants; for example,
{bind:{cmd:mtr(1993 faminc)}},
{cmd:mtr(surveyyr 28000)}, or {cmd:mtr(surveyyr faminc)}.  A blank or comma
may be used to separate {it:income} from {it:year}.


{marker description}{...}
{title:Description}

{pstd}
{cmd:egen} creates {newvar} of the optionally specified storage type equal to
{it:fcn}{cmd:(}{it:arguments}{cmd:)}.  Here {it:fcn}{cmd:()} is a function
specifically written for {cmd:egen}, as documented below or as written by
users.  Only {cmd:egen} functions may be used with {cmd:egen}, and
conversely, only {cmd:egen} may be used to run {cmd:egen} functions.

{pstd}
Depending on {it:fcn}{cmd:()}, {it:arguments}, if present, refers to an
expression, {varlist}, or a {it:{help numlist}}, and the {it:options}
are similarly {it:fcn} dependent.  Explicit subscripting (using
{cmd:_N} and {cmd:_n}), which is commonly used with {cmd:generate}, should not
be used with {cmd:egen}; see {help subscripting}.
{p_end}
