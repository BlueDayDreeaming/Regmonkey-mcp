{smcl}
{* *! version 1.0.1  05jun2023}{...}
{vieweralsosee "[ADAPT] gsdesign usermethod" "mansection ADAPT gsdesignusermethod"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ADAPT] GSD intro" "mansection ADAPT GSDintro"}{...}
{vieweralsosee "[ADAPT] gs" "help gs"}{...}
{vieweralsosee "[ADAPT] gsbounds" "help gsbounds"}{...}
{vieweralsosee "[ADAPT] gsdesign" "help gsdesign"}{...}
{vieweralsosee "[ADAPT] Glossary" "help adapt_glossary"}{...}
{vieweralsosee "[PSS-2] power usermethod" "help power usermethod"}{...}
{viewerjumpto "Syntax" "gsdesign_usermethod##syntax"}{...}
{viewerjumpto "Description" "gsdesign_usermethod##description"}{...}
{viewerjumpto "Links to PDF documentation" "gsdesign_usermethod##linkspdf"}{...}
{viewerjumpto "Options" "gsdesign_usermethod##options"}{...}
{viewerjumpto "Stored results" "gsdesign_usermethod##stored_results"}{...}
{viewerjumpto "Remarks" "gsdesign_usermethod##remarks"}{...}
{p2colset 1 32 34 2}{...}
{p2col:{bf:[ADAPT]} {it:gsdesign usermethod} {hline 2}}Add your own methods to the gsdesign command{p_end}
{p2col:}({mansection ADAPT gsdesignusermethod:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 29 2}
{cmd:gsdesign} {help gsdesign_usermethod##usermethod:{it:usermethod}} ...
[{cmd:,} {help gsdesign_usermethod##sntx_designopts:{it:designopts}} 
{help gsdesign_usermethod##sntx_boundopts:{it:boundopts}}]

{marker usermethod}{...}
{phang}
where {it:usermethod} is the name of the method you would like to add to the
{cmd:gsdesign} command,
{help gsdesign_usermethod##sntx_designopts:{it:designopts}} are options
controlling the sample-size calculation, and
{help gsdesign_usermethod##sntx_boundopts:{it:boundopts}} are options
controlling the calculation of the stopping boundaries.

{phang}
When naming your {cmd:gsdesign} methods, you should follow the same convention
as for naming the programs you add to Stata -- do not pick "nice" names that
may later be used by Stata's built-in methods.  The length of {it:usermethod}
may not exceed 16 characters.

{marker sntx_designopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:designopts}
{synoptline}
{syntab:Main}
{synopt :{it:usermethodopts}}method-specific options for user-defined method{p_end}
{p2coldent:* {opt a:lpha(#)}}overall significance level for all tests; default is {cmd:alpha(0.05)}{p_end}
{p2coldent:* {opt p:ower(#)}}overall power for all tests; default is {cmd:power(0.8)}{p_end}
{synopt :{opt b:eta(#)}}overall probability of type II error for all tests; default is {cmd:beta(0.2)}{p_end}
{synopt :{opt onesid:ed}}request a one-sided test; default is two-sided{p_end}
{p2coldent:* {opt nfrac:tional}}report fractional sample size{p_end}
{synoptline}
{p 4 6 2}
* User-written sample-size evaluators must allow options {cmd:alpha()},
{cmd:power()}, and {cmd:nfractional}.{p_end}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}

INCLUDE help gsd_sntx_boundopt.ihlp

INCLUDE help gs_sntx_boundclass.ihlp

{marker sntx_graphopts}{...}
{synoptset 35}{...}
{synopthdr:graphopts}
{synoptline}
{synopt :{opt xdimsamp:size}}label the {it:x} axis with the sample size collected (default){p_end}
{synopt :{opt xdiminfo:rmation}}label the {it:x} axis with the information fraction; use information levels if {cmd:information()} specified{p_end}
INCLUDE help gs_sntx_graphopt.ihlp

INCLUDE help gs_sntx_optimopt.ihlp


{marker description}{...}
{title:Description}

{pstd}
The {helpb gsdesign} {it:usermethod} command allows you to add your own methods
to create a group sequential design and produce tables and graphs of the
stopping boundaries.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection ADAPT gsdesignusermethodRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

INCLUDE help gsd_opt_designopt.ihlp

{dlgtab:Bounds}

INCLUDE help gsd_opt_boundopt.ihlp

{marker opt_graphopt}{...}
{dlgtab:Graph}

{phang}
{cmd:graphbounds} and {opt graphbounds(graphopts)} produce graphical output
showing the stopping boundaries.

{pmore}
{it:graphopts} are the following:

{phang3}
{cmd:xdimsampsize} labels the {it:x} axis with the sample size collected (the
default).

{phang3}
{cmd:xdiminformation} labels the {it:x} axis with the information fraction
unless {cmd:information()} is specified, in which case information levels will
be used.

INCLUDE help gs_opt_graphopt.ihlp

INCLUDE help gs_opt_matlistopt.ihlp

INCLUDE help gs_opt_optimopt.ihlp


{it:{ul:boundary}}

INCLUDE help gs_opt_boundclass.ihlp


{marker stored_results}
{title:Stored results}

{pstd}
Stored results include those stored by the user-defined method and the
standard results from {cmd:gsdesign}; see
{help gsdesign##results:{it:Stored results}} in
{manhelp gsdesign ADAPT}.


{marker remarks}{...}
{title:Remarks}

    {title:Steps for adding a new method to the gsdesign command}

{pstd}
{cmd:gsdesign} works by combining stopping boundaries calculated by
{helpb gsbounds} with the fixed-design sample size calculated by
{helpb power}.  If the sample-size calculation you want does not exist as an
built-in {cmd:power} method, you can write your own sample-size evaluator and
use it with {cmd:gsdesign}.

{pstd}
Adding your own methods to {cmd:gsdesign} is easy.  Suppose you want to add
your own method, {it:usermethod}, to {cmd:gsdesign}:

{p 8 11 2}
1. Create the evaluator, an {help return:r-class program} called
{cmd:power_cmd_}{it:usermethod} that computes the sample size that would be
required for a {help adapt_glossary##def_fixdesign:fixed study design}.  Save
the program as ado-file {cmd:power_cmd_}{it:usermethod}{cmd:.ado}.

{p 16 19 2}
A. Be sure your program accepts the {cmd:nfractional} option.  This is
necessary because {cmd:gsdesign} uses fractional sample sizes when calculating
the sample size required at each look.

{p 16 19 2}
B. Store the resulting sample size following {cmd:power}'s simple naming
conventions.  Store the total sample size in {cmd:r(N)}.  For two-sample
methods, additionally store control-group and experimental-group sample sizes
in {cmd:r(N1)} and {cmd:r(N2)}, respectively.  For time-to-event methods,
additionally store the number of events in {cmd:r(E)} and store local macro
{cmd:r(endpoint)} as "{cmd:survival}".

{p 16 19 2}
C. If your method allows one-sided tests, store local macro {cmd:r(direction)}
as "{cmd:upper}" for an upper one-sided test and as "{cmd:lower}" for a lower
one-sided test.

{p 8 11 2}
2. Optionally, create an initializer or a parser,
{help return:s-class programs} called, respectively,
{cmd:power_cmd_}{it:usermethod}{cmd:_init} (defined by ado-file
{cmd:power_cmd_}{it:usermethod}{cmd:_init.ado}) and
{cmd:power_cmd_}{it:usermethod}{cmd:_parse} (defined by ado-file
{cmd:power_cmd_}{it:usermethod}{cmd:_parse.ado}).  This step is not necessary
but can be used to customize the titles and parameters displayed by
{cmd:gsdesign}.  See
{mansection ADAPT gsdesignusermethodRemarksandexamplesinitparse:{it:Initializer and parser}}
for more details.

{p 8 11 2}
3. Place all of your programs where Stata can find them.

{pstd}
You are done.  You can now use {cmd:gsdesign} {it:usermethod} like any other
{cmd:gsdesign} method.


{marker introex}{...}
    {title:A quick example}

{pstd}
Before we discuss the technical details in the following sections, let's try
an example to show how easy this all is.  We will write a program to compute
sample size for a fixed-study one-sample {it:z} test given standardized
difference, significance level, and power.  For simplicity, we assume a
two-sided test.

{pstd}
We will call our new method {cmd:myztest} and save it as
{cmd:power_cmd_myztest.ado}.

{marker myztest}{...}
{p 12 18 2}{cmd:program power_cmd_myztest, rclass}{p_end}
{p 20 26 2}{cmd:version {ccl stata_version}}{p_end}

{p 20 26 2}/* parse syntax */{p_end}
{p 20 26 2}{cmd:syntax, STDDiff(real)      /// standardized difference (effect size)}{p_end}
{p 20 26 2}{cmd:[ Alpha(real 0.05) /// significance level}{p_end}
{p 22 26 2}{cmd:Power(real 0.8)  /// power}{p_end}
{p 22 26 2}{cmd:NFRACtional      /// report fractional sample size}{p_end}
{p 20 26 2}{cmd:] }{p_end}

{p 20 26 2}/* calculate sample size for a fixed study */{p_end}
{p 20 26 2}{cmd:tempname N}{p_end}
{p 20 26 2}{cmd:scalar `N' = ((invnormal(`power') + invnormal(1 - `alpha' / 2)) / `stddiff')^2}{p_end}
{p 20 26 2}{cmd:if ("`nfractional'" == "") {c -(}}{p_end}
{p 30 36 2}{cmd:scalar `N' = ceil(`N')}{p_end}
{p 20 26 2}{cmd:{c )-}}{p_end}

{p 20 26 2}/* return stored results */{p_end}
{p 20 26 2}{cmd:return scalar N       = `N'}{p_end}
{p 20 26 2}{cmd:return scalar alpha   = `alpha'}{p_end}
{p 20 26 2}{cmd:return scalar power   = `power'}{p_end}
{p 20 26 2}{cmd:return scalar stddiff = `stddiff'}{p_end}
{p 12 18 2}{cmd:end}{p_end}

{pstd}
Our program consists of three sections: the {helpb syntax} command for parsing
options, the sample-size computation, and returning the stored results.  The
three sections work as follows:

{p 10 17 2}
Parse: The {cmd:power_cmd_myztest} program accepts three of {cmd:gsdesign}'s
{help gsdesign_usermethod##sntx_designopts:{it:designopts}}:
{cmd:alpha()} for significance level, {cmd:power()} for power, and
{cmd:nfractional} to compute fractional sample size.  It also has its own
option, {cmd:stddiff()}, to specify a standardized difference.

{p 8 17 2}
Compute: After parsing options, sample size is computed and stored in
{mansection P macroRemarksandexamplesThetempvar,tempname,andtempfilecommands:temporary scalar} {cmd:`N'}.

{p 9 17 2}
Return: Finally, the resulting sample size and other results are returned as
scalars.  Following {cmd:power}'s 
{mansection PSS-2 powerusermethodRemarksandexamplesconvention:convention} for
naming commonly returned results, the computed sample size is stored in
{cmd:r(N)}, the significance level in {cmd:r(alpha)}, and the power in
{cmd:r(power)}.  The program additionally stores the standardized difference
in {cmd:r(stddiff)}.

{pstd}
We save our program as {cmd:power_cmd_myztest.ado} and place the program
{mansection P sysdirRemarksandexamplesadopath:where Stata can find it}.  Now
we can use {cmd:myztest} within {cmd:gsdesign} as we would any other existing
method of {cmd:gsdesign}.

{pstd}
To design a group sequential trial using {cmd:myztest} with a standardized
difference of 0.7 and default specifications of O'Brien–Fleming efficacy
bounds with two evenly spaced looks, power of 0.8, and two-sided significance
level of 0.05, we run

{phang2}
{cmd:. gsdesign myztest, stddiff(0.7)}

{pstd}
We can use any type of boundary allowed by {cmd:gsdesign}, and we can even
display the bounds on a graph.  For a four-look design with Wang–Tsiatis
efficacy bounds with efficacy parameter Delta_e = 0.25 and O'Brien–Fleming
nonbinding futility bounds, we run

{phang2}
{cmd:. gsdesign myztest, stddiff(0.7) efficacy(wtsiatis(0.25)) nlooks(4) graphbounds}

{pstd}
The above is just a simple example.  Your program can be as complicated as you
would like; you can even use simulations to compute your results.  You can also
customize your output and graphs with an
{mansection ADAPT gsdesignusermethodRemarksandexamplesinitparse:initializer or parser}.{p_end}
