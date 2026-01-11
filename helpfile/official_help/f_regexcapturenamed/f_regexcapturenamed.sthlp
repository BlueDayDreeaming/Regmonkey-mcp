{smcl}
{* *! version 1.3.0  24jan2023}{...}
{vieweralsosee "[FN] String functions" "mansection FN Stringfunctions"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "help functions" "help functions"}{...}
{vieweralsosee "help string functions" "help string_functions"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "FAQ: What are regular expressions and how can I use them in Stata?" "browse http://www.stata.com/support/faqs/data/regex.html"}{...}
{viewerjumpto "Function" "f_regexcapturenamed##function"}{...}
{viewerjumpto "Example" "f_regexcapturenamed##example"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[FN] String functions}}
{p_end}
{p2col:({mansection FN Stringfunctions:View complete PDF manual entry})}{p_end}
{p2colreset}{...}


{marker function}{...}
{title:Function}

INCLUDE help f_regexcapturenamed


{* If changes to here, also change f_regexcapture.sthlp}{...}
{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. clear}{p_end}
{phang2}{cmd:. input str12 name}

			 name
             1. "Authur Doyle"
	     2. "Jane Doe"
	     3. "Mary Hope"
	     4. "Guy Fawkes"
	     7. end

{pstd}Create new variable containing only the last name{p_end}
{phang2}{cmd:. generate last = regexcapturenamed("last") if regexmatch(name, "^(?<first>[A-Z][a-z]*) (?<last>[A-Z][a-z]*)$")}
{p_end}
