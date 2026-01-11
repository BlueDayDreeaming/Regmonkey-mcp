{smcl}
{* *! version 1.0.2  12may2022}{...}
{viewerdialog "collect get" "dialog collect_get"}{...}
{vieweralsosee "[TABLES] collect get" "mansection TABLES collectget"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect create" "help collect create"}{...}
{vieweralsosee "[TABLES] collect layout" "help collect layout"}{...}
{vieweralsosee "[TABLES] collect set" "help collect set"}{...}
{vieweralsosee "[R] table intro" "help table intro"}{...}
{viewerjumpto "Syntax" "collect_get##syntax"}{...}
{viewerjumpto "Menu" "collect_get##menu"}{...}
{viewerjumpto "Description" "collect_get##description"}{...}
{viewerjumpto "Links to PDF documentation" "collect_get##linkspdf"}{...}
{viewerjumpto "Options" "collect_get##options"}{...}
{viewerjumpto "Example" "collect_get##example"}{...}
{p2colset 1 25 27 2}{...}
{p2col:{bf:[TABLES] collect get} {hline 2}}Collect results from a Stata command{p_end}
{p2col:}({mansection TABLES collectget:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Basic prefix syntax to consume results from Stata commands

{p 8 16 2}
{cmd:collect}
[{cmd:get}]{cmd::} {it:command}


{pstd}
Full prefix syntax to consume results from Stata commands

{p 8 16 2}
[{it:prefix} ...{cmd::}]
{cmd:collect}
	[{cmd:get}]
	[{it:resultlist}]
	{ifin}
	[{cmd:,} {opt tags(tags)}]{cmd::} {it:command}


{pstd}
Consume results after running a Stata command

{p 8 16 2}
{cmd:collect} {cmd:get} {it:resultlist}
	[{cmd:,} {opt name(cname)}
	{opt tags(tags)}]


{phang}
where {it:prefix} may be {cmd:by}, {cmd:capture}, {cmd:frame}, {cmd:noisily},
{cmd:quietly}, or {cmd:version}.

{phang}
where {it:resultlist} is 

        {it:result} [{it:result} [...]]

{pmore}
{it:result}, when specified with the {cmd:collect} prefix, identifies
individual results to be added to the list of automatic results.

{pmore}
{it:result}, when specified with {cmd:collect} {cmd:get}, indicates
the type of results to be stored and identifies the results to add 
to the list of automatic results.

{pmore}
{it:result} may be one of the following:

{marker result}{...}
{p2col 11 28 30 2:{it:result}}Description{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{opt r()}}all {opt r()} results{p_end}
{p2col 11 28 30 2:{opt e()}}all {opt e()} results{p_end}
{p2col 11 28 30 2:{it:explist}}returned results and named expressions{p_end}
{p2line 10 2}

{pmore}
Specifying any {cmd:r()} result will also cause {cmd:collect}
to consume all {cmd:r()} results.  Specifying any {cmd:e()} 
result will also cause {cmd:collect}  to consume all {cmd:e()} 
results.

{phang2}
{it:explist} specifies which results to collect.
{it:explist} may include {it:result identifiers} and {it:named expressions}.

{phang3}
{it:result identifiers} are results stored in {cmd:r()} and {cmd:e()} by the
{it:command}.  For instance, {it:result identifiers} could be {cmd:r(mean)},
{cmd:r(C)}, or {cmd:e(chi2)}.  After estimation commands, {it:result}
{it:identifiers} also include the following:

{p2col 11 28 30 2:Identifier}Result{p_end}
{p2line 10 2}
{p2col 11 28 30 2:{cmd:_r_b}}coefficients or transformed coefficients reported
by {it:command}{p_end}
{p2col 11 28 30 2:{cmd:_r_se}}standard errors of {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_z}}test statistics for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_z_abs}}absolute values of {cmd:_r_z}{p_end}
{p2col 11 28 30 2:{cmd:_r_df}}degrees of freedom for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_p}}{it:p}-values for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_lb}}lower bounds of confidence intervals for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_ub}}upper bounds of confidence intervals for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_ci}}confidence intervals for {cmd:_r_b}{p_end}
{p2col 11 28 30 2:{cmd:_r_cri}}credible interval (CrI) of Bayesian estimates{p_end}
{p2col 11 28 30 2:{cmd:_r_crlb}}lower bound of CrI of Bayesian estimates{p_end}
{p2col 11 28 30 2:{cmd:_r_crub}}upper bound of CrI of Bayesian estimates{p_end}
{p2line 10 2}

{phang3}
{it:named expressions} are specified as {it:name} {cmd:=} {it:exp}, where
{it:name} may be any valid Stata name and {it:exp} is an expression, typically
an expression that involves one or more {it:result identifiers}.  Examples of
named expressions are {cmd:mean = r(mean)} and {cmd:sd = sqrt(r(variance))}.

{phang}
{it:tags} is a dimension and its corresponding level, or it is a
space-separated list of dimensions and their corresponding levels:

{phang2}
        {it:dimname}{cmd:[}{it:levvalue}{cmd:]}
	   [{it:dimname}{cmd:[}{it:levvalue}{cmd:]} ...]

{pmore}
If {it:levvalue} contains spaces, it must be enclosed in double quotes.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Summaries, tables, and tests > Tables and collections > Collect results}


{marker description}{...}
{title:Description}

{pstd}
The {cmd:collect} {cmd:get} command and {cmd:collect} prefix put 
results into a collection.  Collected results are scalars, 
macros, and matrices from {cmd:e()} and {cmd:r()} as well 
as scalar and matrix expressions.  Tables can be 
constructed from the results in the collection.

{pstd}
The {cmd:collect} {cmd:get} command identifies results from a
previous Stata command that are to be put into a collection.
The {cmd:collect} prefix puts results returned by the prefixed
command into a collection.

{pstd}
Both the {cmd:collect} {cmd:get} command and the {cmd:collect} prefix 
allow you to specify a list of results to add to the 
automatic {cmd:result} levels (automatic levels) for subsequent 
table layouts.  Specifying automatic levels at the time you 
collect results is an alternative to selecting the results 
to include at the time you lay out your table; see 
{manhelp collect_layout TABLES:collect layout}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection TABLES collectgetQuickstart:Quick start}

        {mansection TABLES collectgetRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt name(cname)} specifies the collection into which results will be
saved, instead of the current collection.

{dlgtab:Options}

{phang}
{opt tags(tags)} specifies additional tags to attach to the results being
consumed.  Each tag takes on the form {it:dimname} {cmd:[}{it:levvalue}{cmd:]};
to specify multiple tags separate them with a space.  The following dimension 
names are not allowed in {cmd:tags()}: {cmd:border_block}, {cmd:cell_type},
{cmd:program_class}, and {cmd:result_type}.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. collect clear}{p_end}
{phang2}{cmd:. sysuse auto}

{pstd}Consume results from {cmd:regress} and place them in the current
collection{p_end}
{phang2}{cmd:. collect get: regress mpg price i.foreign}

{pstd}Consume results from {cmd:regress} for the current collection and
add coefficients and standard errors to the automatic layout levels{p_end}
{phang2}{cmd:. collect _r_b _r_se: regress mpg price i.foreign}{p_end}
