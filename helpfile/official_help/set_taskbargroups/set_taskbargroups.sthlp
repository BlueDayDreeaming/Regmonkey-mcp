{smcl}
{* *! version 1.0.0  21nov2022}{...}
{vieweralsosee "[R] set" "mansection R set"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] query" "help query"}{...}
{viewerjumpto "Syntax" "set_taskbargroups##syntax"}{...}
{viewerjumpto "Description" "set_taskbargroups##description"}{...}
{title:Title}

{phang}
Specify whether to enable taskbar grouping of windows (Windows only)


{marker syntax}{...}
{title:Syntax}

{p 8 22 2}
	{cmd:set taskbargroups} {c -(} {cmd:on} | {cmd:off} {c )-}


{marker description}{...}
{title:Description}

{pstd}
{cmd:set taskbargroups} specifies whether to enable taskbar grouping of
windows in Stata.  This command applies only when running multiple instances
of Stata.  Taskbar grouping allows different instances of Stata to be placed
separately on the Windows taskbar.  This command applies only to Windows
computers.

{pstd}
{cmd:on} (the default) specifies that the windows for each Stata session be
grouped separately on the Windows taskbar.  {cmd:off} specifies that all Stata
windows be grouped together under the same taskbar icon, regardless if
multiple Stata sessions are running.
{p_end}
