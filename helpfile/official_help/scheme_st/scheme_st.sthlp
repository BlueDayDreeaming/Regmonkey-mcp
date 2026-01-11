{smcl}
{* *! version 1.0.0  10feb2023}{...}
{vieweralsosee "[G-4] Scheme st" "mansection G-4 Schemest"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[G-4] Schemes intro" "help schemes"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[G-3] scheme_option" "help scheme_option"}{...}
{viewerjumpto "Syntax" "scheme_st##syntax"}{...}
{viewerjumpto "Description" "scheme_st##description"}{...}
{viewerjumpto "Links to PDF documentation" "scheme_st##linkspdf"}{...}
{viewerjumpto "Remarks" "scheme_st##remarks"}{...}
{p2colset 1 20 22 2}{...}
{p2col:{bf:[G-4] Scheme st} {hline 2}}Scheme description: st family{p_end}
{p2col:}({mansection G-4 Schemest:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

	{it:schemename}{col 23}Foreground{col 35}Background{col 47}Description
	{hline 70}
	{cmd:stcolor}{...}
{col 23}color{...}
{col 35}white{...}
{col 47}{bf:factory setting}
{...}
        {cmd:stgcolor}{...}
{col 23}color{...}
{col 35}white{...}
{col 47}used in the Stata manuals
{...}
        {cmd:stcolor_alt}{...}
{col 23}color{...}
{col 35}white{...}
{col 47}used by some Stata commands
{...}
        {cmd:stgcolor_alt}{...}
{col 23}color{...}
{col 35}white{...}
{col 47}used in the Stata manuals
	{hline 70}

{pstd}
For instance, you might type 

{p 8 16 2}
{cmd:. graph}
...{cmd:,}
...
{cmd:scheme(stgcolor)}

{p 8 16 2}
{cmd:. set}
{cmd:scheme}
{cmd:stgcolor}
[{cmd:,}
{cmdab:perm:anently}]

{pstd}
See {manhelpi scheme_option G-3} and {manhelp set_scheme G-2:set scheme}.


{marker description}{...}
{title:Description}

{pstd}
Schemes determine the overall look of a graph; see
{manhelp schemes G-4:Schemes intro}.

{pstd}
The {cmd:st} family of schemes is Stata's default scheme as of Stata 18.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection G-4 SchemestRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker remarks}{...}
{title:Remarks}

{pstd}
{cmd:stcolor} is Stata's default scheme.  It is based on 
{helpb scheme_s2:s2color} but has the following modifications: 

{p 8 11 2}
o the width and height are set to 7.5 and 4.5 inches,

{p 8 11 2}
o the background color is white,

{p 8 11 2}
o the legend contains one column and is placed on the right side of the graph,

{p 8 11 2}
o the {it:y}-axis labels are horizontal,

{p 8 11 2}
o the major grid line is dashed,

{p 8 11 2}
o the marker size is small,

{p 8 11 2}
o reference lines and lines added with the {cmd:xline()} and {cmd:yline()}
options are black, and

{p 8 11 2}
o the histogram fill color is {cmd:stc1} with a {cmd:90%} intensity 
while the outline color is {cmd:stc1} with a {cmd:70%} intensity.

{pstd}
{cmd:stcolor}
differs from {cmd:s2color} in a couple other aspects, such as the 
color of the line used for confidence intervals, but we have listed
the major differences.

{pstd}
Scheme {cmd:stgcolor} is the scheme used in the Stata manuals.  It is the
same scheme as {cmd:stcolor} except that the width and height of the
graph are set to 3.987 and 2.392 inches.

{pstd}
For an example of the {cmd:stcolor} scheme, see
{mansection G-4 SchemesintroRemarksandexamplesExamplesofschemes:{it:Examples of schemes}} 
in {it:Remarks and examples} of {bf:[G-4] Schemes intro}.

{pstd}
Scheme {cmd:stcolor_alt} is based on scheme {cmd:stcolor} but has the
following modifications:

{p 8 11 2}
o the width and height are set to 6 and 4 inches, and

{p 8 11 2}
o the legend contains two columns and is placed below the plot region.

{pstd}
Some graph commands that use scheme {opt stcolor_alt} include 
{cmd:tsline}, {cmd:tsrline}, {cmd:fcast graph}, and {cmd:estat acplot}. 
If you would rather use scheme {cmd:stcolor} or any other scheme with
these commands, you can specify the {cmd:scheme()} option.

{pstd}
Scheme {cmd:stgcolor_alt} is used in the Stata manuals; it is the
same scheme as {cmd:stcolor_alt} except that the width and height of the
graph are set to 3.588 and 2.392 inches.
{p_end}
