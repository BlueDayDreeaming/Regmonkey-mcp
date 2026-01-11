{smcl}
{* *! version 1.0.5  21jun2022}{...}
{viewerdialog table "dialog table"}{...}
{vieweralsosee "[R] table regression" "mansection R tableregression"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] table" "help table"}{...}
{vieweralsosee "[R] table hypothesis tests" "help table hypothesis tests"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{vieweralsosee "[R] etable" "help etable"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] Intro" "mansection TABLES Intro"}{...}
{viewerjumpto "Syntax" "table_regression##syntax"}{...}
{viewerjumpto "Menu" "table_regression##menu"}{...}
{viewerjumpto "Description" "table_regression##description"}{...}
{viewerjumpto "Links to PDF documentation" "table_regression##linkspdf"}{...}
{viewerjumpto "Options" "table_regression##options"}{...}
{viewerjumpto "Examples" "table_regression##examples"}{...}
{viewerjumpto "Stored results" "table_regression##results"}{...}
{p2colset 1 25 25 2}{...}
{p2col:{bf:[R] table regression} {hline 2}}Table of regression results{p_end}
{p2col:}({mansection R tableregression:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:table}
{cmd:(}[{it:rowspec}]{cmd:)}
{cmd:(}[{it:colspec}]{cmd:)}
[{cmd:(}{it:tabspec}{cmd:)}]
{ifin}
[{help table_regression##weight:{it:weight}}]{cmd:,}
{opt command(cmdspec)} [{opt command(cmdspec)} ...]
[{it:options}]


{phang}
{it:rowspec}, {it:colspec}, and {it:tabspec} may be empty or
may include variable names or any of the following keywords:

{marker keyword}{...}
{p2col 11 28 30 2:{it:keyword}}Description{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt result}}requested statistics{p_end}
{p2col 11 28 30 2:{opt stars}}stars denoting statistical significance{p_end}
{p2col 11 28 30 2:{opt command}}index option {cmd:command()}{p_end}
{p2col 11 28 30 2:{opt colname}}column names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt rowname}}row names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt coleq}}column equation names for matrix statistics{p_end}
{p2col 11 28 30 2:{opt roweq}}row equation names for matrix statistics{p_end}
{p2line 10 2}

{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Commands}
{synopt:{opth command:(table_regression##cmdspec:cmdspec)}}collect results from the specified Stata command{p_end}

{syntab:Formats}
{synopt:{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)}}specify numeric format{p_end}
{synopt:{cmd:sformat(}{help table_regression##sformat:{it:sfmt}} [{it:results}]{cmd:)}}specify string format{p_end}
{synopt:{opt cidelimiter(char)}}use character as delimiter for confidence interval limits{p_end}
{synopt:{opt cridelimiter(char)}}use character as delimiter for credible interval limits{p_end}

{syntab:Stars}
{synopt:{opth stars:(table_regression##starspec:starspec)}}add stars to denote statistical significance{p_end}

{syntab:Options}
{synopt:{opt miss:ing}}treat numeric missing values like other values{p_end}
{synopt:{opt name(cname)}}collect results into a collection named {it:cname}{p_end}
{synopt:{opt append}}append results to an existing collection{p_end}
{synopt:{opt replace}}replace results of an existing collection{p_end}
{synopt:{opth label(filename)}}specify the collection labels{p_end}
{synopt:{cmd:style(}{it:filename} [{cmd:, override}]{cmd:)}}specify the collection style{p_end}

{synopt:{opt noisily}}display output from each command{p_end}
{synoptline}
{p2colreset}{...}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:aweight}s, {cmd:iweight}s, and {cmd:pweight}s are
allowed; see {help weight}.{p_end}
INCLUDE help not_strl
{p 4 6 2}
{cmd:noisily} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables of frequencies, summaries, and command results}


{marker description}{...}
{title:Description}

{pstd}
In this entry, we discuss how to create tables of regression results.  These
tables can include coefficients, standard errors, confidence intervals, and
many more results stored by estimation commands.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R tableregressionQuickstart:Quick start}

        {mansection R tableregressionRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Commands}

{marker cmdspec}{...}
{phang}
{opt command(cmdspec)} specifies the Stata commands from which to collect
results. {opt command()} may be repeated to collect results from multiple
commands.

{phang2}
{it:cmdspec} is
[{it:explist}{cmd::}] {it:command} [{it:arguments}] [{cmd:,} {it:cmdoptions}]

{phang3}
{it:explist} specifies which results to collect and report in the table.
{it:explist} may include {it:result identifiers} and {it:named expressions}.

{p 16 18 2}
{it:result identifiers} are results stored in {cmd:r()} and {cmd:e()} by the
{it:command}.  For instance, {it:result identifiers} could be {cmd:r(mean)},
{cmd:r(C)}, or {cmd:e(chi2)}.
After estimation commands, {it:result identifiers} also include the following:

{p2col 11 28 30 2:Identifier}Result{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt _r_b}}coefficients or transformed coefficients reported by {it:command}{p_end}
{p2col 11 28 30 2:{opt _r_se}}standard errors of {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z}}test statistics for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_z_abs}}absolute value of {opt _r_z}{p_end}
{p2col 11 28 30 2:{opt _r_p}}{it:p}-values for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_lb}}lower bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ub}}upper bounds of confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_ci}}confidence intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_crlb}}lower bounds of credible intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_crub}}upper bounds of credible intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_cri}}credible intervals for {opt _r_b}{p_end}
{p2col 11 28 30 2:{opt _r_df}}degrees of freedom for {opt _r_b}{p_end}
{p2line 10 2}

