{smcl}
{* *! version 2.1.0  26feb2023}{...}
{viewerdialog nptrend "dialog nptrend"}{...}
{vieweralsosee "[R] nptrend" "mansection R nptrend"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] Epitab" "help epitab"}{...}
{vieweralsosee "[R] kwallis" "help kwallis"}{...}
{vieweralsosee "[R] permute" "help permute"}{...}
{vieweralsosee "[R] signrank" "help signrank"}{...}
{vieweralsosee "[R] spearman" "help spearman"}{...}
{vieweralsosee "[ST] stmc" "help stmc"}{...}
{vieweralsosee "[ST] stmh" "help stmh"}{...}
{vieweralsosee "[R] symmetry" "help symmetry"}{...}
{viewerjumpto "Syntax" "nptrend##syntax"}{...}
{viewerjumpto "Menu" "nptrend##menu"}{...}
{viewerjumpto "Description" "nptrend##description"}{...}
{viewerjumpto "Links to PDF documentation" "nptrend##linkspdf"}{...}
{viewerjumpto "Options" "nptrend##options"}{...}
{viewerjumpto "Example" "nptrend##example"}{...}
{viewerjumpto "Stored results" "nptrend##results"}{...}
{viewerjumpto "Reference" "nptrend##reference"}{...}
{p2colset 1 16 18 2}{...}
{p2col:{bf:[R] nptrend} {hline 2}}Tests for trend across ordered groups{p_end}
{p2col:}({mansection R nptrend:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:nptrend} {varname} {ifin}
[{help nptrend##weight:{it:weight}}]{cmd:,}
{opth gr:oup(varlist:groupvar)}
{help nptrend##testopt:{it:testopt}}
[{it:options}]

{synoptset 26 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{p2coldent :* {opth gr:oup(varlist:groupvar)}}ordered group variable{p_end}
{synopt :{opth score:response(numlist)}}scores for the response
{it:varname}{p_end}
{synopt :{opth scoregr:oup(numlist)}}scores for the groups specified by
{it:groupvar}{p_end}
{synopt :{opt exact}[{cmd:(}{help nptrend##exactspecs:{it:exact_specs}}{cmd:)}]}report an exact {it:p}-value{p_end}
{synopt :{opt nolab:el}}display numerical values of {it:groupvar} rather than
value labels{p_end}
{synopt :{opt notab:le}}do not display the table of mean response scores by
group{p_end}
{synoptline}

{marker testopt}{...}
{p2coldent: * {it:testopt}}Description{p_end}
{synoptline}
{synopt :{opt carm:itage}}Cochran-Armitage test for trend{p_end}
{synopt :{opt jterp:stra}}Jonckheere-Terpstra test for trend{p_end}
{synopt :{opt lin:ear}}linear-by-linear test for trend{p_end}
{synopt :{opt cuz:ick}}use ranks for the response scores in the test due to
Cuzick{p_end}
{synoptline}

{p 4 6 2}
* {opt group(groupvar)} and one of the choices for {it:testopt}
are required.{p_end}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
{opt fweight}s are allowed, except when {opt exact} is specified;
see {help weight}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Nonparametric analysis > Tests of hypotheses >}
     {bf:Trend test across ordered groups}


{marker description}{...}
{title:Description}

{pstd}
{cmd:nptrend} performs four different nonparametric tests for trend: the
Cochran-Armitage test, the Jonckheere-Terpstra test, the linear-by-linear
trend test, and a test using ranks developed by Cuzick.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R nptrendQuickstart:Quick start}

        {mansection R nptrendRemarksandexamples:Remarks and examples}

        {mansection R nptrendMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opth group:(varlist:groupvar)} defines the ordered groups across which
differences in the response {varname} are to be tested.  {cmd:group()} is
required.

{pmore}
When option {helpb nptrend##scoregroup:scoregroup()} is not specified, the
values of {it:groupvar} are the group scores.  When {cmd:scoregroup()} is
specified, {it:groupvar} defines the ordered categories, and the scores are
the values specified in {cmd:scoregroup()}.  When {cmd:scoregroup()} is
specified, {it:groupvar} must be a positive integer (with gaps allowed).

{phang}
{it:testopt} specifies the test that is reported.
It is required and must be one of 
{opt carmitage},
{opt jterpstra},
{opt linear}, or
{opt cuzick}.

{phang2}
{opt carmitage} specifies that the Cochran-Armitage test for trend be
reported.  Typically, the response {varname} is a 0/1 variable, and the values
of {help varname:{it:groupvar}} represent a set of ordered categories.  It
gives a test of the trend of the proportions of positive responses in the
groups, with the hypothesized trend given by the values of {it:groupvar} (or
the values of {cmd:scoregroup()} if specified).  If the response {it:varname}
is not 0/1, it can be valued 1/2 and mapped to 0/1 or 1/0 using
{cmd:scoreresponse(0 1)} or {cmd:scoreresponse(1 0)}, respectively.

{pmore2}
Response and group specifications for {cmd:carmitage} can be flipped.  The
{it:groupvar} variable can be a 0/1 predictor, and the response {it:varname}
can contain ordered outcomes.  If {it:groupvar} is not 0/1, it can be valued
1/2 and mapped to 0/1 or 1/0 using {cmd:scoregroup(0 1)} or
{cmd:scoregroup(1 0)}, respectively.

{phang2}
{cmd:jterpstra} specifies that the Jonckheere-Terpstra test for trend be
reported.  The response {varname} contains outcomes, which can be ordered
categories or continuous values, and the {help varname:{it:groupvar}} variable
is an ordered group indicator that is believed to be a predictor of outcome.
The Jonckheere-Terpstra statistic is dependent on which is the response
variable and which is the group variable.  If response and group variables are
interchanged, the value of the statistic will be different.

{pmore2}
Only the orderings given by the response {it:varname} and {it:groupvar} are
used to calculate the Jonckheere-Terpstra statistic.  Different numerical
values that give the same orderings produce the same statistic.  Hence, this
statistic is used when a test for trend dependent only on order is desired.
Typically, the options {cmd:scoreresponse()} and {cmd:scoregroup()} are not
specified.  However, either or both of these options can be used to change the
orderings given by {it:varname} and {it:groupvar}.

{phang2}
{opt linear} specifies that the linear-by-linear test for trend be reported.
The linear-by-linear statistic is symmetric in the response variable {varname}
and the group indicator {help varname:{it:groupvar}}.  Interchanging response
and group variables produces the same result.  Despite the name "linear",
nonlinear trends can be tested.  The trend, linear or nonlinear, is based on
the numerical values of the response and group variables.
{opt scoreresponse()} and {opt scoregroup()} can be specified to test
different trends.

{phang2}
{opt cuzick} specifies that ranks be used for the responses and that the test
for trend across ordered groups developed by
{help nptrend##cuzick1985:Cuzick (1985)} be reported.  Because ranks are used,
only the ordering given by response variable {varname} matters.  The numerical
values of {help varname:{it:groupvar}} are used in calculation, and different
values, even those that give the same ordering, will result in different
values of the statistic for Cuzick's test.  {opt scoreresponse()} can be
specified to change the ordering of the responses.  {opt scoregroup()} can be
specified to test different trends by group.

{phang}
{opth scoreresponse(numlist)} specifies scores for the responses in {varname}.
When specified, {it:varname} must contain only positive integers (with gaps
allowed), and the response score for {it:varname} = i is the ith number in
{it:numlist}.  When {opt scoreresponse()} is not specified, the response
scores are the values of the response {it:varname}.

{marker scoregroup}{...}
{phang}
{opth scoregroup(numlist)} specifies scores for the groups specified by
{help varname:{it:groupvar}}.  When specified, {it:groupvar} must contain only
positive integers (with gaps allowed), and the group score for
{it:groupvar} = i is the ith number in {it:numlist}.  When {opt scoregroup()}
is not specified, the group scores are the values of {it:groupvar}.

{marker exactspecs}{...}
{phang}
{opt exact} and {opt exact(exact_specs)} specify that an exact
{it:p}-value be reported.

{phang2}
{opt exact} 
specifies that an exact {it:p}-value from a Monte Carlo permutation test be 
reported.  {opt exact} is a synonym for {cmd:exact(montecarlo)}.

{phang2}
{cmd:exact(}{opt monte:carlo} {c |} {opt enum:erate}[{cmd:,} {it:options}]{cmd:)} 
specifies that an exact {it:p}-value be reported in addition to the
approximate or asymptotic {it:p}-value.  Specifying {cmd:exact(montecarlo)}
does a Monte Carlo permutation test.  Specifying {cmd:exact(enumerate)} does
an enumeration of all possible permutations.  Because the number of all
possible permutations is typically extremely large, enumeration is feasible
only for very small datasets.  The number of permutations will be displayed,
and you can click on {it:Break} to stop the computation.  The exact
{it:p}-value is computed by {helpb permute}.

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
The {opt show} option specifies that the table produced by {opt permute} 
also be displayed.
By default, 10,000 Monte Carlo permutations are done.  That is, the default
is the same as specifying {cmd:exact(montecarlo, reps(10000))}.
The default for {cmd:dots()} is {cmd:dots(100)} when {cmd:reps()} is 
{ul:>}10,000; otherwise, it is {cmd:dots(1)}.
See
{help permute##options:{it:Options}} in {manhelp permute R}.

{phang3}
{cmd:exact(enumerate}[{cmd:,} {it:options}]{cmd:)} allows {it:options}
{cmd:show},
{cmd:saving(}{it:{help filename}}[{cmd:,} {it:sav_options}]{cmd:)},
{cmd:dots(#)}, 
{cmd:nodots}, and
{cmd:eps(#)}.
The {cmd:show} option specifies that the table produced by {cmd:permute} 
also be displayed.
The default for {cmd:dots()} is {cmd:dots(100)}.
See
{help permute##options:{it:Options}} in {manhelp permute R}.

{phang}
{opt nolabel} causes numerical values of {it:groupvar} to be displayed in the
table of mean response scores rather than value labels.

{phang}
{opt notable} suppresses the display of the table of mean response scores by
group.


{marker example}{...}
{title:Example}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse migraine}{p_end}

{pstd}Perform the Cochran-Armitage test for trend{p_end}
{phang2}{cmd:. nptrend relief, group(dose) carmitage}

{pstd}Same as above, but report an exact {it:p}-value{p_end}
{phang2}{cmd:. nptrend relief, group(dose) carmitage exact}

{pstd}Same as above, but perform 100,000 Monte Carlo permutations
and set the random-number seed{p_end}
{phang2}{cmd:. nptrend relief, group(dose) carmitage}
        {cmd:exact(montecarlo, reps(100000) rseed(1234))}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse sg, clear}{p_end}

{pstd}Perform the Jonckheere-Terpstra test for trend{p_end}
{phang2}{cmd:. nptrend exposure, group(group) jterpstra}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:nptrend} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{synopt:{cmd:r(n_groups)}}number of groups{p_end}
{synopt:{cmd:r(n_rsp_levels)}}number of response levels{p_end}
{synopt:{cmd:r(beta)}}slope from Cochran-Armitage linear probability
model{p_end}
{synopt:{cmd:r(T)}}statistic{p_end}
{synopt:{cmd:r(se)}}standard error of the statistic{p_end}
{synopt:{cmd:r(z)}}{it:z} statistic{p_end}
{synopt:{cmd:r(p)}}two-sided {it:p}-value from {it:z} statistic{p_end}
{synopt:{cmd:r(p_l)}}lower one-sided {it:p}-value from {it:z} statistic{p_end}
{synopt:{cmd:r(p_u)}}upper one-sided {it:p}-value from {it:z} statistic{p_end}
{synopt:{cmd:r(chi2_depart)}}chi-squared for departure from Cochran-Armitage linear probability model{p_end}
{synopt:{cmd:r(df_depart)}}degrees of freedom for departure chi-squared{p_end}
{synopt:{cmd:r(p_depart)}}{it:p}-value for departure chi-squared{p_end}
{synopt:{cmd:r(p_exact)}}two-sided exact {it:p}-value{p_end}
{synopt:{cmd:r(p_l_exact)}}lower one-sided exact {it:p}-value{p_end}
{synopt:{cmd:r(p_u_exact)}}upper one-sided exact {it:p}-value{p_end}
{synopt:{cmd:r(n_perm)}}number of permutations performed{p_end}

{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(test)}}{cmd:"carmitage"}, {cmd:"jterpstra"}, {cmd:"linear"}, or
{cmd:"cuzick"}{p_end}
{synopt:{cmd:r(group)}}group variable{p_end}
{synopt:{cmd:r(exact)}}{cmd:"montecarlo"} or {cmd:"enumerate"}{p_end}
{synopt:{cmd:r(rngstate)}}random-number state used for Monte Carlo
permutations{p_end}

{p2col 5 20 24 2: Matrices}{p_end}
{synopt:{cmd:r(table)}}table of mean response scores by group{p_end}
{p2colreset}{...}

{pstd}
If {cmd:exact(}...{cmd:, show)} is specified, the stored results from
{cmd:permute} are returned as well; see
{help permute##results:{it:Stored results}} in
{manhelp permute R}.


{marker reference}{...}
{title:Reference}

{marker cuzick1985}{...}
{phang}
Cuzick, J. 1985. A Wilcoxon-type test for trend.
{it:Statistics in Medicine} 4: 87-90.
{browse "https://doi.org/10.1002/sim.4780040112"}.
{p_end}
