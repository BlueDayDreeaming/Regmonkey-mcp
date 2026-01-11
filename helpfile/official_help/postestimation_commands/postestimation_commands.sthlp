{smcl}
{* *! version 1.2.0  16mar2023}{...}
{findalias asfrestimate}{...}
{findalias asfrestadv}{...}
{title:Title}

{pstd}
Quick reference for postestimation commands


{title:Description}

{pstd}
This entry provides a quick reference for Stata's postestimation commands.  The
table below lists Stata's standard postestimation commands.  Click on the blue
links to see details and examples for each of the commands.

{pstd}
Some estimation commands do not allow all the standard postestimation commands
because it would not be statistically appropriate.  Also, some estimation
commands allow additional special-interest postestimation commands.

{pstd}
To see a list of all the postestimation commands available for a particular
estimation command, type  {cmd:help} {it:estcmd} {cmd:postestimation}; e.g.,
{cmd:help logistic postestimation}.

{pstd}
Also, Stata's Postestimation Selector automatically determines which
postestimation commands are available after an estimation command is run; see
{help postest}.

{synoptset 17}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_contrast
INCLUDE help post_estatic
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_estimates
INCLUDE help post_etable
INCLUDE help post_forecast
INCLUDE help post_hausman
INCLUDE help post_lincom
INCLUDE help post_linktest
INCLUDE help post_lrtest
INCLUDE help post_margins
INCLUDE help post_marginsplot
INCLUDE help post_nlcom
{p2col :{helpb predict}}predictions, residuals, influence statistics, and other diagnostic measures{p_end}
INCLUDE help post_predictnl
INCLUDE help post_pwcompare
INCLUDE help post_suest
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}
{p2colreset}{...}
