{smcl}
{* *! version 1.0.0  27feb2021}{...}
{vieweralsosee "previously documented" "help prdocumented"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] creturn" "help creturn"}{...}
{viewerjumpto "Syntax" "set_timeout##syntax"}{...}
{viewerjumpto "Description" "set_timeout##description"}{...}
{viewerjumpto "Option" "set_timeout##option"}{...}
{title:Title}

{phang}
Set time limit for connection and transfer


{marker syntax}{...}
{title:Syntax}

    Set time limit for establishing initial connection

{p 8 26 2}
{cmdab:se:t timeout1} {it:#seconds} [{cmd:,} {opt perm:anently}]


    Set time limit for data transfer

{p 8 26 2}
{cmdab:se:t timeout2} {it:#seconds} [{cmd:,} {opt perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:set timeout1} changes the time limit in seconds that Stata imposes for
establishing the initial connection with a remote host.  The default value is
30.  {cmd:set timeout2} changes the time limit in seconds that Stata imposes
for subsequent data transfer with the host.  The default value is 180.  If
these time limits are exceeded, a "connection timed out" message and error
code 2 are produced.  You should seldom need to change these settings.


{marker option}{...}
{title:Option}

{phang}
{opt permanently} specifies that, in addition to making the change right now,
the {cmd:timeout1} and {cmd:timeout2} settings be remembered and become the
default setting when you invoke Stata.
{p_end}
