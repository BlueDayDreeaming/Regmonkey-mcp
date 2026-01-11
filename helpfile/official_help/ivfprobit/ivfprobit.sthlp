{smcl}
{* *! version 1.0.0  17feb2023}{...}
{viewerdialog ivfprobit "dialog ivfprobit"}{...}
{viewerdialog "svy: ivfprobit" "dialog ivfprobit, message(-svy-) name(svy_ivfprobit)"}{...}
{vieweralsosee "[R] ivfprobit" "mansection R ivfprobit"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] ivfprobit postestimation" "help ivfprobit postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[ERM] eprobit" "help eprobit"}{...}
{vieweralsosee "[R] fracreg" "help fracreg"}{...}
{vieweralsosee "[R] gmm" "help gmm"}{...}
{vieweralsosee "[R] ivprobit" "help ivprobit"}{...}
{vieweralsosee "[R] ivregress" "help ivregress"}{...}
{vieweralsosee "[R] ivtobit" "help ivtobit"}{...}
{vieweralsosee "[R] probit" "help probit"}{...}
{vieweralsosee "[SVY] svy estimation " "help svy_estimation"}{...}
{vieweralsosee "[XT] xtprobit" "help xtprobit"}{...}
{viewerjumpto "Syntax" "ivfprobit##syntax"}{...}
{viewerjumpto "Menu" "ivfprobit##menu"}{...}
{viewerjumpto "Description" "ivfprobit##description"}{...}
{viewerjumpto "Links to PDF documentation" "ivfprobit##linkspdf"}{...}
{viewerjumpto "Options" "ivfprobit##options"}{...}
{viewerjumpto "Example" "ivfprobit##example"}{...}
{viewerjumpto "Stored results" "ivfprobit##results"}{...}
{p2colset 1 18 20 2}{...}
{p2col:{bf:[R] ivfprobit} {hline 2}}Fractional probit model with continuous
endogenous covariates{p_end}
{p2col:}({mansection R ivfprobit:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:ivfprobit}
{depvar}
[{it:{help varlist:varlist1}}] 
{cmd:(}{it:varlist2} {cmd:=} {it:varlist}_iv{cmd:)}
{ifin}
[{help ivfprobit##weight:{it:weight}}]
[{cmd:,} {it:options}]

{phang}
{it:varlist1} is the list of exogenous variables.

{phang}
{it:varlist2} is the list of endogenous variables.

{phang}
{it:varlist}_iv is the list of exogenous variables used with
  {it:varlist1} as instruments for {it:varlist2}.

{synoptset 28 tabbed}{...}
{synopthdr}
{synoptline}
{syntab :Model}
{synopt :{opt nocons:tant}}suppress constant term{p_end}
{synopt :{opth const:raints(numlist)}}apply specified linear constraints{p_end}

{syntab:SE/Robust}
{synopt :{opth vce:(vcetype)}}{it:vcetype} may be {opt r:obust},
	{opt cl:uster} {it:clustvar},
        {opt boot:strap}, or {opt jack:knife}{p_end}

{syntab:Reporting}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{opt first}}report first-stage regression{p_end}
{synopt :{opt nocnsr:eport}}do not display constraints{p_end}
{synopt :{help ivfprobit##display_options:{it:display_options}}}control
INCLUDE help shortdes-displayoptall

{syntab:Maximization}
{synopt :{help ivfprobit##maximize_options:{it:maximize_options}}}control the maximization process{p_end}

INCLUDE help shortdes-coeflegend
{synoptline}
{p 4 6 2}
{it:varlist1} and {it:varlist}_iv may contain factor variables;
see {help fvvarlist}.{p_end}
{p 4 6 2}
{it:depvar}, {it:varlist1}, {it:varlist2}, and {it:varlist}_iv may contain
time-series operators; see {help tsvarlist}.{p_end}
{p 4 6 2}
{cmd:bootstrap},
{cmd:by},
{cmd:collect},
{cmd:fp},
{cmd:jackknife},
{cmd:rolling},
{cmd:statsby}, and
{cmd:svy}
are allowed; see {help prefix}.{p_end}
{p 4 6 2}Weights are not allowed with the {helpb bootstrap} prefix.{p_end}
{p 4 6 2}
{cmd:vce()} and weights are not allowed with the {helpb svy} prefix.{p_end}
{marker weight}{...}
{p 4 6 2}
{cmd:fweight}s, {cmd:iweight}s, and {cmd:pweight}s are allowed.
See {help weight}.{p_end}
{p 4 6 2}
{opt coeflegend} does not appear in the dialog box.{p_end}
{p 4 6 2}See {manhelp ivfprobit_postestimation R:ivfprobit postestimation} for
features available after estimation.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Endogenous covariates > Fractional probit with endogenous covariates}


{marker description}{...}
{title:Description}

{pstd}
{cmd:ivfprobit} fits a model for a fractional dependent variable, such as a
rate or proportion, where one or more of the covariates are endogenous.  The
dependent variable must be greater than or equal to 0 and less than or equal
to 1.  {cmd:ivfprobit} assumes all endogenous covariates are continuous.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R ivfprobitQuickstart:Quick start}

        {mansection R ivfprobitRemarksandexamples:Remarks and examples}

        {mansection R ivfprobitMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{phang}
{opt noconstant}, {opth constraints(numlist)}; see
{helpb estimation options:[R] Estimation options}.

{dlgtab:SE/Robust}

INCLUDE help vce_rcbj

{dlgtab:Reporting}

{phang}
{opt level(#)}; see
{helpb estimation options:[R] Estimation options}.

{phang}
{opt first} requests that the parameters for the reduced-form equations
showing the relationships between the endogenous variables and instruments be
displayed.  The default is not to show these parameter estimates.

{phang}
{opt nocnsreport}; see
{helpb estimation options:[R] Estimation options}.

{marker display_options}{...}
INCLUDE help displayopts_list

{dlgtab:Maximization}

{marker maximize_options}{...}
{phang}
{it:maximize_options}:
{opt dif:ficult},
{opth tech:nique(maximize##algorithm_spec:algorithm_spec)},
{opt iter:ate(#)}, [{cmd:no}]{opt log}, {opt tr:ace},
{opt grad:ient},
{opt showstep},
{opt hess:ian},
{opt showtol:erance},
{opt tol:erance(#)},
{opt ltol:erance(#)},
{opt nrtol:erance(#)}, {opt nonrtol:erance}, and
{opt from(init_specs)}; see {helpb maximize:[R] Maximize}.

{pstd}
The following option is available with {opt ivfprobit} but is not shown in
the dialog box:

{phang}
{opt coeflegend}; see
     {helpb estimation options##coeflegend:[R] Estimation options}.


{marker example}{...}
{title:Example}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse 401k}{p_end}

{pstd}Fit the fractional probit model, accounting for endogeneity of
{cmd:mrate}{p_end}
{phang2}{cmd:. ivfprobit prate c.ltotemp##c.ltotemp i.sole (mrate = c.age##c.age)}


{marker results}{...}
{title:Stored results}

{pstd}
{opt ivfprobit} stores the following in {opt e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(N)}}number of observations{p_end}
{synopt :{cmd:e(k)}}number of parameters{p_end}
{synopt :{cmd:e(k_eq)}}number of equations in {cmd:e(b)}{p_end}
{synopt :{cmd:e(k_eq_model)}}number of equations in overall model test{p_end}
{synopt :{cmd:e(k_dv)}}number of dependent variables{p_end}
{synopt :{cmd:e(df_m)}}model degrees of freedom{p_end}
{synopt :{cmd:e(ll)}}log likelihood{p_end}
{synopt :{cmd:e(N_clust)}}number of clusters{p_end}
{synopt :{cmd:e(endog_ct)}}number of endogenous covariates{p_end}
{synopt :{cmd:e(p)}}model Wald {it:p}-value{p_end}
{synopt :{cmd:e(p_exog)}}exogeneity test Wald {it:p}-value{p_end}
{synopt :{cmd:e(chi2)}}model Wald chi-squared{p_end}
{synopt :{cmd:e(chi2_exog)}}Wald chi-squared test of exogeneity{p_end}
{synopt :{cmd:e(rank)}}rank of {cmd:e(V)}{p_end}
{synopt :{cmd:e(ic)}}number of iterations{p_end}
{synopt :{cmd:e(rc)}}return code{p_end}
{synopt :{cmd:e(converged)}}{cmd:1} if converged, {cmd:0} otherwise{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmd)}}{cmd:ivfprobit}{p_end}
{synopt :{cmd:e(cmdline)}}command as typed{p_end}
{synopt :{cmd:e(depvar)}}name of dependent variable{p_end}
{synopt :{cmd:e(endog)}}names of endogenous variables{p_end}
{synopt :{cmd:e(exog)}}names of exogenous variables{p_end}
{synopt :{cmd:e(wtype)}}weight type{p_end}
{synopt :{cmd:e(wexp)}}weight expression{p_end}
{synopt :{cmd:e(title)}}title in estimation output{p_end}
{synopt :{cmd:e(clustvar)}}name of cluster variable{p_end}
{synopt :{cmd:e(chi2type)}}{cmd:Wald}; type of model chi-squared test{p_end}
{synopt :{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt :{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt :{cmd:e(opt)}}type of optimization{p_end}
{synopt :{cmd:e(which)}}{cmd:max} or {cmd:min}; whether optimizer is to perform maximization or minimization{p_end}
{synopt :{cmd:e(ml_method)}}type of {cmd:ml} method{p_end}
{synopt :{cmd:e(user)}}name of likelihood-evaluator program{p_end}
{synopt :{cmd:e(technique)}}maximization technique{p_end}
{synopt :{cmd:e(properties)}}{cmd:b V}{p_end}
{synopt :{cmd:e(estat_cmd)}}program used to implement {cmd:estat}{p_end}
{synopt :{cmd:e(predict)}}program used to implement {cmd:predict}{p_end}
{synopt :{cmd:e(footnote)}}program used to implement the footnote display{p_end}
{synopt :{cmd:e(marginsok)}}predictions allowed by {cmd:margins}{p_end}
{synopt :{cmd:e(asbalanced)}}factor variables {cmd:fvset} as {cmd:asbalanced}{p_end}
{synopt :{cmd:e(asobserved)}}factor variables {cmd:fvset} as {cmd:asobserved}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:e(b)}}coefficient vector{p_end}
{synopt :{cmd:e(Cns)}}constraints matrix{p_end}
{synopt :{cmd:e(ilog)}}iteration log (up to 20 iterations){p_end}
{synopt :{cmd:e(gradient)}}gradient vector{p_end}
{synopt :{cmd:e(Sigma)}}Sigma hat{p_end}
{synopt :{cmd:e(V)}}variance-covariance matrix of the estimators{p_end}
{synopt :{cmd:e(V_modelbased)}}model-based variance{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt :{cmd:e(sample)}}marks estimation sample{p_end}

INCLUDE help rtable
