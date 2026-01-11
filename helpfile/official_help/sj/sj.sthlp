{smcl}
{* *! version 2.0.0  13jan2023}{...}
{vieweralsosee "[R] sj" "mansection R sj"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] net" "help net"}{...}
{vieweralsosee "[R] net search" "help net_search"}{...}
{vieweralsosee "[R] search" "help search"}{...}
{vieweralsosee "[R] update" "help update"}{...}
{vieweralsosee "whatsnew" "help whatsnew"}{...}
{findalias asfrsj}{...}
{viewerjumpto "Description" "sj##description"}{...}
{viewerjumpto "Links to PDF documentation" "sj##linkspdf"}{...}
{viewerjumpto "Obtaining community-contributed additions from the SJ" "sj##software"}{...}
{p2colset 1 11 13 2}{...}
{p2col:{bf:[R] sj} {hline 2}}Stata Journal installation instructions{p_end}
{p2col:}({mansection R sj:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
The {bf:Stata Journal} (SJ) is a quarterly journal containing articles
about statistics, data analysis, teaching methods, and effective use of
Stata's language.  The SJ publishes reviewed articles with shorter notes and
comments, regular columns, tips, book reviews, and other material of interest
to researchers applying statistics in a variety of disciplines.  The SJ began
publication in the fourth quarter of 2001 with SJ Volume 1 Number 1.  You can
read all about the Stata Journal at {browse "https://www.stata-journal.com"}.

{pstd}
The SJ is a printed and electronic journal with corresponding
software.  You must subscribe to the SJ; see
{browse "https://www.stata-journal.com/subscription/"}
to purchase a subscription or an individual article.  Electronic copies of SJ
articles that are older than three years are available at no charge from
{browse "https://www.stata-journal.com/archives.html"}.

{pstd}
The software is available at no charge; see {help sj##software:below} for
installation instructions.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R sjRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker software}{...}
{title:Obtaining community-contributed additions from the SJ}

{pstd}
The SJ community-contributed additions are easily obtained.
You can {net "from https://www.stata-journal.com/software":click here}

{p 4 15 2}Or {space 4} 1) Select {bf:Help > SJ and community-contributed features}{p_end}
{p 12 15 2}2) Click on Stata Journal{p_end}

{pstd}
Or use the command line and type

	    {inp:. net from https://www.stata-journal.com/software}

{pstd}
See {manhelp net R}.  What to do next will be obvious.
{p_end}
