{smcl}
{* *! version 1.2.14  18mar2021}{...}
{viewerdialog sktest "dialog sktest"}{...}
{vieweralsosee "[R] sktest" "mansection R sktest"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] Diagnostic plots" "help diagnostic_plots"}{...}
{vieweralsosee "[R] ladder" "help ladder"}{...}
{vieweralsosee "[R] lv" "help lv"}{...}
{vieweralsosee "[MV] mvtest normality" "help mvtest_normality"}{...}
{vieweralsosee "[R] swilk" "help swilk"}{...}
{viewerjumpto "Syntax" "sktest##syntax"}{...}
{viewerjumpto "Menu" "sktest##menu"}{...}
{viewerjumpto "Description" "sktest##description"}{...}
{viewerjumpto "Links to PDF documentation" "sktest##linkspdf"}{...}
{viewerjumpto "Option" "sktest##option"}{...}
{viewerjumpto "Example" "sktest##example"}{...}
{viewerjumpto "Stored results" "sktest##results"}{...}
{viewerjumpto "References" "sktest##references"}{...}
{p2colset 1 15 17 2}{...}
{p2col:{bf:[R] sktest} {hline 2}}Skewness and kurtosis tests for
normality{p_end}
{p2col:}({mansection R sktest:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:sktest}
{varlist}
{ifin}
[{it:{help sktest##weight:weight}}]
[{cmd:,} {it:options}]

{synoptset 26 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opt noadj:ust}}do not adjust the overall chi-squared test statistic
and its {it:p}-value{p_end}

{synopt :{cmd:nolstretch}}do not automatically widen table for long variable
names{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
{opt aweight}s and {opt fweight}s are allowed; see {help weight}.{p_end}
{p 4 6 2}
{cmd:nolstretch} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests >}
   {bf:Distributional plots and tests > Skewness and kurtosis normality tests}


{marker description}{...}
{title:Description}

{pstd}
For each variable in {varlist}, {opt sktest} presents a test for
normality based on skewness and another based on kurtosis and then combines
the two tests into an overall test statistic.  {opt sktest} requires a minimum
of eight observations to make its calculations.  See
{manhelp mvtest_normality MV:mvtest normality} for multivariate tests of
normality.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R sktestQuickstart:Quick start}

        {mansection R sktestRemarksandexamples:Remarks and examples}

        {mansection R sktestMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{dlgtab:Main}

{phang}
{opt noadjust} suppresses the empirical adjustment made by 
{help sktest##R1991:Royston (1991)}
to the overall chi-squared test statistic and its {it:p}-value and presents the
unaltered test as described by
{help sktest##DBD1990:D'Agostino, Balanger, and D'Agostino (1990)}.

{pstd}
The following option is available with {opt sktest} but is not shown in the
dialog box:

{phang}
{cmd:nolstretch};
see {helpb estimation options:[R] Estimation options}.


{marker example}{...}
{title:Example}

{phang}{cmd:. sysuse auto}{p_end}
{phang}{cmd:. sktest mpg trunk}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:sktest} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{synopt:{cmd:r(chi2)}}overall chi-squared{p_end}
{synopt:{cmd:r(p_skew)}}{it:p}-value for test based on skewness{p_end}
{synopt:{cmd:r(p_kurt)}}{it:p}-value for test based on kurtosis{p_end}
{synopt:{cmd:r(p_chi2)}}{it:p}-value for overall chi-squared test{p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(table)}}matrix of displayed results, one row per variable{p_end}
{p2colreset}{...}


{marker references}{...}
{title:References}

{marker DBD1990}{...}
{phang}
D'Agostino, R. B., A. J. Belanger, and R. B. D'Agostino Jr. 1990.
A suggestion for using powerful and informative tests of normality.
{it:American Statistician} 44: 316-321.

{marker R1991}{...}
{phang}
Royston, P. 1991. sg3.5: Comment on sg3.4 and an improved D'Agostino test.
{browse "http://www.stata.com/products/stb/journals/stb3.pdf":{it:Stata Technical Bulletin} 3}: 23-24.
Reprinted in {it:Stata Technical Bulletin Reprints}, vol. 1, pp. 110-112.
College Station, TX: Stata Press.
{p_end}
