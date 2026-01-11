{smcl}
{* *! version 2.0.0  14mar2023}{...}
{viewerdialog estat "dialog estat"}{...}
{vieweralsosee "[META] estat heterogeneity (me)" "mansection META estatheterogeneity(me)"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[META] meta me postestimation" "help meta me postestimation"}{...}
{vieweralsosee "[META] meta meregress" "help meta meregress"}{...}
{vieweralsosee "[META] meta multilevel" "help meta multilevel"}{...}
{viewerjumpto "Syntax" "estat heterogeneity me##syntax"}{...}
{viewerjumpto "Menu for estat" "estat heterogeneity me##menu_estat"}{...}
{viewerjumpto "Description" "estat heterogeneity me##description"}{...}
{viewerjumpto "Links to PDF documentation" "estat heterogeneity me##linkspdf"}{...}
{viewerjumpto "Option" "estat heterogeneity me##option"}{...}
{viewerjumpto "Example" "estat heterogeneity me##example"}{...}
{viewerjumpto "Stored results" "estat heterogeneity me##results"}{...}
{p2colset 1 36 38 2}{...}
{p2col:{bf:[META] estat heterogeneity (me)} {hline 2}}Compute multilevel
heterogeneity statistics{p_end}
{p2col:}({mansection META estatheterogeneity(me):View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:estat} {opt het:erogeneity}
[{cmd:,} {opt relev:el(levelvar)}]


INCLUDE help menu_estat


{marker description}{...}
{title:Description}

{pstd}
{cmd:estat heterogeneity} computes multilevel heterogeneity statistics
after multilevel meta-regression fit by {cmd:meta multilevel} or
{cmd:meta meregress}. 


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection META estatheterogeneity(me)Remarksandexamples:Remarks and examples}

        {mansection META estatheterogeneity(me)Methodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{dlgtab:Main}

{phang}
{opt relevel(levelvar)} displays the amount of the total heterogeneity
that can be attributed to a specific level of hierarchy defined by
{it:levelvar}.  This option affects the multilevel Higgins-Thompson I^2
statistic. 


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse schoolcal}{p_end}
{phang2}{cmd:. meta meregress stdmdiff || district: || school:, essevariable(se)}

{pstd}Compute the multilevel Cochran and Higgins-Thompson heterogeneity
statistics{p_end}
{phang2}{cmd:. estat heterogeneity}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:estat heterogeneity} stores the following in {cmd:r()}: 

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt :{cmd:r(I2_Q)}}Cochran I^2_Q heterogeneity statistic{p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt :{cmd:r(I2_HT)}}Higgins-Thompson I^2_{HT} and I^2_{HT,l} heterogeneity statistics{p_end}
{p2colreset}{...}
