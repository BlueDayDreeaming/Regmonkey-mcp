{smcl}
{* *! version 1.2.1  13mar2023}{...}
{viewerdialog permute "dialog permute"}{...}
{vieweralsosee "[R] permute" "mansection R permute"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] bootstrap" "help bootstrap"}{...}
{vieweralsosee "[R] jackknife" "help jackknife"}{...}
{vieweralsosee "[R] simulate" "help simulate"}{...}
{viewerjumpto "Syntax" "permute##syntax"}{...}
{viewerjumpto "Menu" "permute##menu"}{...}
{viewerjumpto "Description" "permute##description"}{...}
{viewerjumpto "Links to PDF documentation" "permute##linkspdf"}{...}
{viewerjumpto "Options" "permute##options"}{...}
{viewerjumpto "Examples" "permute##examples"}{...}
{viewerjumpto "Stored results" "permute##results"}{...}
{p2colset 1 16 18 2}{...}
{p2col:{bf:[R] permute} {hline 2}}Permutation tests{p_end}
{p2col:}({mansection R permute:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Perform permutation test

{p 8 16 2}
{cmd:permute}
	{it:permvar}
	{it:{help exp_list}}
	[{cmd:,} {it:{help permute##options_table:options}}]
	{cmd::} {it:command}


{pstd}
Report saved results

{p 8 16 2}
{cmd:permute}
	[{varlist}]
	[{cmd:using} {it:{help filename}}]
	[{cmd:,} {it:{help permute##display_options:display_options}}]


{synoptset 23 tabbed}{...}
{marker options_table}{...}
{synopthdr}
{synoptline}
{syntab :Main}
{synopt :{opt r:eps(#)}}perform {it:#} Monte Carlo permutations; default is {cmd:reps(100)}{p_end}
{synopt :{opt enum:erate}}compute all possible distinct permutations{p_end}

{syntab :Options}
{synopt :{opt rseed(#)}}set random-number seed to {it:#}{p_end}
{synopt :{opth str:ata(varlist)}}permute within strata{p_end}
{synopt :{help permute##saving:{bf:{ul:sa}ving(}{it:filename}{bf:, ...)}}}save
results to {it:filename} with options for saving in double precision and
saving results to {it:filename} every {it:#} permutations{p_end}

{syntab :Reporting}
{synopt :{opt stand:ardize}}standardize test statistic using permutation distribution mean and variance{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{opt ti:tle(text)}}use {it:text} as title for permutation results{p_end}
{synopt :{opt dots(#)}}display dots every {it:#} permutations{p_end}
{synopt :{opt nodots}}suppress permutation dots{p_end}
{synopt :{opt nowarn:ing}}do not warn when {cmd:e(sample)} is not set{p_end}
{synopt :{opt noi:sily}}display any output from {it:command}{p_end}
{synopt :{opt tr:ace}}trace {it:command}{p_end}
{synopt :{opt v:erbose}}display full table legend{p_end}
{synopt :{opt noh:eader}}suppress table header{p_end}
{synopt :{opt nol:egend}}suppress table legend{p_end}

{syntab :Advanced}
{synopt :{opt nodrop}}do not drop observations{p_end}
{synopt :{opth reject(exp)}}specify criterion for invalid results{p_end}
{synopt :{opt eps(#)}}numerical tolerance; seldom used{p_end}
{synoptline}
{p2colreset}{...}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{p 4 6 2}{it:weights} are allowed in {it:command}.

{synoptset 23}{...}
{marker display_options}{...}
{synopthdr :display_options}
{synoptline}
{synopt :{opt stand:ardize}}standardize test statistic using permutation distribution mean and variance{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{opt ti:tle(text)}}use {it:text} as title for results{p_end}
{synopt :{opt v:erbose}}display full table legend{p_end}
{synopt :{opt noh:eader}}suppress table header{p_end}
{synopt :{opt nol:egend}}suppress table legend{p_end}
{synopt :{opt eps(#)}}numerical tolerance; seldom used{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Resampling > Permutation tests}


{marker description}{...}
{title:Description}

{pstd}
{cmd:permute} performs permutation tests using Monte Carlo permutations or
by enumeration of all possible distinct permutations.
A single variable is chosen to be permuted, and the permutation distribution
is estimated (or in the case of enumeration, fully determined) for specified
statistics returned by a Stata command or a user-written program.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R permuteQuickstart:Quick start}

        {mansection R permuteRemarksandexamples:Remarks and examples}

        {mansection R permuteMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt reps(#)} specifies the number of random permutations to perform.  The
default is {cmd:reps(100)}.

{pmore}
The default of 100 permutations is chosen for convenience.  In real-world
applications, you will most likely need to use more permutations.
{cmd:permute} reports the Monte Carlo error, which you can use to evaluate
whether the specified number of permutations provides sufficient precision for
the reported {it:p}-value estimates.

{phang}
{cmd:enumerate} specifies that all possible distinct permutations be computed.
This gives the full permutation distribution and {it:p}-values with no error.
{cmd:reps()} and {cmd:rseed()} cannot be specified with {cmd:enumerate}.

{pmore}
The number of all possible distinct permutations is typically extremely large.
Only for some small problems will it be practical to fully enumerate the
permutation distribution.  If all the values of {it:permvar} are unique,
the number of possible permutations is N!, where N is the number of
observations.  When {it:permvar} has a lot of repeated values (when, for
example, it is a 0/1 variable), the number of possible distinct permutations
can be considerably less than N! and may make enumeration feasible.

{pmore}
Before beginning the enumeration, {cmd:permute} will calculate and display
the number of distinct permutations, allowing you to press
{help break:{hi:Break}} when you see that the number of permutations is so
large as to make computation time impossibly long.

{dlgtab:Options}

{phang}
{opt rseed(#)} sets the random-number seed.  Specifying this option is
equivalent to typing the following command prior to calling {cmd:permute}:

{pin2}
{cmd:. set seed} {it:#}

{phang}
{opth strata(varlist)} specifies that the permutations be
performed within each stratum defined by the values of {it:varlist}.

{marker saving}{...}
{phang}
{opt saving}{cmd:(}{it:{help filename}} [{cmd:,}
{opt double} {opt every(#)} {opt replace}]{cmd:)}
creates a Stata data file ({cmd:.dta} file) consisting of variables
for each statistic in {it:{help exp_list}} containing the results for
each permutation.
{p_end}

{phang2}
{opt double} specifies that the results for each permutation be saved as
{opt double}s, meaning 8-byte reals.  By default, they are saved as
{opt float}s, meaning 4-byte reals.

{phang2}
{opt every(#)} specifies that results be written to disk every {it:#}th
permutation.  {opt every()} should be specified only in conjunction
with {opt saving()} when {it:command} takes a long time for each
permutation.  This will allow recovery of partial results should some
other software crash your computer.  See {manhelp postfile P}.

{phang2}
{opt replace} specifies that {it:filename} be overwritten if it exists.

{dlgtab:Reporting}

{phang}
{cmd:standardize} specifies that the observed value of each test statistic be
standardized.  That is, the observed test statistic T_{obs} is standardized by
calculating [T_{obs} - mean(T)]/sqrt{Var(T)}, where mean(T) and Var(T) are
the mean and variance of the permutation distribution of T.  Standardized test
statistics are useful for seeing roughly how extreme (and in what direction)
the observed test statistic is.

{phang}
{opt level(#)} specifies the confidence level, as a percentage,
for confidence intervals.  The default is {cmd:level(95)} or as set by 
{helpb level:set level}.

{phang}
{opt title(text)} specifies a title to be displayed above the table of
permutation results.

{phang}
{opt dots(#)} and {opt nodots} specify whether to display permutation
dots.  By default, one dot character is displayed for each successful
permutation.  An "x" is displayed if {it:command} returns an error or
if any value in {it:exp_list} is missing.  You can also control whether dots
are displayed using {helpb set dots}.

{phang2}
{opt dots(#)} displays dots every {it:#} permutations.
{cmd:dots(0)} is a synonym for {cmd:nodots}.

{phang2}
{opt nodots} suppresses display of the permutation dots.

{phang}
{opt nowarning} suppresses the printing of a warning message when {it:command}
does not set {cmd:e(sample)}.

{phang}
{opt noisily} requests that any output from {it:command} be displayed.  This
option implies the {opt nodots} option.

{phang}
{opt trace} causes a trace of the execution of {it:command} to be displayed.
This option implies the {opt noisily} option.

{phang}
{opt verbose} requests that the full table legend be displayed when multiple
coefficients or standard errors are specified using the {cmd:_b} or {cmd:_se}
notation.

{phang}
{opt noheader} suppresses display of the table header.  This option
implies the {opt nolegend} option.

{phang}
{opt nolegend} suppresses display of the table legend.  The table
legend identifies the rows of the table with the expressions they represent.

{dlgtab:Advanced}

{phang}
{cmd:nodrop} prevents {cmd:permute} from dropping observations outside the
{cmd:if} and {cmd:in} qualifiers.  {cmd:nodrop} will also cause {cmd:permute}
to ignore the contents of {hi:e(sample)} if it exists as a result of running
{it:command}.  By default, {cmd:permute} temporarily drops out-of-sample
observations.

{phang}
{opth reject(exp)} specifies an expression that indicates when results should
be rejected.  When {it:exp} is true, the resulting values are reset to missing
values.

{phang}
{opt eps(#)} specifies the numerical tolerance for testing T {ul:<} T_obs and
T {ul:>} T_obs, where T is the test statistic and T_obs is its true observed
value.  These are considered true if, respectively, T {ul:<} T_obs + {it:#} or
T {ul:>} T_obs - {it:#}.  The default is {cmd:eps(1e-7)}.  You will not have
to specify {cmd:eps()} under normal circumstances.


{marker examples}{...}
{title:Examples}

    {hline}
    Setup
{phang2}{cmd:. webuse permute2}{p_end}

{pstd}Use the Wilcoxon rank-sum test to test for a difference in the
distribution of {cmd:y} across two groups{p_end}
{phang2}{cmd:. permute group rsum=r(sum_obs), reps(10000) nowarning nodots:}
                {cmd:ranksum y, by(group)}{p_end}

    {hline}
    Setup
{phang2}{cmd:. webuse permute1}{p_end}

{pstd}Test for an effect of {cmd:treatment} on {cmd:y} in data from a randomized
complete-block design; permute treatments within subjects{p_end}
{phang2}{cmd:. permute treatment Ftreat=e(F_1), reps(10000) nodots}
                {cmd:strata(subject): anova y treatment subject}{p_end}
    
    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:permute} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}sample size{p_end}
{synopt:{cmd:r(n_reps)}}number of permutations performed{p_end}
{synopt:{cmd:r(k_exp)}}number of standard expressions{p_end}
{synopt:{cmd:r(k_eexp)}}number of {cmd:_b} and {cmd:_se} expressions{p_end}
{synopt:{cmd:r(n_strata)}}number of strata, if {cmd:strata()} specified{p_end}
{synopt:{cmd:r(level)}}confidence level{p_end}

{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(cmd)}}{cmd:permute}{p_end}
{synopt:{cmd:r(command)}}{it:command} following colon{p_end}
{synopt:{cmd:r(permvar)}}permutation variable{p_end}
{synopt:{cmd:r(enumerate)}}{cmd:"enumerate"}, if {cmd:enumerate} specified{p_end}
{synopt:{cmd:r(title)}}title in output{p_end}
{synopt:{cmd:r(rngstate)}}random-number state used for Monte Carlo permutations{p_end}
{synopt:{cmd:r(exp}{it:#}{cmd:)}}{it:#}th expression{p_end}
{synopt:{cmd:r(strata)}}strata variable, if {cmd:strata()} specified{p_end}
{synopt:{cmd:r(missing)}}{cmd:"missing"} when one or more expressions equal
missing value{p_end}

{p2col 5 20 24 2: Matrices}{p_end}
{synopt:{cmd:r(b)}}observed statistics{p_end}
{synopt:{cmd:r(b_std)}}standardized observed statistics, if {cmd:standardize} specified{p_end}
{synopt:{cmd:r(n)}}number of nonmissing results{p_end}
{synopt:{cmd:r(c_lower)}}counts for lower one-sided {it:p}-values{p_end}
{synopt:{cmd:r(c_upper)}}counts for upper one-sided {it:p}-values{p_end}
{synopt:{cmd:r(p_lower)}}lower one-sided {it:p}-values{p_end}
{synopt:{cmd:r(p_upper)}}upper one-sided {it:p}-values{p_end}
{synopt:{cmd:r(p_twosided)}}two-sided {it:p}-values{p_end}
{synopt:{cmd:r(se_p_lower)}}Monte Carlo standard errors of lower one-sided {it:p}-values{p_end}
{synopt:{cmd:r(se_p_upper)}}Monte Carlo standard errors of upper one-sided {it:p}-values{p_end}
{synopt:{cmd:r(se_p_twosided)}}Monte Carlo standard errors of two-sided {it:p}-values{p_end}
{synopt:{cmd:r(ci_p_lower)}}Monte Carlo confidence intervals of lower one-sided {it:p}-values{p_end}
{synopt:{cmd:r(ci_p_upper)}}Monte Carlo confidence intervals of upper one-sided {it:p}-values{p_end}
{synopt:{cmd:r(ci_p_twosided)}}Monte Carlo confidence intervals of two-sided {it:p}-values{p_end}
{p2colreset}{...}
