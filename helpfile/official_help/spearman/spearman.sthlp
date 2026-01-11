{smcl}
{* *! version 1.2.0  22mar2023}{...}
{viewerdialog spearman "dialog spearman"}{...}
{viewerdialog "ktau" "dialog ktau"}{...}
{vieweralsosee "[R] spearman" "mansection R spearman"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] correlate" "help correlate"}{...}
{vieweralsosee "[R] nptrend" "help nptrend"}{...}
{vieweralsosee "[R] permute" "help permute"}{...}
{viewerjumpto "Syntax" "spearman##syntax"}{...}
{viewerjumpto "Menu" "spearman##menu"}{...}
{viewerjumpto "Description" "spearman##description"}{...}
{viewerjumpto "Links to PDF documentation" "spearman##linkspdf"}{...}
{viewerjumpto "Options for spearman" "spearman##options_spearman"}{...}
{viewerjumpto "Options for ktau" "spearman##options_ktau"}{...}
{viewerjumpto "Examples" "spearman##examples"}{...}
{viewerjumpto "Stored results" "spearman##results"}{...}
{p2colset 1 17 19 2}{...}
{p2col:{bf:[R] spearman} {hline 2}}Spearman's and Kendall's
correlations{p_end}
{p2col:}({mansection R spearman:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{phang}
Spearman's rank correlation coefficients

{p 8 17 2}
{cmd:spearman}
[{varlist}]
{ifin}
[{cmd:,} {it:{help spearman##spearman_options:spearman_options}}]


{phang}
Kendall's rank correlation coefficients

{p 8 13 2}
{cmd:ktau}
[{varlist}]
{ifin}
[{cmd:,} {it:{help spearman##ktau_options:ktau_options}}]


{marker spearman_options}{...}
{synoptset 24 tabbed}{...}
{synopthdr:spearman_options}
{synoptline}
{syntab:Main}
{synopt:{cmd:stats(}{it:{help spearman##spearman_list:spearman_list}}{cmd:)}}list of statistics; select up to three statistics; default is {cmd:stats(rho)}{p_end}
{synopt:{opt p:rint(#)}}{it:p}-value cutoff for displaying coefficients{p_end}
{synopt:{opt st:ar(#)}}{it:p}-value cutoff for displaying a star{p_end}
{synopt:{opt b:onferroni}}report Bonferroni-adjusted {it:p}-values{p_end}
{synopt:{opt sid:ak}}report Sidak-adjusted {it:p}-values{p_end}
{synopt:{opt pw}}calculate each pairwise correlation coefficient using
all available data{p_end}
{synopt:{opt mat:rix}}display output in matrix form{p_end}
{synopt:{opt exact}[{cmd:(}{help spearman##exactspecs:{it:exact_specs}}{cmd:)}]}report an exact {it:p}-value (available only when {varlist} is two variables){p_end}
{synoptline}

{marker ktau_options}{...}
{synopthdr:ktau_options}
{synoptline}
{syntab:Main}
{synopt:{cmd:stats(}{it:{help spearman##ktau_list:ktau_list}}{cmd:)}}list of statistics; select up to six statistics; default is {cmd:stats(taua)}{p_end}
{synopt:{opt p:rint(#)}}{it:p}-value cutoff for displaying coefficients{p_end}
{synopt:{opt st:ar(#)}}{it:p}-value cutoff for displaying a star{p_end}
{synopt:{opt b:onferroni}}report Bonferroni-adjusted {it:p}-values{p_end}
{synopt:{opt sid:ak}}report Sidak-adjusted {it:p}-values{p_end}
{synopt:{opt pw}}calculate each pairwise correlation coefficient using
all available data{p_end}
{synopt:{opt mat:rix}}display output in matrix form{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:by} and {cmd:collect} are allowed with {opt spearman} and {opt ktau};
see {help prefix}.{p_end}

{p 4 6 2}
{marker spearman_list}{...}
where the elements of {it:spearman_list} may be

{p 8 25 2}{cmd:rho}{space 5} correlation coefficient{p_end}
{p 8 25 2}{cmd:obs}{space 5} number of observations{p_end}
{p 8 25 2}{cmd:p}{space 7} {it:p}-value

{p 4 6 2}
{marker ktau_list}{...}
and the elements of {it:ktau_list} may be

{p 8 25 2}{cmd:taua}{space 4} correlation coefficient tau_a{p_end}
{p 8 25 2}{cmd:taub}{space 4} correlation coefficient tau_b{p_end}
{p 8 25 2}{cmd:score}{space 3} score{p_end}
{p 8 25 2}{cmd:se}{space 6} standard error of score{p_end}
{p 8 25 2}{cmd:obs}{space 5} number of observations{p_end}
{p 8 25 2}{cmd:p}{space 7} {it:p}-value


{marker menu}{...}
{title:Menu}

    {title:spearman}

{phang2}
{bf:Statistics > Nonparametric analysis > Tests of hypotheses >}
        {bf:Spearman's rank correlation}

    {title:ktau}

{phang2}
{bf:Statistics > Nonparametric analysis > Tests of hypotheses >}
        {bf:Kendall's rank correlation}


{marker description}{...}
{title:Description}

{pstd}
{opt spearman} displays Spearman's rank correlation coefficients for all pairs
  of variables in {varlist} or, if {it:varlist} is not specified, for all the
  variables in the dataset.  When there are two variables, an exact
  {it:p}-value can be calculated optionally using permutations.

{pstd}
{opt ktau} displays Kendall's rank correlation coefficients between
  the variables in {it:varlist} or, if {it:varlist} is not specified, for all
  the variables in the dataset.  {opt ktau} is intended for use on small- and
  moderate-sized datasets; it requires considerable computation time for
  larger datasets.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R spearmanQuickstart:Quick start}

        {mansection R spearmanRemarksandexamples:Remarks and examples}

        {mansection R spearmanMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options_spearman}{...}
{title:Options for spearman}

{dlgtab:Main}

{phang}
{cmd:stats(}{it:{help spearman##spearman_list:spearman_list}}{cmd:)}
  specifies the statistics to be displayed in the matrix of output.
  {cmd:stats(rho)} is the default.  Up to three statistics may be specified;
  {cmd:stats(rho obs p)} would display the correlation coefficient, number of
  observations, and {it:p}-value.  If {varlist} contains only two variables,
  all statistics are shown in tabular form, and {cmd:stats()}, {cmd:print()},
  and {cmd:star()} have no effect unless the {cmd:matrix} option is specified.

{phang}
{opt print(#)} specifies the {it:p}-value cutoff for correlation coefficients
  to be printed.  Correlation coefficients with larger {it:p}-values are left
  blank in the matrix.  Typing {cmd:spearman, print(.10)} would display only
  those correlation coefficients that have {it:p}-values less than or equal to
  0.10.

{phang}
{opt star(#)} specifies the {it:p}-value cutoff for correlation coefficients
  to be marked with a star.  Typing {cmd:spearman, star(.05)} would star all
  correlation coefficients that have {it:p}-values less than or equal to 0.05.

{phang}
{opt bonferroni} makes the Bonferroni adjustment to {it:p}-values.  This
  adjustment affects displayed {it:p}-values and the {cmd:print()} and
  {cmd:star()} options.  Thus, {cmd:spearman, print(.05) bonferroni} prints
  coefficients with Bonferroni-adjusted {it:p}-values of 0.05 or less.

{phang}
{opt sidak} makes the Sidak adjustment to {it:p}-values.  This adjustment
  affects displayed {it:p}-values and the {cmd:print()} and {cmd:star()}
  options.  Thus, {cmd:spearman, print(.05) sidak} prints coefficients with
  Sidak-adjusted {it:p}-values of 0.05 or less.

{phang}
{opt pw} specifies that correlations be calculated using pairwise
  deletion of observations with missing values.  By default, {opt spearman}
  uses casewise deletion, where observations are ignored if any of
  the variables in {varlist} are missing.

{phang}
{opt matrix} forces {cmd:spearman} to display the statistics as a matrix, 
  even if {varlist} contains only two variables.  {cmd:matrix} is implied if
  more than two variables are specified.

{marker exactspecs}{...}
{phang}
{opt exact} and {opt exact(exact_specs)} specify that an exact
{it:p}-value be reported.  This option is available only when {varlist}
contains only two variables.

{phang2}
{opt exact}
specifies that an exact {it:p}-value from a Monte Carlo permutation test be
reported.  {cmd:exact} is a synonym for {cmd:exact(montecarlo)}.

{phang2}
{cmd:exact(}{cmdab:monte:carlo}[{cmd:,} {it:options}] {c |} {cmdab:enum:erate}[{cmd:,} {it:options}]{cmd:)}
specifies that an exact {it:p}-value be reported in addition to the
approximate {it:p}-value.  Specifying {cmd:exact(montecarlo)} does a Monte
Carlo permutation test.  Specifying {cmd:exact(enumerate)} does an enumeration
of all possible permutations.  Because the number of all possible permutations
is typically extremely large, enumeration is feasible only for very small
datasets.  The number of permutations will be displayed, and you can click on
Break to stop the computation.  The exact {it:p}-value is computed by
{helpb permute}.

{phang3}
{cmd:exact(montecarlo}[{cmd:,} {it:options}]{cmd:)} allows {it:options}
{opt show},
{opt reps(#)},
{opt rseed(#)},
{cmd:saving(}{it:{help filename}}[{cmd:,} {it:sav_options}]{cmd:)},
{opt level(#)},
{opt dots(#)},
{opt nodots}, and
{opt eps(#)}.
The {opt show} option specifies that the table produced by {cmd:permute} also
be displayed.  By default, 10,000 Monte Carlo permutations are done.  That is,
the default is the same as specifying {cmd:exact(montecarlo, reps(10000))}.
The default for {cmd:dots()} is {cmd:dots(100)} when {cmd:reps()} is
{ul:>}10,000; otherwise, it is {cmd:dots(1)}.  See
{help permute##saving:{it:Options}} in {manhelp permute R}.

{phang3}
{cmd:exact(enumerate}[{cmd:,} {it:options}]{cmd:)} allows {it:options}
{opt show},
{cmd:saving(}{it:{help filename}}[{cmd:,} {it:sav_options}]{cmd:)},
{opt dots(#)},
{opt nodots}, and
{opt eps(#)}.
The {opt show} option specifies that the table produced by {cmd:permute}
also be displayed.  The default for {opt dots()} is {cmd:dots(100)}.  See
{help permute##saving:{it:Options}} in {manhelp permute R}.


{marker options_ktau}{...}
{title:Options for ktau}

{dlgtab:Main}

{phang}
{cmd:stats(}{it:{help spearman##ktau_list:ktau_list}}{cmd:)}
specifies the statistics to be displayed in the matrix of output.
{cmd:stats(tau)} is the default.  Up to six statistics may be specified;
{cmd:stats(taua taub score se obs p)} would display the correlation
coefficients tau_a and tau_b, score, standard error of score, number of
observations, and {it:p}-value.  If {varlist} contains only two
variables, all statistics are shown in tabular form and {cmd:stats()},
{cmd:print()}, and {cmd:star()} have no effect unless the {cmd:matrix} option
is specified.

{phang}
{opt print(#)} specifies the {it:p}-value cutoff for correlation coefficients
  to be printed.  Correlation coefficients with larger {it:p}-values are left
  blank in the matrix.  Typing {cmd:ktau, print(.10)} would display only those
  correlation coefficients that have {it:p}-values less than or equal to 0.10.

{phang}
{opt star(#)} specifies the {it:p}-value cutoff for correlation coefficients
  to be marked with a star.  Typing {cmd:ktau, star(.05)} would star all
  correlation coefficients that have {it:p}-values less than or equal to 0.05.

{phang}
{opt bonferroni} makes the Bonferroni adjustment to {it:p}-values.  This
  adjustment affects displayes {it:p}-values and the {cmd:print()} and
  {cmd:star()} options.  Thus, {cmd:ktau, print(.05) bonferroni} prints
  coefficients with Bonferroni-adjusted {it:p}-values of 0.05 or less.

{phang}
{opt sidak} makes the Sidak adjustment to {it:p}-values.  This adjustment
  affects displayed {it:p}-values and the {cmd:print()} and {cmd:star()}
  options.  Thus, {cmd:ktau, print(.05) sidak} prints coefficients with
  Sidak-adjusted {it:p}-values of 0.05 or less.

{phang}
{opt pw} specifies that correlations be calculated using pairwise
  deletion of observations with missing values.  By default, {opt ktau}
  uses casewise deletion, where observations are ignored if any of
  the variables in {varlist} are missing.

{phang}
{opt matrix} forces {cmd:ktau} to display the statistics as a matrix, even if
{varlist} contains only two variables.  {cmd:matrix} is implied
if more than two variables are specified.


{marker examples}{...}
{title:Examples}

    {hline}
    Setup
{phang2}{cmd:. webuse states2}{p_end}

{pstd}Spearman's rank correlation coefficients; correlation coefficients
displayed by default{p_end}
{phang2}{cmd:. spearman mrgrate divorce_rate medage}{p_end}

{pstd}Spearman's rank correlation coefficients; correlation coefficients
and {it:p}-values displayed{p_end}
{phang2}{cmd:. spearman mrgrate divorce_rate medage, stats(rho p)}{p_end}

{pstd}Kendall's rank correlations; tau_a, tau_b, and {it:p}-values
displayed{p_end}
{phang2}{cmd:. ktau mrgrate divorce_rate medage, stats(taua taub p)}{p_end}

    {hline}
    Setup
{phang2}{cmd:. sysuse auto}{p_end}

{pstd}Two variables; output displayed in tabular form by default{p_end}
{phang2}{cmd:. spearman mpg rep78}{p_end}

{pstd}Two variables; output displayed in matrix form{p_end}
{phang2}{cmd:. spearman mpg rep78, matrix}{p_end}

{pstd}Use all nonmissing observations between a pair of variables{p_end}
{phang2}{cmd:. spearman mpg price rep78, pw}{p_end}

{pstd}Star all correlation coefficients significant at the 5% level or lower
{p_end}
{phang2}{cmd:. spearman mpg price rep78, pw star(.05)}{p_end}

{pstd}Kendall's rank correlations; tau_a, tau_b, score, standard error of
score, and Bonferroni-adjusted {it:p}-values displayed{p_end}
{phang2}{cmd:. ktau mpg price rep78, stats(taua taub score se p) bonferroni}
{p_end}
    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:spearman} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations (last variable pair){p_end}
{synopt:{cmd:r(rho)}}rho (last variable pair){p_end}
{synopt:{cmd:r(p)}}two-sided {it:p}-value (last variable pair){p_end}
{synopt:{cmd:r(p_l)}}lower one-sided {it:p}-value (last variable pair){p_end}
{synopt:{cmd:r(p_u)}}upper one-sided {it:p}-value (last variable pair){p_end}
{synopt:{cmd:r(p_exact)}}two-sided exact {it:p}-value{p_end}
{synopt:{cmd:r(p_l_exact)}}lower one-sided exact {it:p}-value{p_end}
{synopt:{cmd:r(p_u_exact)}}upper one-sided exact {it:p}-value{p_end}
{synopt:{cmd:r(n_perm)}}number of permutations performed{p_end}

{p2col 5 15 19 2: Macros}{p_end}
{synopt:{cmd:r(exact)}}{cmd:"montecarlo"} or {cmd:"enumerate"}{p_end}
{synopt:{cmd:r(rngstate)}}random-number state used for Monte Carlo permutations{p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(Nobs)}}number of observations{p_end}
{synopt:{cmd:r(Rho)}}rho{p_end}
{synopt:{cmd:r(P)}}two-sided {it:p}-value{p_end}

{pstd}
If {cmd:exact(}...{cmd:, show)} is specified, the stored results from
{cmd:permute} are returned as well; see
{help permute##results:{it:Stored results}} in {manhelp permute R}.


{pstd}
{cmd:ktau} stores the following in {cmd:r()}:

{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations (last variable pair){p_end}
{synopt:{cmd:r(tau_a)}}tau_a (last variable pair){p_end}
{synopt:{cmd:r(tau_b)}}tau_b (last variable pair){p_end}
{synopt:{cmd:r(score)}}Kendall's score (last variable pair){p_end}
{synopt:{cmd:r(se_score)}}standard error of score (last variable pair){p_end}
{synopt:{cmd:r(p)}}two-sided {it:p}-value (last variable pair){p_end}

{p2col 5 15 19 2: Matrices}{p_end}
{synopt:{cmd:r(Nobs)}}number of observations{p_end}
{synopt:{cmd:r(Tau_a)}}tau_a{p_end}
{synopt:{cmd:r(Tau_b)}}tau_b{p_end}
{synopt:{cmd:r(Score)}}Kendall's score{p_end}
{synopt:{cmd:r(Se_Score)}}standard error of score{p_end}
{synopt:{cmd:r(P)}}two-sided {it:p}-value{p_end}
{p2colreset}{...}
