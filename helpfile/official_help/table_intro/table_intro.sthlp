{smcl}
{* *! version 1.0.0  15apr2021}{...}
{vieweralsosee "[R] table intro" "mansection R tableintro"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Description" "table_intro##description"}{...}
{viewerjumpto "Examples" "table_intro##examples"}{...}
{p2colset 1 20 22 2}{...}
{p2col:{bf:[R] table intro} {hline 2}}Introduction to tables of frequencies, summaries, and command results{p_end}
{p2col:}({mansection R tableintro:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Tables allow us to effectively communicate information about our
data and results from our analyses.  The {cmd:table} command
is a flexible tool for creating tables.  It allows you to 
create tabulations, tables of summary statistics, 
tables of results from hypothesis tests, tables of regression 
results, and more.  {cmd:table} also allows you to customize
the table so that it effectively communicates the results. 
 
{synoptset 25}{...}
{synopt:Command}Description{p_end}
{synoptline}
{synopt:{helpb table oneway}}One-way tabulation{p_end}
{synopt:{helpb table twoway}}Two-way tabulation{p_end}
{synopt:{helpb table multiway}}Multiway tables{p_end}
{synopt:{helpb table summary}}Table of summary statistics{p_end}
{synopt:{helpb table hypothesis tests}}Tables of hypothesis tests{p_end}
{synopt:{helpb table regression}}Tables of regression results{p_end}
{synopt:{helpb table}}Table of frequencies, summaries, and command results{p_end}
{synoptline}
{p2colreset}{...}


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}

{pstd}One-way table of frequencies{p_end}
{phang2}{cmd:. table agegrp}

{pstd}One-way table of percentages{p_end}
{phang2}{cmd:. table agegrp, stat(percent)}

{pstd}Three-way table of frequencies{p_end}
{phang2}{cmd:. table (agegrp) (sex race)}

{pstd}Two-way tables for each level of sex{p_end}
{phang2}{cmd:. table (agegrp) (race) (sex)}

{pstd}Table with percentage of observations in each category of sex
and race, for each category of region{p_end}
{phang2}{cmd:. table region, stat(fvpercent sex race) nformat(%5.2f)}

{pstd}Table with pairwise correlations{p_end}
{phang2}{cmd:. table (rowname) (colname), command(r(C): pwcorr age bmi weight)}

{pstd}Table of regression coefficients{p_end}
{phang2}{cmd:. table colname, command(regress bpsystol age bmi)}
{p_end}
