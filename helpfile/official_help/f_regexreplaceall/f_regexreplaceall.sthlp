{smcl}
{* *! version 1.3.0  24jan2023}{...}
{vieweralsosee "[FN] String functions" "mansection FN Stringfunctions"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "help functions" "help functions"}{...}
{vieweralsosee "help string functions" "help string_functions"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "FAQ: What are regular expressions and how can I use them in Stata?" "browse http://www.stata.com/support/faqs/data/regex.html"}{...}
{viewerjumpto "Function" "f_regexreplaceall##function"}{...}
{viewerjumpto "Example" "f_regexreplaceall##example"}{...}
{p2colset 1 26 28 2}{...}
{p2col:{bf:[FN] String functions}}
{p_end}
{p2col:({mansection FN Stringfunctions:View complete PDF manual entry})}{p_end}
{p2colreset}{...}


{marker function}{...}
{title:Function}

INCLUDE help f_regexreplaceall


{* If changes to here, also change f_regexreplace.sthlp}{...}
{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. clear}{p_end}
{phang2}{cmd:. local emailre =  "^[^@ ]+@[^@ ]+\.[^@ \.]{2,}$"}{p_end}
{phang2}{cmd:. input str30 email}

			 email
             1. "john.doe@stata.com"
	     2. "space not allowed@gmail.com"
	     3. "two@notallowed@hotmail.com"
	     4. "@cannotbefirst.yahoo.us"
	     5. "tech-support@STATA.com"
             6. "service@STata.com"
	     7. end

{pstd}Check whether the email addresses are valid by using regular expression
{cmd:emailre}{p_end}
{phang2}{cmd:. generate isemailvalid = regexmatch(email, "`emailre'")}{p_end}
{phang2}{cmd:. list}

{pstd}Lowercase "stata" in the above example using {cmd:1} in the fourth
argument set to ignore the case{p_end}
{phang2}{cmd:. generate newemail = regexreplace(email, "stata", "stata", 1)}{p_end}
{phang2}{cmd:. list}{p_end}
