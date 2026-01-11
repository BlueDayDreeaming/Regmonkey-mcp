{smcl}
{* *! version 1.0.0  18jan2023}{...}
{viewerdialog ivqregress "dialog ivqregress"}{...}
{vieweralsosee "[R] ivqregress" "mansection R ivqregress"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] ivqregress postestimation" "help ivqregress postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] ivregress" "help ivregress"}{...}
{vieweralsosee "[R] qreg" "help qreg"}{...}
{viewerjumpto "Syntax" "ivqregress##syntax"}{...}
{viewerjumpto "Menu" "ivqregress##menu"}{...}
{viewerjumpto "Description" "ivqregress##description"}{...}
{viewerjumpto "Links to PDF documentation" "ivqregress##linkspdf"}{...}
{viewerjumpto "Options" "ivqregress##options"}{...}
{viewerjumpto "Examples" "ivqregress##examples"}{...}
{viewerjumpto "Stored results" "ivqregress##results"}{...}
{viewerjumpto "References" "ivqregress##references"}{...}
{p2colset 1 19 21 2}{...}
{p2col:{bf:[R] ivqregress} {hline 2}}Instrumental-variables quantile regression{p_end}
{p2col:}({mansection R ivqregress:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{marker iqrsyntax}{...}
{pstd}
Inverse quantile regression (IQR) estimator

{p 8 14 2}
{cmd:ivqregress iqr}
{depvar}
[{varlist}_1]
{cmd:(}{varname} {cmd:=} {varlist}_iv{cmd:)}
{ifin}
[{cmd:,} {help ivqregress##optstable:{it:options}}
{help ivqregress##IQR_options:{it:IQR_options}}]


{marker smoothsyntax}{...}
{pstd}
Smoothed estimating equations (SEE) estimator

{p 8 14 2}
{cmd:ivqregress smooth}
{depvar}
[{varlist}_1]
{cmd:(}{varlist}_2 {cmd:=} {varlist}_iv{cmd:)}
{ifin}
[{cmd:,} {help ivqregress##optstable:{it:options}}
{help ivqregress##SEE_options:{it:SEE_options}}]


{phang}
{it:varlist}_1 is the list of exogenous variables.

{phang}
{it:varname} is an endogenous variable.

{phang}
{it:varlist}_2 is the list of endogenous variables.

{phang}
{it:varlist}_iv is the list of exogenous variables used with
{it:varlist}_1 as instruments for {it:varlist}_2 and 
{it:varname}.

{marker optstable}{...}
{synoptset 32 tabbed}{...}
{synopthdr}
{synoptline}
{syntab :Model}
{synopt :{opth q:uantile(numlist)}}estimate quantiles specified in {it:numlist}; default is {cmd:quantile(0.5)}{p_end}

{syntab:SE/Robust}
{synopt :{cmd:vce(}[{it:vcetype}][{cmd:,} {help ivqregress##vceopts:{it:vceopts}}]{cmd:)}}technique used to estimate standard errors; {it:vcetype} may be {opt r:obust} (the default) or {opt boot:strap}{p_end}

{syntab:Reporting}
{synopt :{opt l:evel(#)}}set confidence level; default is {cmd:level(95)}{p_end}
{synopt :{it:{help ivqregress##display_options:display_options}}}control
INCLUDE help shortdes-displayoptall

{syntab:Optimization}
{synopt :[{cmd:no}]{cmd:log}}suppress or display the iteration log{p_end}
{synopt :{opt verbose}}display a verbose iteration log{p_end}

INCLUDE help shortdes-coeflegend
{synoptline}

{marker IQR_options}{...}
{synopthdr:IQR_options}
{synoptline}
{syntab:Options}
{synopt :{opt bound}{cmd:(}{it:#}_min {it:#}_max [{cmd:,} {cmd:at(}{it:#}_q{cmd:)}]{cmd:)}}specify the lower and upper bounds for the grid
in the {it:#}_qth quantile estimation; may be repeated{p_end}
{synopt :{opt ngrid(#_g)}}use {it:#}_g grid points; default is {cmd:ngrid(30)}{p_end}
{synoptline}

{marker SEE_options}{...}
{synopthdr:SEE_options}
{synoptline}
{syntab:Options}
{synopt :{opt initbw:idth}{cmd:(}{it:#}_b [{cmd:,} {cmd:at(}{it:#}_q{cmd:)}]{cmd:)}}specify initial bandwidth {it:#}_b to smooth the estimating equations for the
{it:#}_qth quantile estimation; default is the theoretical optimal bandwidth;
may be repeated{p_end}
{synopt :{opt iter:ate(#)}}perform maximum of {it:#} iterations when solving the estimating equation; default is {cmd:iterate(100)}{p_end}
{synopt :{opt nosearchbwidth}}do not search for feasible bandwidth if the initial bandwidth is not feasible; default is to search for feasible bandwidth{p_end}
{synopt :{opt tol:erance(#)}}specify the tolerance for the coefficient vector; default is {cmd:tolerance(1e-9)}{p_end}
{synopt :{opt ztol:erance(#)}}specify the tolerance to determine whether the proposed solution for a zero-finding problem is sufficiently close to 0; default is {cmd:ztolerance(1e-9)}{p_end}
{synoptline}
{p2colreset}{...}

{marker vceopts}{...}
{synoptset 32}{...}
{synopthdr:vceopts}
{synoptline}
{synopt :{opth kernel:(ivqregress##kernel:kernel)}}use a nonparametric kernel density estimator; default is {cmd:epanechnikov}{p_end}
{synopt :{cmd:bwidth(}{it:#}|{help ivqregress##bwrule:{it:bwrule}}{cmd:)}}specify the bandwidth to be used by the kernel density estimator; default is {cmd:silverman}, which is Silverman's rule of thumb{p_end}
{synoptline}

{marker kernel}{...}
{synopthdr:kernel}
{synoptline}
{synopt :{opt ep:anechnikov}}Epanechnikov kernel function; the default{p_end}
{synopt :{opt epan2}}alternative Epanechnikov kernel function{p_end}
{synopt :{opt bi:weight}}biweight kernel function{p_end}
{synopt :{opt cos:ine}}cosine trace kernel function{p_end}
{synopt :{opt gau:ssian}}Gaussian kernel function{p_end}
{synopt :{opt par:zen}}Parzen kernel function{p_end}
{synopt :{opt rec:tangle}}rectangle kernel function{p_end}
{synopt :{opt tri:angle}}triangle kernel function{p_end}
{synoptline}

{marker bwrule}{...}
{synopthdr:bwrule}
{synoptline}
{synopt :{opt si:lverman}}Silverman's rule of thumb; the default{p_end}
{synopt :{opt hs:heather}}Hall–Sheather's bandwidth{p_end}
{synopt :{opt bo:finger}}Bofinger's bandwidth{p_end}
{synoptline}
{p2colreset}{...}

{p 4 6 2}
{it:varlist}_1, {it:varname}, {it:varlist}_2, and {it:varlist}_iv
may contain factor variables; see {help fvvarlist}.{p_end}
{p 4 6 2}
{opt bootstrap},
{opt by},
{opt collect},
{opt rolling},
and {opt statsby},
are allowed; see {help prefix}.{p_end}
{p 4 6 2}
{opt coeflegend} does not appear in the dialog box.{p_end}
{p 4 6 2}
See {manhelp ivqregress_postestimation R:ivqregress postestimation} for
features available after estimation.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Endogenous covariates > Quantile regression with endogenous covariates}


{marker description}{...}
{title:Description}

{pstd}
{cmd:ivqregress} fits a linear instrumental-variables quantile regression
(IVQR) model that accounts for endogenous covariates using two estimators: the
inverse quantile regression (IQR) estimator proposed in
{help ivqregress##chernozhukovhansen2006:Chernozhukov and Hansen (2006)}
and the smoothed estimating equations (SEE) estimator outlined in
{help ivqregress##kaplansun2017:Kaplan and Sun (2017)}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R ivqregressQuickstart:Quick start}

        {mansection R ivqregressRemarksandexamples:Remarks and examples}

        {mansection R ivqregressMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}

{phang}
{opth quantile(numlist)} 
specifies the quantiles to be estimated and should contain numbers between 0
and 1, exclusive.  Numbers larger than 1 are interpreted as percentages.  The
default is {cmd:quantile(0.5)}, which corresponds to the median.

{dlgtab:Options}

{pstd}
The following options apply only to the IQR estimator.

{phang2}
{cmd:bound(}{it:#}_min {it:#}_max [{cmd:,} {cmd:at(}{it:#}_q{cmd:)}]{cmd:)}
specifies the lower bound ({it:#}_min) and the upper bound ({it:#}_max) for
the grid in the {it:#}_qth quantile estimation.  By default, the bounds are
determined by the two-stage quantile regression, extending the two-stage
median regression in {help ivqregress##amemiya1982:Amemiya (1982)}.  This
option is repeatable as long as different quantiles {it:#}_q are given in each
specification.

{pmore2}
The specified bound is required to be wider than the {it:#}_level confidence
interval (CI) that is robust to the weak instruments, which is also known as
dual CI.  The value of {it:#}_level can be specified in the {cmd:level()}
option; the default is 95% CI.

{pmore2}
The grid points are {it:#}_g equally spaced points between {it:#}_min and
{it:#}_max, where {it:#}_g is specified by the {cmd:ngrid()} option.

{phang2}
{opt ngrid(#_g)} specifies the number of grid points in the IQR estimator.
The default is {cmd:ngrid(30)}; that is, 30 grid points are used.

{pstd}
The following options apply only to the SEE estimator.

{phang2}
{cmd:initbwidth(}{it:#}_b [{cmd:, at(}{it:#}_q{cmd:)}]{cmd:)} specifies
initial bandwidth {it:#}_b to smooth the estimating equations for the
{it:#}_qth quantile estimation.  The default is the theoretical optimal
bandwidth that minimizes the mean squared errors of the estimating equations;
see {help ivqregress##kaplansun2017:Kaplan and Sun (2017)}.  This option is
repeatable as long as different quantiles {it:#}_q are given in each
specification.

{phang2}
{opt iterate(#)} specifies the maximum number of iterations to perform when
solving the estimating equation; the default is {cmd:iterate(100)}.

{phang2}
{cmd:nosearchbwidth} specifies to not search for a feasible bandwidth if the
initial bandwidth is not estimable; the default is to search for a feasible
bandwidth.

{phang2}
{opt tolerance(#)} specifies the tolerance used to determine whether
successive estimates of the solution have converged.  The default is
{cmd:tolerance(1e-9)}.

{phang2}
{opt ztolerance(#)} specifies the tolerance used to determine whether the
proposed solution to a zero-finding problem is sufficiently close to 0;
the default is {cmd:ztolerance(1e-9)}.

{dlgtab:SE/Robust}

{phang}
{cmd:vce(}[{it:vcetype}] [{cmd:,} {it:vceopts}]{cmd:)} specifies the type of
VCE to compute and the density estimation method to use in computing the VCE.

{phang2}
{it:vcetype} specifies the type of standard error reported, which includes
types that are robust to some kinds of misspecification ({cmd:robust}) and
that use bootstrap methods ({cmd:bootstrap}); see {manhelpi vce_option R}.

{phang2}
{it:vceopts} available with {it:vcetype} {cmd:robust} are the following:

{phang3}
{opt kernel(kernel)} specifies the kernel method to be used by the
nonparametric density estimator.  The available kernel functions are
{cmd:epanechnikov}, {cmd:epan2}, {cmd:biweight}, {cmd:cosine}, {cmd:gaussian},
{cmd:parzen}, {cmd:rectangle}, and {cmd:triangle}.  The default is
{cmd:epanechnikov}.  See {manhelp kdensity R} for the kernel function forms.

{phang3}
{cmd:bwidth(}{it:#}|{it:bwrule}{cmd:)} specifies the bandwidth to be used by
the nonparametric density estimator.  If specified as a number, it is used as
the bandwidth for the nonparametric density estimator. Otherwise, {it:bwrule}
specifies the method used to compute the bandwidth.  Available methods are
{cmd:silverman} for Silverman's rule of thumb, {cmd:hsheather} for the
Hall–Sheather bandwidth, and {cmd:bofinger} for the Bofinger bandwidth.

{pmore3}
See {manhelp kdensity R} for Silverman's rule of thumb.  See
{help ivqregress##koenker2005:Koenker} (2005, sec. 4.10) for a description of
the Hall–Sheather and Bofinger bandwidth formulas.

{dlgtab:Reporting}

{phang}
{opt level(#)}; see
{helpb estimation options##level():[R] Estimation options}.

INCLUDE help displayopts_list

{dlgtab:Optimization}

{phang}
{opt log} and {opt nolog} specify whether to display the log showing the
progress of the estimation.  By default, for the IQR estimator, one dot is
shown for each grid point; for the SEE estimator, one line is shown for each
bandwidth.  The iteration log is displayed by default unless you used
{cmd:set iterlog off} to suppress it; see {cmd:set iterlog} in
{manhelpi set_iter R:set iter}.

{phang}
{opt verbose} displays a verbose log showing the iterations of each
computation step.  For the IQR estimator, each line is shown for each grid
point.  For the SEE estimator, iteration logs are shown when solving the
estimating equations.

{pstd}
The following option is available with {cmd:ivqregress} but is not shown in
the dialog box:

{phang}
{cmd:coeflegend}; see
     {helpb estimation options##coeflegend:[R] Estimation options}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse assets2}{p_end}

{pstd}Use the IQR estimator to fit the median IVQR model{p_end}
{phang2}{cmd:. ivqregress iqr assets (i.p401k = i.e401k) income age}
    {cmd:familysize i.married i.ira i.pension i.ownhome educ}

{pstd}Use the SEE estimator to fit the median IVQR model{p_end}
{phang2}{cmd:. ivqregress smooth assets (i.p401k = i.e401k) income age}
    {cmd:familysize i.married i.ira i.pension i.ownhome educ}

{pstd}Use the IQR estimator to fit the IVQR model at multiple quantiles{p_end}
{phang2}{cmd:. ivqregress iqr assets (i.p401k = i.e401k) income age}
    {cmd:familysize i.married i.ira i.pension i.ownhome educ,}
    {cmd:quantile(10(10)90)}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:ivqregress iqr} and {cmd:ivqregress smooth} store the following in
{cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt:{cmd:e(N)}}number of observations{p_end}
{synopt:{cmd:e(q}{it:#}{cmd:)}}the quantiles requested{p_end}
{synopt:{cmd:e(n_q)}}number of quantiles requested{p_end}
{synopt:{cmd:e(bwidth_q}{it:#}{cmd:)}}bandwidth used in standard errors for {cmd:q_}{it:#}th quantile{p_end}
{synopt:{cmd:e(sm_init_bwidth_q}{it:#}{cmd:)}}initial bandwidth used in smoothing the indicator function in {cmd:q}{it:#}th quantile estimation ({cmd:smooth} only){p_end}
{synopt:{cmd:e(sm_bwidth_q}{it:#}{cmd:)}}bandwidth used in smoothing the indicator function in {cmd:q}{it:#}th quantile estimation ({cmd:smooth} only){p_end}
{synopt:{cmd:e(convcode)}}{cmd:0} if converged; otherwise, return code for why nonconvergence{p_end}
{synopt:{cmd:e(p)}}{it:p}-value for model test{p_end}
{synopt:{cmd:e(df_m)}}model degrees of freedom{p_end}
{synopt:{cmd:e(chi2)}}chi-squared{p_end}
{synopt:{cmd:e(rank)}}rank of {cmd:e(V)}{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt:{cmd:e(cmd)}}{cmd:ivqregress}{p_end}
{synopt:{cmd:e(cmdline)}}command as typed{p_end}
{synopt:{cmd:e(depvar)}}name of dependent variable{p_end}
{synopt:{cmd:e(inst)}}names of instrumental variables{p_end}
{synopt:{cmd:e(bwrule)}}method to compute the bandwidth in standard errors{p_end}
{synopt:{cmd:e(kernel)}}kernel function{p_end}
{synopt:{cmd:e(title)}}title in estimation output{p_end}
{synopt:{cmd:e(vce)}}{it:vcetype} specified in {cmd:vce()}{p_end}
{synopt:{cmd:e(vcetype)}}title used to label Std. err.{p_end}
{synopt:{cmd:e(estimator)}}{cmd:iqr} or {cmd:smooth}{p_end}
{synopt:{cmd:e(exogr)}}exogenous regressors{p_end}
{synopt:{cmd:e(endog)}}endogenous regressors{p_end}
{synopt:{cmd:e(properties)}}{cmd:b V}{p_end}
{synopt:{cmd:e(estat_cmd)}}program used to implement {cmd:estat}{p_end}
{synopt:{cmd:e(predict)}}program used to implement {cmd:predict}{p_end}
{synopt:{cmd:e(marginsok)}}predictions allowed by {cmd:margins}{p_end}
{synopt:{cmd:e(marginsnotok)}}predictions disallowed by {cmd:margins}{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt:{cmd:e(b)}}coefficient vector{p_end}
{synopt:{cmd:e(V)}}variance–covariance matrix of the estimators{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt:{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}

INCLUDE help rtable


{marker references}{...}
{title:References}

{marker amemiya1982}{...}
{phang}
Amemiya, T. 1982. Two stage least absolute deviations estimators.
{it:Econometrica} 50: 689–711.
{browse "https://doi.org/10.2307/1912608"}.

{marker chernozhukovhansen2006}{...}
{phang}
Chernozhukov, V., and C. Hansen. 2006. Instrumental quantile regression
inference for structural and treatment effect models.
{it:Journal of Econometrics} 132: 491–525.
{browse "https://doi.org/10.1016/j.jeconom.2005.02.009"}.

{marker kaplansun2017}{...}
{phang}
Kaplan, D. M., and Y. Sun. 2017. Smoothed estimating equations for instrumental variables quantile regression.
{it:Econometric Theory} 33: 105–157.
{browse "https://doi.org/10.1017/S0266466615000407"}.

{marker koenker2005}{...}
{phang}
Koenker, R. 2005. Quantile Regression. New York: Cambridge University Press.
{p_end}