{p 16 18 2}
{it:named expressions} are specified as {it:name} {cmd:=} {it:exp}, where
{it:name} may be any valid Stata name and {it:exp} is an expression, typically
an expression that involves one or more {it:result identifiers}.  An example
of a named expression is {cmd:sd = sqrt(r(variance))}.

{p 16 16 2}
For r-class commands, the default is to include all numeric scalars posted
to {cmd:r()} in the table results. For e-class commands, the default is to
include {cmd:_r_b} in the table results.

{phang3}
{it:command} is any command that follows standard Stata syntax.

{phang3}
{it:arguments} may be anything so long as they do not include an
{cmd:if} clause, {cmd:in} range, or weight specification.

{p 16 16 2}
Any {cmd:if} or {cmd:in} qualifier and weights should be
specified directly with {cmd:table}, not within the {cmd:command()}
option. Weights are passed to {it:command} only if they are specified.

{phang3}
{it:cmdoptions} may be anything supported by {it:command}.

{dlgtab:Formats}

{marker nformat}{...}
{phang}
{cmd:nformat(}{help format:{bf:%}{it:fmt}} [{it:results}]{cmd:)} changes the
numeric format, such as the number of decimal places, for specified results.
If {it:results} are not specified, the numeric format is changed for all
results.

{pmore}
This option is repeatable, and when multiple formats apply to one result,
the rightmost specification is applied.

{pmore}
This option does not affect the format of numeric layout variables
({it:rowspec}, {it:colspec}, and {it:tabspec}).  The default format of these
variables is taken from the dataset.

INCLUDE help tab_fmt

{phang}
{opt cidelimiter(char)} changes the delimiter between confidence interval
limits to {it:char}. The default is {cmd:cidelimiter(" ")}, that is, two
spaces.

{phang}
{opt cridelimiter(char)} changes the delimiter between credible interval
limits to {it:char}. The default is {cmd:cridelimiter(" ")}, that is, two
spaces.

{dlgtab:Stars}

INCLUDE help tab_star

{dlgtab:Options}

{phang}
{opt missing} specifies that numeric missing values of any variables specified
in {it:rowspec}, {it:colspec}, or {it:tabspec} be treated as valid categories.
By default, observations with a numeric missing value in any of these
variables are omitted.

{phang}
{opt name(cname)} specifies that a collection named {it:cname} be
associated with the collected statistics and results.  The default is
{cmd:name(Table)}.

{phang}
{cmd:append} specifies that {cmd:table} append its collection information
into the collection named in {cmd:name()}.

{phang}
{cmd:replace} permits {cmd:table} to overwrite an existing collection.
This option is implied for {cmd:name(Table)} when {cmd:append} is not
specified.

{marker label}{...}
INCLUDE help tab_label

{marker style}{...}
INCLUDE help tab_style

{pstd}
The following option is available with {cmd:table} but is 
not shown in the dialog box:

{phang}
{opt noisily} specifies that output from the commands specified in 
{cmd:command()} options be displayed. By default, output from commands
is suppressed.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2}

{pstd}Table with pairwise correlations{p_end}
{phang2}{cmd:. table (rowname) (colname), command(r(C): pwcorr age bmi weight)}

{pstd}Table with all numeric scalars returned by {cmd:ttest}{p_end}
{phang2}{cmd:. table (result) (command), command(ttest bmi, by(sex))}

{pstd}Table with means and two-sided {it:p}-values returned by {cmd:ttest}{p_end}
{phang2}{cmd:. table (command) (result), command(r(mu_1) r(mu_2) r(p): ttest bmi, by(sex))}

{pstd}Table with {it:p}-values for tests of normality{p_end}
{phang2}{cmd:. table (rowname) (colname), command(r(table): sktest height weight bpdiast)}
{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:table} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt:{cmd:r(N)}}number of observations{p_end}
{p2colreset}{...}
