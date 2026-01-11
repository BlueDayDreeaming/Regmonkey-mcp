{smcl}
{* *! version 1.0.0  02feb2023}{...}
{viewerdialog demandsys "dialog demandsys"}{...}
{vieweralsosee "[R] demandsys" "mansection R demandsys"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] demandsys postestimation" "help demandsys postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] nlsur" "help nlsur"}{...}
{viewerjumpto "Syntax" "demandsys##syntax"}{...}
{viewerjumpto "Menu" "demandsys##menu"}{...}
{viewerjumpto "Description" "demandsys##description"}{...}
{viewerjumpto "Links to PDF documentation" "demandsys##linkspdf"}{...}
{viewerjumpto "Options" "demandsys##options"}{...}
{viewerjumpto "Examples" "demandsys##examples"}{...}
{viewerjumpto "Stored results" "demandsys##results"}{...}
{viewerjumpto "References" "demandsys##references"}{...}
{p2colset 1 18 20 2}{...}
{p2col:{bf:[R] demandsys} {hline 2}}Estimation of flexible demand systems{p_end}
{p2col:}({mansection R demandsys:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:demandsys}
{it:model}
{help demandsys##varlist_s:{it:varlist_s}}
{ifin}
[{help demandsys##weight:{it:weight}}]{cmd:,}
{opth prices:(demandsys##varlist_p:varlist_p)}
{opth expend:iture(varname)}
[{it:options}]

{synoptset 35}{...}
{marker model}{...}
{synopthdr:model}
{synoptline}
{synopt:{opt cdo:uglas}}Cobb-Douglas demand system{p_end}
{synopt:{opt les}}linear expenditure system{p_end}
{synopt:{opt tra:nslog}}basic translog demand system{p_end}
{synopt:{opt gtra:nslog}}generalized translog demand system{p_end}
{synopt:{opt aids}}almost ideal demand system (AIDS){p_end}
{synopt:{opt gaids}}generalized AIDS{p_end}
{synopt:{opt qua:ids}}quadratic AIDS{p_end}
{synopt:{opt gqua:ids}}generalized quadratic AIDS{p_end}
{synoptline}
{p2colreset}{...}

{marker varlist_s}{...}
{phang}
{help varlist:{it:varlist_s}} indicates the list of {it:G} variables
containing the expenditure shares of the {it:G} goods in the model.

{synoptset 35 tabbed}{...}
{marker demandsys_options}{...}
{synopthdr}
{synoptline}
{syntab :Main}
{p2coldent :* {opth prices:(demandsys##varlist_p:varlist_p)}}specify the variables containing prices{p_end}
{p2coldent :* {opth expend:iture(varname)}}specify the variable containing total expenditure{p_end}
{synopt :{opt demog:raphics}{cmd:(}{it:{help demandsys##varlist_d:varlist_d}}[{cmd:,} {opt sc:aling}]{cmd:)}}specify other variables affecting a consumer's demand for the goods; use demographic scaling instead of translating{p_end}
{synopt :{opt picons:tant(#)}}specify constant term in transcendental logarithmic price index{p_end}

{syntab:SE/Robust}
{synopt :{opth vce:(demandsys##vcetype:vcetype)}}{it:vcetype} may be 
{opt gnr},
{opt r:obust},
{opt cl:uster} {it:clustvar},
{opt boot:strap}, or
{opt jack:knife}{p_end}

{syntab:Reporting}
{synopt :{opt elas:ticities(e_type)}}report elasticities; {it:e_type} may be 
{opt exp:enditure},
{opt comp:ensated},
 or {opt uncomp:ensated}{p_end}
{synopt :{opth labels:(strings:string)}}specify labels for goods{p_end}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{opt nohe:ader}}suppress the summary header at the top of the
output{p_end}
{synopt :{opt nocoeftable}}do not display the table of estimated
coefficients{p_end}
{synopt :{it:{help demandsys##display_options:display_options}}}control
        columns and column formats and line width{p_end}

{syntab:Optimization}
{synopt :{it:{help demandsys##optopts:optimization_options}}}control the
optimization process; seldom used{p_end}

INCLUDE help shortdes-coeflegend
{synoptline}
{p2colreset}{...}
{p 4 6 2}* {cmd:prices()} and {cmd:expenditure()} are required.{p_end}
{p 4 6 2}{cmd:collect} is allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}{cmd:aweight}s, {cmd:fweight}s, {cmd:iweight}s, and {cmd:pweight}s are
allowed; see {help weight}.{p_end}
{p 4 6 2}{cmd:coeflegend} does not appear in the dialog box.{p_end}
{p 4 6 2}See {manhelp demandsys_postestimation R:demandsys postestimation} for
features available after estimation.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Linear models and related > Multiple-equation models > Demand system}


{marker description}{...}
{title:Description}

{pstd}
{cmd:demandsys} fits demand systems, sets of equations derived from economic
theory that describe consumers' purchases of various goods or services.
{cmd:demandsys} allows you to fit eight different demand systems, including
the Cobb-Douglas system, the almost ideal demand system (AIDS) of
{help demandsys##deatonmuellbauer1980:Deaton and Muellbauer (1980)},
the translog indirect utility demand system of
{help demandsys##christensenjorgensonlau1975:Christensen, Jorgenson, and Lau (1975)}, 
and variants of the latter two.  You can also include demographic variables
that affect a consumer's or household's demands.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R demandsysQuickstart:Quick start}

        {mansection R demandsysRemarksandexamples:Remarks and examples}

        {mansection R demandsysMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{marker varlist_p}{...}
{phang}
{opth prices:(varlist:varlist_p)} specifies a list of {it:G} variables
corresponding to the prices of the {it:G} goods faced by each consumer.  The
number of variables specified here must match the number specified in
{it:varlist}{it:_s}, and the price variables must be specified in the same
order as the share variables.  All the price variables must be strictly
positive for all the demand systems implemented.  {cmd:prices()} is required.

{phang}
{opth expenditure:(varname)} specifies the variable corresponding to the total
expenditure on all goods within the system by each consumer.  This variable
must be strictly positive.  {cmd:expenditure()} is required.

{marker varlist_d}{...}
{phang}
{cmd:demographics(}{help varlist:{it:varlist_d}}[{cmd:, scaling}]{cmd:)}
specifies one or more demographic variables that affect each consumer's demand
for the goods in the system.  Suboption {cmd:scaling}, available only with
models {cmd:aids} and {cmd:quaids}, requests that demographics be incorporated
via demographic scaling rather than demographic translation, the default.

{phang}
{opt piconstant(#)} specifies the value of the constant term in the
transcendental logarithmic price index; by default, this is set to the
logarithm of the minimum expenditure observed in the sample.  This option is
relevant only for models {cmd:aids} and {cmd:quaids}.

{dlgtab:SE/Robust}

{marker vcetype}{...}
{phang}
{opt vce(vcetype)} specifies the type of standard error 
reported, which includes types that are derived from asymptotic theory 
({cmd:gnr}), that are robust to some kinds of misspecification 
({cmd:robust}), that allow for intragroup correlation 
({cmd:cluster} {it:clustvar}), and that use bootstrap or jackknife methods
({cmd:bootstrap}, {cmd:jackknife}); see {manhelpi vce_option R}.

{pmore}
{cmd:vce(gnr)}, the default, uses the conventionally derived variance 
estimator for nonlinear models fit using Gauss-Newton regression.

{dlgtab:Reporting}

{phang}
{opt elasticities(e_type)} requests that elasticities be reported instead of,
or in addition to, the parameter estimates.  {it:e_type} may be
{cmd:expenditure}, {cmd:compensated}, or {cmd:uncompensated}.
{cmd:expenditure} computes demand elasticity to changes in expenditure.
{cmd:compensated} computes demand elasticity to changes in prices, ignoring
income effects.  These elasticities are also known as Hicksian price
elasticities.  {cmd:uncompensated} computes demand elasticity to changes in
prices.  These elasticities are also known as Marshallian price elasticities.
The elasticities are computed at the estimation sample means of the prices,
expenditures, and any demographic variables specified.  For more flexibility
in obtaining elasticities, use the postestimation command
{helpb demandsys postestimation:estat elasticities}.

{phang}
{opth labels:(strings:string)} specifies a set of names with which 
the goods are to be labeled.  By default, if you specify a four-good demand 
system, then the goods will be labeled generically: "Good 1", "Good 2",
"Good 3", and "Good 4".

{pmore}
If you specify {cmd:labels("shelter fuel food other")}, then the four goods
will be labeled "shelter", "fuel", "food", and "other" in the output.  If you
specify a demand system with {it:G} goods, then you must supply {it:G} labels
separated by spaces.

{phang}
{opt level(#)}; see
     {helpb estimation options:[R] Estimation options}.

{phang}
{opt noheader} requests that the header summarizing the model, estimation 
sample, and other statistics not be shown in the output.

{phang}
{opt nocoeftable} requests that the table containing the parameter 
estimates, their standard errors, and so on not be displayed.  Typically,
you would use this option if you specify the {cmd:elasticities()} option.

{marker display_options}{...}
{phang}
{it:display_options}: {cmd:noci}, {opt nopv:alues}, 
{opth cformat:(%fmt)},
{opt pformat(%fmt)},
{opt sformat(%fmt)}, and
{opt nolstretch}; see
     {helpb estimation options:[R] Estimation options}.

{dlgtab:Optimization}

{marker optopts}{...}
{phang}
{it:optimization_options}: 
{opt iter:ate(#)},
[{cmd:no}]{cmd:log},
{opt tr:ace},
{opt eps(#)},
{opt ifgnlsiterate(#)},
{opt ifgnlseps(#)}, and
{opt delta(#)}.

{phang2}
{opt iterate(#)} specifies the maximum number of iterations to use for
nonlinear least squares at each round of feasible generalized nonlinear
least-squares (FGNLS) estimation.  The default is the number set using
{helpb set maxiter}, which is 300 by default.

{phang2}
INCLUDE help lognolog

{phang2}
{cmd:trace} specifies that 
the iteration log should include the current parameter vector.

{phang2}
{opt eps(#)} specifies the convergence criterion for successive parameter
estimates and for the residual sum of squares.  The default is {cmd:eps(1e-5)}
(0.00001).  {cmd:eps()} also specifies the convergence criterion for
successive parameter estimates between rounds of iterative FGNLS.

{phang2}
{opt ifgnlsiterate(#)} specifies the maximum number of 
FGNLS iterations to perform.  The default is the number set 
using {helpb set maxiter}, which is
INCLUDE help maxiter
by default.

{phang2}
{opt ifgnlseps(#)} specifies the convergence criterion 
for successive estimates of the error covariance matrix during iterative 
FGNLS estimation.  The default is {cmd:ifgnlseps(1e-10)}.

{phang2}
{opt delta(#)} specifies the relative change in a parameter to be used in
computing the numeric derivatives.  The derivative for parameter b_i is
computed as {c -(}f_i(x_i,b_1,b_2,...,b_i + d, b_[i+1],...) -
f_i(x_i,b_1,b_2,...,b_i,b_[i+1],...){c )-}/d,
where d = delta(|b_i| + delta).  The default is {cmd:delta(4e-7)}.

{pstd}
The following option is available with {cmd:demandsys} but is not shown in the
dialog box:

{phang}
{opt coeflegend}; see
     {helpb estimation options:[R] Estimation options}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse food_consumption}

{pstd}Fit a 5-good AIDS model{p_end}
{phang2}{cmd:. demandsys aids w_dairy w_proteins w_fruitveg w_flours w_misc,}
         {cmd:prices(p_dairy p_proteins p_fruitveg p_flours p_misc)}
	 {cmd:expenditure(expfd)}

{pstd}Fit a 5-good QUAIDS model, controlling for the number of children
and adults within each household{p_end}
{phang2}{cmd:. demandsys quaids w_dairy w_proteins w_fruitveg w_flours w_misc,} 
         {cmd:prices(p_dairy p_proteins p_fruitveg p_flours p_misc)} 
	          {cmd:expenditure(expfd) demographics(n_kids n_adults)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:demandsys} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:e(N)}}number of observations{p_end}
{synopt:{cmd:e(k)}}number of parameters{p_end}
{synopt:{cmd:e(k_eq)}}number of equations in {cmd:e(b)}{p_end}
{synopt:{cmd:e(n_demos)}}number of demographic factors{p_end}
{synopt:{cmd:e(n_goods)}}number of goods{p_end}
{synopt:{cmd:e(mss_}{it:#}{cmd:)}}model sum of squares for the {it:#}th equation{p_end}
{synopt:{cmd:e(rss_}{it:#}{cmd:)}}residual sum of squares for the {it:#}th equation{p_end}
{synopt:{cmd:e(tss_}{it:#}{cmd:)}}total sum of squares for the {it:#}th equation{p_end}
{synopt:{cmd:e(r2_}{it:#}{cmd:)}}R-squared for the {it:#}th equation{p_end}
{synopt:{cmd:e(ll)}}Gaussian log likelihood{p_end}
{synopt:{cmd:e(N_clust)}}number of clusters{p_end}
{synopt:{cmd:e(piconstant)}}number of constant term{p_end}
{synopt:{cmd:e(rank)}}rank of {cmd:e(V)}{p_end}
{synopt:{cmd:e(ic)}}number of iterations{p_end}
{synopt:{cmd:e(converged)}}{cmd:1} if converged, {cmd:0} otherwise{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:e(cmd)}}{cmd:demandsys}{p_end}
{synopt:{cmd:e(cmdline)}}command as typed{p_end}
{synopt:{cmd:e(wtype)}}weight type{p_end}
{synopt:{cmd:e(wexp)}}weight expression{p_end}
{synopt:{cmd:e(model)}}demand model{p_end}
{synopt:{cmd:e(model_eval)}}demand evaluator{p_end}
{synopt:{cmd:e(title)}}title in estimation output{p_end}
{synopt:{cmd:e(clustvar)}}name of cluster variable{p_end}
{synopt:{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt:{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt:{cmd:e(demo_type)}}demographic variable specification{p_end}
{synopt:{cmd:e(demos)}}demographic variables{p_end}
{synopt:{cmd:e(has_demos)}}{cmd:1} if demographic variables are used, {cmd:0} otherwise{p_end}
{synopt:{cmd:e(expenditures)}}expenditures variable{p_end}
{synopt:{cmd:e(prices)}}price variables{p_end}
{synopt:{cmd:e(shares)}}expenditure-share variables{p_end}
{synopt:{cmd:e(r2_type)}}R-squared type computed{p_end}
{synopt:{cmd:e(p_index)}}whether model has price index{p_end}
{synopt:{cmd:e(properties)}}{cmd:b V}{p_end}
{synopt:{cmd:e(estat_cmd)}}program used to implement {cmd:estat}{p_end}
{synopt:{cmd:e(predict)}}program used to implement {cmd:predict}{p_end}
{synopt:{cmd:e(marginsok)}}predictions allowed by {cmd:margins}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt:{cmd:e(b)}}coefficient vector{p_end}
{synopt:{cmd:e(Sigma)}}error covariance matrix (Sigma hat){p_end}
{synopt:{cmd:e(V)}}variance-covariance matrix of the estimators{p_end}
{synopt:{cmd:e(b_normalized)}}coefficient vector of the normalized parameters{p_end}
{synopt:{cmd:e(V_normalized)}}variance-covariance matrix of the normalized parameters{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt:{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}

INCLUDE help rtable


{marker references}{...}
{title:References}

{marker banksblundelllewbel1997}{...}
{phang}
Banks, J., R. Blundell, and A. Lewbel. 1997. Quadratic Engle curves and
consumer demand. {it:Review of Economics and Statistics} 79: 527-539.
{browse "https://doi.org/10.1162/003465397557015"}.

{marker christensenjorgensonlau1975}{...}
{phang}
Christensen, L. R., D. W. Jorgenson, and L. J. Lau. 1975. Transcendental
logarithmic utility functions. {it:American Economic Review} 65: 367-383.
{browse "https://doi.org/10.2307/1927992"}.

{marker deatonmuellbauer1980}{...}
{phang}
Deaton, A. S., and J. Muellbauer. 1980. An almost ideal demand system.
{it:American Economic Review} 70: 312-326.

{marker pollakwales1992}{...}
{phang}
Pollak, R. A., and T. J. Wales. 1992. {it:Demand System Specification}
{it:and Estimation}. New York: Oxford University Press.

{marker stone1954}{...}
{phang}
Stone, R. 1954. Linear expenditure systems and demand analysis: An application
to the pattern of British demand.
{it:Economic Journal} 64: 511-527.
{browse "https://doi.org/10.2307/2227743"}.
{p_end}
