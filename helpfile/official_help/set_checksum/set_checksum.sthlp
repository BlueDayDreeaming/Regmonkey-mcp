{smcl}
{* *! version 1.0.0  27feb2021}{...}
{vieweralsosee "previously documented" "help prdocumented"}{...}
{viewerjumpto "Syntax" "set_checksum##syntax"}{...}
{viewerjumpto "Description" "set_checksum##description"}{...}
{viewerjumpto "Option" "set_checksum##option"}{...}
{title:Title}

{phang}
Verify that files downloaded without error


{marker syntax}{...}
{title:Syntax}

{p 8 12 2}
{opt se:t}
{cmd:checksum}
{c -(}{cmd:on}|{cmd:off}{c )-}
[{cmd:,} {opt perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{opt set checksum on} tells Stata to verify that
files downloaded over a network have been received without error.

{pstd}
{opt set checksum off}, which is the default, tells Stata to bypass the
file verification.


{marker option}{...}
{title:Option}

{phang}
{opt permanently} specifies that, in addition to making the change right
now, the {opt checksum} setting be remembered and become the default
setting when you invoke Stata.
{p_end}
