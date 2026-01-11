{smcl}
{* *! version 1.0.0  14apr2023}{...}
{viewerjumpto "Description" "u_estimation##description"}{...}
{viewerjumpto "Contents" "u_estimation##contents"}{...}
{title:Title}

{p 4 13 2}
{findalias frestadv}


{marker description}{...}
{title:Description}

{pstd}
For an alphabetical list of Stata's estimation commands, see 
{help estcom_alpha:Quick reference for estimation commands}. 


{pstd}
In addition to the estimation commands mentioned below, there are also
estimation prefixes that modify the calculation:

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb bayes:bayes:}}fit a Bayesian regression model{p_end}
{synopt :{helpb fmm:fmm:}}fit a finite mixture model{p_end}
{synopt :{helpb mi estimate:mi estimate:}}fit model on multiply imputed data
and adjust results for multiple imputation{p_end}
{synopt :{helpb svy:svy:}}fit models on complex survey data and adjust results
for survey sampling{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
This overview does not include the many Stata community-contributed estimation
commands.  Type {cmd:search estimation commands} for a list that includes these
community-contributed commands. 


{marker contents}{...}
{title:Contents}

{pstd}
{help u_estimation##means:Means, proportions, and related statistics}{break}
{help u_estimation##continuous:Continuous outcomes}{break}
{help u_estimation##binary:Binary outcomes}{break}
{help u_estimation##fractional:Fractional outcomes}{break}
{help u_estimation##ordinal:Ordinal outcomes}{break}
{help u_estimation##categorical:Categorical outcomes}{break}
{help u_estimation##count:Count outcomes}{break}
{help u_estimation##glm:Generalized linear models}{break}
{help u_estimation##choice:Choice models}{break}
{help u_estimation##exactest:Exact estimators}{break}
{help u_estimation##endocovariates:Models with endogenous covariates}{break}
{help u_estimation##endosample:Models with endogenous sample selection}{break}
{help u_estimation##timeseries:Time-series models}{break}
{help u_estimation##paneldata:Panel-data models}{break}
{help u_estimation##mme:Multilevel mixed-effects models}{break}
{help u_estimation##survival:Survival analysis models}{break}
{help u_estimation##metaanalysis:Meta-analysis}{break}
{help u_estimation##spatial:Spatial autoregressive models}{break}
{help u_estimation##causal:Causal inference}{break}
{help u_estimation##pharmacokinetic:Pharmacokinetic data}{break}
{help u_estimation##multivariate:Multivariate analysis}{break}
{help u_estimation##ml:Maximum likelihood estimation}{break}
{help u_estimation##gmm:Generalized method of moments (GMM)}{break}
{help u_estimation##sem:Structural equation modeling (SEM)}{break}
{help u_estimation##latent:Latent class models}{break}
{help u_estimation##fmm:Finite mixture models (FMMs)}{break}
{help u_estimation##irt:Item response theory (IRT)}{break}
{help u_estimation##dsge:Dynamic stochastic general equilibrium (DSGE) models}{break}
{help u_estimation##lasso:LASSO}{break}
{help u_estimation##survey:Survey data}{break}
{help u_estimation##mi:Multiple imputation}{break}
{help u_estimation##power:Power, precision, and sample-size analysis}{break}
{help u_estimation##adapt:Group sequential designs}{break}
{help u_estimation##bayes:Bayesian analysis}{break}
{help u_estimation##bma:Bayesian model averaging}


{marker means}{...}
{title:Means, proportions, and related statistics}

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb mean}}Estimate means{p_end}
{p2coldent: {helpb proportion}}Estimate proportions{p_end}
{p2coldent: {helpb ratio}}Estimate ratios{p_end}
{p2coldent: {helpb total}}Estimate totals{p_end}
{p2coldent: {helpb pwmean}}Pairwise comparisons of means{p_end}
{synoptline}
{p2colreset}{...}


{marker continuous}{...}
{title:Continuous outcomes}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:ANOVA and ANCOVA}
{synopt :{helpb anova}}Analysis of variance and covariance{p_end}
{p2coldent:* {helpb oneway}}One-way ANOVA{p_end}
{p2coldent:* {helpb loneway}}Large one-way ANOVA{p_end}
{synopt :{helpb manova}}Multivariate analysis of variance and covariance{p_end}

{syntab:Linear regression}
{synopt :{helpb regress}}Linear regression{p_end}
{synopt :{helpb areg}}Linear regression with a large dummy-variable set{p_end}
{synopt :{helpb wildbootstrap}}Wild cluster bootstrap inference{p_end}
{synopt :{helpb cnsreg}}Constrained linear regression{p_end}
{synopt :{helpb eivreg}}Errors-in-variables regression{p_end}
{synopt :{helpb rreg}}Robust regression models{p_end}

{syntab:Regression with heteroskedastic errors}
{synopt :{helpb hetregress}}Heteroskedastic linear regression{p_end}
{synopt :{helpb vwls}}Variance-weighted least squares{p_end}
{synopt :{helpb qreg}}Quantile regression{p_end}
{synopt :{helpb bsqreg}}Bootstrapped quantile regression{p_end}
{synopt :{helpb sqreg}}Simultaneous-quantile regression{p_end}
{synopt :{helpb iqreg}}Interquantile range regression{p_end}

{syntab:Estimation with correlated errors}
{synopt :{helpb regress:regress, vce(robust)}}Linear regression with correct SEs{p_end}
{synopt :{helpb xtreg}}Fixed-, between-, and random-effects and population-averaged linear models{p_end}
{synopt :{helpb xtgls}}Fit panel-data models by using GLS{p_end}
{synopt :{helpb mixed}}Multilevel mixed-effects linear regression{p_end}

{syntab:Estimation with censored or truncated outcomes}
{synopt :{helpb tobit}}Tobit regression{p_end}
{synopt :{helpb intreg}}Interval regression{p_end}
{synopt :{helpb truncreg}}Truncated regression{p_end}
{synopt :{helpb churdle}}Cragg hurdle regression{p_end}

{syntab:Multiple-equation models}
{synopt :{helpb sureg}}Zellner's seemingly unrelated regression{p_end}
{synopt :{helpb mvreg}}Multivariate regression{p_end}
{synopt :{helpb nlsur}}System of nonlinear equations{p_end}
{synopt :{helpb demandsys}}Estimation of flexible demand systems{p_end}

{syntab:Stochastic frontier models}
{synopt :{helpb frontier}}Stochastic production or cost frontier models{p_end}
{synopt :{helpb xtfrontier}}Stochastic frontier models for panel data{p_end}

{syntab:Nonlinear regression}
{synopt :{helpb nl}}Nonlinear least-squares estimation{p_end}
{synopt :{helpb boxcox}}Box-Cox regression models{p_end}
{synopt :{helpb menl}}Nonlinear mixed-effects regression{p_end}

{syntab:Nonparametric regression}
{synopt :{helpb npregress kernel}}Nonparametric kernel regression{p_end}
{synopt :{helpb npregress series}}Nonparametric series regression{p_end}
{synoptline}
{p 4 6 2}
* {cmd:oneway} and {cmd:loneway} do not share all features of estimation commands
described in {findalias frestimate}.{p_end}
{p2colreset}{...}


{marker binary}{...}
{title:Binary outcomes}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Logistic, probit, and complementary log-log regression}
{synopt :{helpb probit}}Probit regression{p_end}
{synopt :{helpb logit}}Logistic regression, reporting coefficients{p_end}
{synopt :{helpb logistic}}Logistic regression, reporting odds ratios{p_end}
{synopt :{helpb exlogistic}}Exact logistic regression{p_end}
{synopt :{helpb cloglog}}Complementary log-log regression{p_end}
{synopt :{helpb binreg}}Generalized linear models: Extensions to the binomial family{p_end}
{p2coldent:* {helpb reri}}Relative excess risk due to interaction{p_end}
{synopt :{helpb scobit}}Skewed logistic regression{p_end}
{synopt :{helpb hetprobit}}Heteroskedastic probit regression{p_end}
{synopt :{helpb biprobit}}Bivariate probit regression{p_end}

{syntab:Conditional logistic regression}
{synopt :{helpb clogit}}Conditional (fixed-effects) logistic regression{p_end}
 
{syntab:ROC analysis}
{synopt :{helpb rocfit}}Parametric ROC models{p_end}
{synopt :{helpb rocreg}}Parametric and nonparametric ROC regression{p_end}
{p2coldent:* {helpb roctab}}Nonparametric estimation of ROC curve{p_end}
{p2coldent:* {helpb roccomp}}Tests of equality of ROC areas{p_end}
{p2coldent:* {helpb rocgold}}Tests of equality of ROC areas against gold standard{p_end}
{synoptline}
{p 4 6 2}
* {cmd:reri}, {cmd:roctab}, {cmd:roccomp}, and {cmd:rocgold} do not share all features of
estimation commands described in {findalias frestimate}.{p_end}
{p2colreset}{...} 


{marker fractional}{...}
{title:Fractional outcomes}

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb betareg}}Beta regression{p_end}
{p2coldent: {helpb fracreg}}Fractional response regression{p_end}
{synoptline}
{p2colreset}{...}


{marker ordinal}{...}
{title:Ordinal outcomes}

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb oprobit}}Ordered probit regression{p_end}
{p2coldent: {helpb ologit}}Ordered logistic regression{p_end}
{p2coldent: {helpb hetoprobit}}Heteroskedastic ordered probit regression{p_end}
{p2coldent: {helpb zioprobit}}Zero-inflated ordered probit regression{p_end}
{p2coldent: {helpb ziologit}}Zero-inflated ordered logit regression{p_end}
{p2coldent: {helpb cmrologit}}Rank-ordered logit choice model{p_end}
{p2coldent: {helpb cmroprobit}}Rank-ordered probit choice model{p_end}
{synoptline}
{p2colreset}{...}


{marker categorical}{...}
{title:Categorical outcomes}

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb mlogit}}Multinomial logistic regression{p_end}
{p2coldent: {helpb mprobit}}Multinomial probit regression{p_end}
{p2coldent: {helpb slogit}}Stereotype logistic regression{p_end}
{p2coldent: {helpb cmclogit}}Conditional logit (McFadden's) choice model{p_end}
{p2coldent: {helpb nlogit}}Nested logit model{p_end}
{p2coldent: {helpb cmmprobit}}Multinomial probit choice model{p_end}
{p2coldent: {helpb cmmixlogit}}Mixed logit choice model{p_end}
{synoptline}
{p2colreset}{...}


{marker count}{...}
{title:Count outcomes}

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb poisson}}Poisson regression{p_end}
{p2coldent: {helpb expoisson}}Exact Poisson regression{p_end}
{p2coldent: {helpb nbreg}}Negative binomial regression{p_end}
{p2coldent: {helpb gnbreg}}Generalized negative binomial regression{p_end}
{p2coldent: {helpb cpoisson}}Censored Poisson regression{p_end}
{p2coldent: {helpb tpoisson}}Truncated Poisson regression{p_end}
{p2coldent: {helpb tnbreg}}Truncated negative binomial regression{p_end}
{p2coldent: {helpb zip}}Zero-inflated Poisson regression{p_end}
{p2coldent: {helpb zinb}}Zero-inflated negative binomial regression{p_end}
{synoptline}
{p2colreset}{...}


{marker glm}{...}
{title:Generalized linear models}

{synoptset 25}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb glm}}Generalized linear models{p_end}
{synoptline}
{p2colreset}{...}


{marker choice}{...}
{title:Choice models}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Models for discrete choice}
{synopt :{helpb cmclogit}}Conditional logit (McFadden's) choice model{p_end}
{synopt :{helpb cmmixlogit}}Mixed logit choice model{p_end}
{synopt :{helpb cmxtmixlogit}}Panel-data mixed logit choice model{p_end}
{synopt :{helpb cmmprobit}}Multinomial probit choice model{p_end}
{synopt :{helpb nlogit}}Nested logit model{p_end}

{syntab:Models for rank-ordered alternatives}
{synopt :{helpb cmrologit}}Rank-ordered logit choice model{p_end}
{synopt :{helpb cmroprobit}}Rank-ordered probit choice model{p_end}
{synoptline}
{p2colreset}{...}


{marker exactest}{...}
{title:Exact estimators}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb exlogistic}}Exact logistic regression{p_end}
{p2coldent: {helpb expoisson}}Exact Poisson regression{p_end}
{synoptline}
{p2colreset}{...}


{marker endocovariates}{...}
{title:Models with endogenous covariates}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb ivregress}}Single-equation instrumental-variables estimation{p_end}
{p2coldent: {helpb ivprobit}}Probit model with continuous endogenous covariate{p_end}
{p2coldent: {helpb ivfprobit}}Fractional probit model with continuous endogenous covariates{p_end}
{p2coldent: {helpb ivtobit}}Tobit model with continuous endogenous covariates{p_end}
{p2coldent: {helpb ivpoisson}}Poisson model with continuous endogenous covariates{p_end}
{p2coldent: {helpb ivqregress}}Instrumental-variables quantile regression{p_end}
{p2coldent: {helpb gmm}}Generalized method of moments estimation{p_end}
{p2coldent: {helpb eregress}}Extended linear regression{p_end}
{p2coldent: {helpb eintreg}}Extended interval regression{p_end}
{p2coldent: {helpb eoprobit}}Extended ordered probit regression{p_end}
{p2coldent: {helpb reg3}}Three-stage estimation for systems of simultaneous equations{p_end}
{p2coldent: {helpb sem}}Structural equation model estimation command{p_end}
{p2coldent: {helpb gsem}}Generalized structural equation model estimation command{p_end}
{synoptline}
{p2colreset}{...}


{marker endosample}{...}
{title:Models with endogenous sample selection}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb heckman}}Heckman selection model{p_end}
{p2coldent: {helpb heckprobit}}Probit model with sample selection{p_end}
{p2coldent: {helpb heckoprobit}}Ordered probit model with sample selection{p_end}
{p2coldent: {helpb heckpoisson}}Poisson regression with endogenous sample selection{p_end}
{p2coldent: {helpb eregress}}Extended linear regression{p_end}
{p2coldent: {helpb eintreg}}Extended interval regression{p_end}
{p2coldent: {helpb eoprobit}}Extended ordered probit regression{p_end}
{synoptline}
{p2colreset}{...}


{marker timeseries}{...}
{title:Time-series models}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb arima}}ARIMA, ARMAX, and other dynamic regression models{p_end}
{synopt :{helpb arfima}}Autoregressive fractionally integrated moving-average models{p_end}
{synopt :{helpb ucm}}Unobserved-components model{p_end}
{p2coldent:* {helpb psdensity}}Parametric spectral density estimation after
{cmd:arima}, {cmd:arfima}, {cmd:ucm}{p_end}
{p2coldent:* {helpb tsfilter bk}}Baxter-King time-series filter{p_end}
{p2coldent:* {helpb tsfilter bw}}Butterworth time-series filter{p_end}
{p2coldent:* {helpb tsfilter cf}}Christiano-Fitzgerald time-series filter{p_end}
{p2coldent:* {helpb tsfilter hp}}Hodrick-Prescott time-series filter{p_end}
{synopt :{helpb prais}}Prais-Winsten and Cochrane-Orcutt regression{p_end}
{synopt :{helpb newey}}Regression with Newey-West standard errors{p_end}
{synopt :{helpb arch}}ARCH family of estimators{p_end}
{synopt :{helpb mgarch ccc}}Constant conditional correlation multivariate GARCH model{p_end}
{synopt :{helpb mgarch dcc}}Dynamic conditional correlation multivariate GARCH model{p_end}
{synopt :{helpb mgarch dvech}}Diagonal vech multivariate GARCH model{p_end}
{synopt :{helpb mgarch vcc}}Varying conditional correlation multivariate GARCH model{p_end}
{synopt :{helpb var}}Vector autoregressive models{p_end}
{synopt :{helpb svar}}Structural vector autoregressive models{p_end}
{synopt :{helpb varbasic}}Fit a simple VAR and graph IRFs and FEVDs{p_end}
{synopt :{helpb vec}}Vector error-correction models{p_end}
{synopt :{helpb lpirf}}Local-projection impulse-response functions{p_end}
{synopt :{helpb sspace}}State-space models{p_end}
{synopt :{helpb dfactor}}Dynamic-factor models{p_end}
{synopt :{helpb mswitch}}Markov-switching regression models{p_end}
{synopt :{helpb threshold}}Threshold regression{p_end}
{synoptline}
{p 4 6 2}
* {cmd:psdensity}, {cmd:tsfilter bk}, {cmd:tsfilter bw}, {cmd:tsfilter cf}, and
{cmd:tsfilter hp} do not share all features of estimation commands described in 
{findalias frestimate}.{p_end}
{p2colreset}{...}


{marker paneldata}{...}
{title:Panel-data models}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Continuous outcomes with panel data}
{synopt :{helpb xtreg}}Fixed-, between-, and and random-effects, and population-averaged linear models{p_end}
{synopt :{helpb wildbootstrap:wildbootstrap xtreg}}Within-regression estimator with wild cluster bootstrap inference{p_end}
{synopt :{helpb xtgee}}Fit population-averaged panel-data models by using GEE{p_end}
{synopt :{helpb xtfrontier}}Stochastic frontier models for panel data{p_end}
{synopt :{helpb xtheckman}}Random-effects regression with sample selection{p_end}
{synopt :{helpb xtivreg}}Instrumental variables and two-stage least squares for panel-data models{p_end}
{synopt :{helpb xteregress}}Extended random-effects linear regression{p_end}
{synopt :{helpb xtdidregress}}Fixed-effects difference-in-differences estimation{p_end}
{synopt :{helpb xthdidregress}}Heterogeneous difference in differences for panel data{p_end}
{synopt :{helpb xthtaylor}}Hausman-Taylor estimator for error-components models{p_end}
{synopt :{helpb xtgls}}Fit panel-data models by using GLS{p_end}
{synopt :{helpb xtpcse}}OLS or Prais-Winsten models with panel-corrected
standard errors{p_end}
{synopt :{helpb xtrc}}Random-coefficients models{p_end}
{synopt :{helpb mixed}}Multilevel mixed-effects linear regression{p_end}

{syntab:Censored outcomes with panel data}
{synopt :{helpb xttobit}}Random-effects tobit models{p_end}
{synopt :{helpb xtintreg}}Random-effects interval-data regression models{p_end}
{synopt :{helpb xteintreg}}Extended random-effects interval regression{p_end}
{synopt :{helpb metobit}}Multilevel mixed-effects tobit regression{p_end}
{synopt :{helpb meintreg}}Multilevel mixed-effects interval regression{p_end}

{syntab:Discrete outcomes with panel data}
{synopt :{helpb xtprobit}}Random-effects and population-averaged probit models{p_end}
{synopt :{helpb xtlogit}}Fixed-effects, random-effects, and population-averaged probit models{p_end}
{synopt :{helpb xtcloglog}}Random-effects and population-averaged cloglog models{p_end}
{synopt :{helpb xteprobit}}Extended random-effects probit regression{p_end}
{synopt :{helpb xtologit}}Random-effects ordered logistic models{p_end}
{synopt :{helpb xtoprobit}}Random-effects ordered probit models{p_end}
{synopt :{helpb xteoprobit}}Extended random-effects ordered probit regression{p_end}
{synopt :{helpb xtmlogit}}Fixed-effects and random-effects multinomial logit models{p_end}
{synopt :{helpb xtpoisson}}Fixed-effects, random-effects, and population-averaged Poisson models{p_end}
{synopt :{helpb xtnbreg}}Fixed-effects, random-effects, and population-averaged negative binomial models{p_end}
{synopt :{helpb xtgee}}Fit population-averaged panel-data models by using GEE{p_end}
{synopt :{helpb meprobit}}Multilevel mixed-effects probit regression{p_end}
{synopt :{helpb melogit}}Multilevel mixed-effects logistic regression{p_end}
{synopt :{helpb mecloglog}}Multilevel mixed-effects complementary log-log regression{p_end}
{synopt :{helpb meologit}}Multilevel mixed-effects ordered logistic regression{p_end}
{synopt :{helpb meoprobit}}Multilevel mixed-effects ordered probit regression{p_end}
{synopt :{helpb mepoisson}}Multilevel mixed-effects Poisson regression{p_end}
{synopt :{helpb menbreg}}Multilevel mixed-effects negative binomial regression{p_end}
{synopt :{helpb meglm}}Multilevel mixed-effects generalized linear model{p_end}

{syntab:Generalized linear models with panel data}
{synopt :{helpb xtgee}}Fit population-averaged panel-data models by using GEE{p_end}
{synopt :{helpb meglm}}Multilevel mixed-effects generalized linear models{p_end}

{syntab:Survival models with panel data}
{synopt :{helpb xtstreg}}Random-effects parametric survival models{p_end}
{synopt :{helpb mestreg}}Multilevel mixed-effects parametric survival models{p_end}

{syntab:Dynamic and autoregressive panel-data models}
{synopt :{helpb xtregar}}Fixed- and random-effects linear models with an AR(1) disturbance{p_end}
{synopt :{helpb xtabond}}Arellano-Bond linear dynamic panel-data estimation{p_end}
{synopt :{helpb xtdpdsys}}Arellano-Bond/Blundell-Bond dynamic panel-data estimation{p_end}
{synopt :{helpb xtdpd}}Linear dynamic panel-data estimation{p_end}
{synoptline}
{p2colreset}{...}


{marker mme}{...}
{title:Multilevel mixed-effects models}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Continuous outcomes}
{synopt :{helpb mixed}}Multilevel mixed-effects linear regression{p_end}
{synopt :{helpb menl}}Multilevel mixed-effects nonlinear regression{p_end}

{syntab:Censored outcomes}
{synopt :{helpb metobit}}Multilevel mixed-effects tobit regression{p_end}
{synopt :{helpb meintreg}}Multilevel mixed-effects interval regression{p_end}

{syntab:Binary outcomes}
{synopt :{helpb meprobit}}Multilevel mixed-effects probit regression{p_end}
{synopt :{helpb melogit}}Multilevel mixed-effects logistic regression{p_end}
{synopt :{helpb mecloglog}}Multilevel mixed-effects complementary log-log regression{p_end}

{syntab:Ordered categorical}
{synopt :{helpb meoprobit}}Multilevel mixed-effects ordered probit regression{p_end}
{synopt :{helpb meologit}}Multilevel mixed-effects ordered logistic regression{p_end}

{syntab:Count}
{synopt :{helpb mepoisson}}Multilevel mixed-effects Poisson regression{p_end}
{synopt :{helpb menbreg}}Multilevel mixed-effects negative binomial regression{p_end}

{syntab:Survival-time}
{synopt :{helpb mestreg}}Multilevel mixed-effects parametric survival model{p_end}

{syntab:Generalized linear model}
{synopt :{helpb meglm}}Multilevel mixed-effects generalized linear models{p_end}
{synoptline}
{p2colreset}{...}


{marker survival}{...}
{title:Survival analysis models}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb stcox}}Cox proportional hazards model{p_end}
{p2coldent: {helpb stintcox}}Cox proportional hazards model for interval-censored survival-time data{p_end}
{p2coldent: {helpb streg}}Parametric survival models{p_end}
{p2coldent: {helpb stintreg}}Parametric models for interval-censored survival-time data{p_end}
{p2coldent: {helpb stcrreg}}Competing-risks regression{p_end}
{p2coldent: {helpb stteffects ra}}Survival-time regression adjustment{p_end}
{p2coldent: {helpb stteffects ipw}}Survival-time inverse-probability weighting{p_end}
{p2coldent: {helpb stteffects ipwra}}Survival-time inverse-probability weighted regression adjustment{p_end}
{p2coldent: {helpb stteffects wra}}Survival-time weighted regression adjustment{p_end}
{p2coldent: {helpb xtstreg}}Random-effects parametric survival models{p_end}
{p2coldent: {helpb mestreg}}Multilevel mixed-effects parametric survival models{p_end}
{synoptline}
{p2colreset}{...}


{marker metaanalysis}{...}
{title:Meta-analysis}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Summarize meta-analysis data}
{p2coldent:* {helpb meta summarize}}Summarize meta-analysis data{p_end}
{p2coldent:* {helpb meta forestplot}}Forest plots{p_end}

{syntab:Meta-regression}
{synopt :{helpb meta regress}}Meta-analysis regression{p_end}

{syntab:Multivariate meta-regression}
{synopt :{helpb meta mvregress}}Multivariate meta-regression{p_end}

{syntab:Multilevel meta-regression}
{synopt :{helpb meta meregress}}Multilevel mixed-effects
meta-regression{p_end}
{synopt :{helpb meta multilevel}}Multilevel random-intercepts meta-regression{p_end}
{synoptline}
{p 4 6 2}
* {cmd:meta summarize} and {cmd:meta forestplot} do not share all features of
estimation commands described in {findalias frestimate}.{p_end}
{p2colreset}{...}


{marker spatial}{...}
{title:Spatial autoregressive models}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb spregress}}Spatial autoregressive models{p_end}
{p2coldent: {helpb spivregress}}Spatial autoregressive models with endogenous covariates{p_end}
{p2coldent: {helpb spxtregress}}Spatial autoregressive models for panel data{p_end}
{synoptline}
{p2colreset}{...}


{marker causal}{...}
{title:Causal inference}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Exogenous treatment effects}
{synopt :{helpb teffects ra}}Regression adjustment{p_end}
{synopt :{helpb teffects ipw}}Inverse-probability weighting{p_end}
{synopt :{helpb teffects aipw}}Augmented inverse-probability weighting{p_end}
{synopt :{helpb teffects ipwra}}Inverse-probability-weighted regression adjustment{p_end}
{synopt :{helpb teffects nnmatch}}Nearest-neighbor matching{p_end}
{synopt :{helpb teffects psmatch}}Propensity-score matching{p_end}
{synopt :{helpb telasso}}Treatment-effects estimation using lasso{p_end}

{syntab:Survival treatment effects}
{synopt :{helpb stteffects ra}}Survival-time regression adjustment{p_end}
{synopt :{helpb stteffects ipw}}Survival-time inverse-probability weighting{p_end}
{synopt :{helpb stteffects ipwra}}Survival-time inverse-probability weighted regression adjustment{p_end}
{synopt :{helpb stteffects wra}}Survival-time weighted regression adjustment{p_end}

{syntab:Endogenous treatment effects}
{synopt :{helpb eteffects}}Endogenous treatment-effects estimation{p_end}
{synopt :{helpb etregress}}Linear regression with endogenous treatment effects{p_end}
{synopt :{helpb etpoisson}}Poisson regression with endogenous treatment effects{p_end}

{syntab:Causal mediation analysis}
{synopt :{helpb mediate}}Causal mediation analysis{p_end}

{syntab:Difference-in-differences (DID) estimation}
{synopt :{helpb didregress}}DID for repeated cross-sectional data{p_end}
{synopt :{helpb xtdidregress}}DID for panel data{p_end}
{synopt :{helpb hdidregress}}Heterogeneous DID for repeated cross-sectional
data{p_end}
{synopt :{helpb xthdidregress}}Heterogeneous DID for panel data{p_end}

{syntab:With sample selection, endogenous covariates, and random effects}
{synopt :{helpb eintreg}}Extended interval regression{p_end}
{synopt :{helpb eregress}}Extended linear regression{p_end}
{synopt :{helpb eprobit}}Extended probit regression{p_end}
{synopt :{helpb eoprobit}}Extended ordered probit regression{p_end}
{synoptline}
{p2colreset}{...}


{marker pharmacokinetic}{...}
{title:Pharmacokinetic data}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent:* {helpb pkexamine}}Calculate pharmacokinetic measures{p_end}
{p2coldent:* {helpb pksumm}}Summarize pharmacokinetic data{p_end}
{p2coldent:* {helpb pkcross}}Analyze crossover experiments{p_end}
{p2coldent:* {helpb pkequiv}}Perform bioequivalence tests{p_end}
{synopt :{helpb menl}}Fit pharmacokinetic models using nonlinear mixed-effects models{p_end}
{synoptline}
{p 4 6 2}
* {cmd:pkexamine}, {cmd:pksumm}, {cmd:pkcross}, and {cmd:pkequiv} do not share
all features of estimation commands described in {findalias frestimate}.{p_end}
{p2colreset}{...}


{marker multivariate}{...}
{title:Multivariate analysis}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Multivariate regression, MANOVA, and related techniques}
{synopt :{helpb mvreg}}Multivariate regression{p_end}
{synopt :{helpb manova}}Multivariate analysis of variance and covariance{p_end}
{synopt :{helpb canon}}Canonical correlations{p_end}

{syntab:Factor analysis and principal component analysis}
{synopt :{helpb pca}}Principal component analysis{p_end}
{synopt :{helpb pcamat}}Principal component analysis of a correlation or covariance matrix{p_end}
{synopt :{helpb factor}}Factor analysis{p_end}
{synopt :{helpb factormat}}Factor analysis of a correlation matrix{p_end}
{p2coldent:* {helpb tetrachoric}}Tetrachoric correlations for binary variables{p_end}

{syntab:Multidimensional scaling}
{synopt :{helpb mds}}Multidimensional scaling for two-way data{p_end}
{synopt :{helpb mdslong}}Multidimensional scaling of proximity data in long format{p_end}
{synopt :{helpb mdsmat}}Multidimensional scaling of proximity data in a matrix{p_end}
{p2coldent:* {helpb procrustes}}Procrustes analysis{p_end}

{syntab:Correspondence analysis}
{synopt :{helpb ca}}Simple correspondence analysis{p_end}
{synopt :{helpb camat}}Simple correspondence analysis of a matrix{p_end}
{synopt :{helpb mca}}Multiple and joint correspondence analysis{p_end}

{syntab:Multivariate tests}
{p2coldent:* {helpb mvtest means}}Multivariate tests of means{p_end}
{p2coldent:* {helpb mvtest covariances}}Multivariate tests of covariances{p_end}
{p2coldent:* {helpb mvtest correlations}}Multivariate tests of correlations{p_end}
{p2coldent:* {helpb mvtest normality}}Multivariate normality tests{p_end}

{syntab:Cluster analysis}
{p2coldent:* {helpb cluster kmeans:Partition clustering}}Kmeans and kmedians cluster analysis{p_end}
{p2coldent:* {helpb cluster linkage:Hierarchical clustering}}Hierarchical cluster with specified linkage method{p_end}

{syntab:Discriminant analysis}
{synopt :{helpb discrim knn}}kth-nearest-neighbor discriminant analysis{p_end}
{synopt :{helpb discrim lda}}Linear discriminant analysis{p_end}
{synopt :{helpb discrim logistic}}Logistic discriminant analysis{p_end}
{synopt :{helpb discrim qda}}Quadratic discriminant analysis{p_end}
{synopt :{helpb candisc}}Canonical linear discriminant analysis{p_end}
{synoptline}
{p 4 6 2}
* {cmd:tetrachoric}, {cmd:procrustes}, {cmd:mvtest means},
{cmd:mvtest covariances}, {cmd:mvtest correlations}, {cmd:mvtest normality},
{cmd:Partition clustering}, and {cmd:Hierarchical clustering} do not share
all features of estimation commands 
described in {findalias frestimate}.{p_end}


{marker ml}{...}
{title:Maximum likelihood estimation}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb mlexp}}Maximum likelihood estimation of user-specified
expressions{p_end}
{p2coldent: {helpb ml}}Maximum likelihood estimation{p_end}
{synoptline}
{p2colreset}{...}


{marker gmm}{...}
{title:Generalized method of moments (GMM)}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb gmm}}Generalized method of moments{p_end}
{synoptline}
{p2colreset}{...}


{marker sem}{...}
{title:Structural equation modeling (SEM)}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Standard linear}
{synopt :{helpb sem}}Structural equation model estimation{p_end}

{syntab:Generalized linear}
{synopt :{helpb gsem}}Generalized structural equation model estimation{p_end}
{synoptline}
{p2colreset}{...}


{marker latent}{...}
{title:Latent class models}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb gsem_lclass_options:gsem, lclass()}}Latent class models{p_end}
{synoptline}
{p2colreset}{...}


{marker fmm}{...}
{title:Finite mixture models (FMMs)}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb fmm:fmm:}}Prefix command for estimation of finite mixture models{p_end}
{synoptline}
{p2colreset}{...}


{marker irt}{...}
{title:Item response theory (IRT)}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Binary response}
{synopt :{helpb irt 1pl}}One-parameter logistic model{p_end}
{synopt :{helpb irt 2pl}}Two-parameter logistic model{p_end}
{synopt :{helpb irt 3pl}}Three-parameter logistic model{p_end}

{syntab:Categorical response}
{synopt :{helpb irt grm}}Graded response model{p_end}
{synopt :{helpb irt nrm}}Nominal response model{p_end}
{synopt :{helpb irt pcm}}Partial credit model{p_end}
{synopt :{helpb irt gpcm}}Generalized partial credit model{p_end}
{synopt :{helpb irt rsm}}Rating scale model{p_end}

{syntab:Combination response}
{synopt :{helpb irt hybrid}}Hybrid IRT model{p_end}
{synoptline}
{p2colreset}{...}


{marker dsge}{...}
{title:Dynamic stochastic general equilibrium (DSGE) models}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Linear DSGE}
{synopt :{helpb dsge}}Linear dynamic stochastic general equilibrium models{p_end}

{syntab:Nonlinear DSGE}
{synopt :{helpb dsgenl}}Nonlinear dynamic stochastic general equilibrium models{p_end}
{synoptline}
{p2colreset}{...}


{marker lasso}{...}
{title:LASSO}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:For prediction and model selection}
{synopt :{helpb lasso}}Lasso for prediction and model selection{p_end}
{synopt :{helpb elasticnet}}Elastic net for prediction and model selection{p_end}
{synopt :{helpb sqrtlasso}}Square-root lasso for prediction and model selection{p_end}

{syntab:Inferential lasso models}
{synopt :{helpb dsregress}}Double-selection lasso linear regression{p_end}
{synopt :{helpb dslogit}}Double-selection lasso logistic regression{p_end}
{synopt :{helpb dspoisson}}Double-selection lasso Poisson regression{p_end}
{synopt :{helpb poregress}}Partialing-out lasso linear regression{p_end}
{synopt :{helpb pologit}}Partialing-out lasso logistic regression{p_end}
{synopt :{helpb popoisson}}Partialing-out lasso Poisson regression{p_end}
{synopt :{helpb poivregress}}Partialing-out lasso instrumental-variables regression{p_end}
{synopt :{helpb xporegress}}Cross-fit partialing-out lasso linear regression{p_end}
{synopt :{helpb xpologit}}Cross-fit partialing-out lasso logistic regression{p_end}
{synopt :{helpb xpopoisson}}Cross-fit partialing-out lasso Poisson regression{p_end}
{synopt :{helpb xpoivregress}}Cross-fit partialing-out instrumental-variables regression{p_end}
{synopt :{helpb telasso}}Treatment-effects estimation using lasso{p_end}
{synoptline}
{p2colreset}{...}


{marker survey}{...}
{title:Survey data}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb svy:svy:}}Prefix command for estimation of complex survey data{p_end}
{synoptline}
{p2colreset}{...}


{marker mi}{...}
{title:Multiple imputation}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent: {helpb mi estimate:mi estimate:}}Prefix command for estimation using multiple imputations{p_end}
{synoptline}
{p2colreset}{...}


{marker power}{...}
{title:Power, precision, and sample-size analysis}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{syntab:Power and sample-size analysis}
{p2coldent:* {helpb power}}Power and sample-size analysis{p_end}
{p2coldent:* {helpb power table:power, table}}Tabular output from {cmd:power} command{p_end}
{p2coldent:* {helpb power graph:power, graph}}Graphical output from {cmd:power} command{p_end}

{syntab:Precision and sample-size analysis}
{p2coldent:* {helpb ciwidth}}Precision and sample-size analysis{p_end}
{p2coldent:* {helpb ciwidth table:ciwidth, table}}Tabular output from {cmd:ciwidth} command{p_end}
{p2coldent:* {helpb ciwidth graph:ciwidth, graph}}Graphical output from {cmd:ciwidth} command{p_end}
{synoptline}
{p 4 6 2}
* {cmd:power}, {cmd:power, table}, {cmd:power, graph}, {cmd:ciwidth},
{cmd:ciwidth, table}, and {cmd:ciwidth, graph} do not share all features of estimation commands 
described in {findalias frestimate}.{p_end}
{p2colreset}{...}


{marker adapt}{...}
{title:Group sequential designs}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent:* {helpb gsbounds}}Boundaries for group sequential trials{p_end}
{p2coldent:* {helpb gsdesign}}Study design for group sequential trials{p_end}
{synoptline}
{p 4 6 2}
* {cmd:gsbounds} and {cmd:gsdesign} do not share all features of estimation
commands described in {findalias frestimate}.{p_end}
{p2colreset}{...}


{marker bayes}{...}
{title:Bayesian analysis}

{synoptset 25 }{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent:* {helpb bayes:bayes:}}Prefix command for Bayesian regression{p_end}
{p2coldent:* {helpb bayesmh}}Bayesian regression using Metropolis-Hastings algorithm{p_end}
{synoptline}
{p 4 6 2}
* {cmd:bayes:} and {cmd:bayesmh} do not share all features of estimation
commands described in {findalias frestimate}.{p_end}
{p2colreset}{...}


{marker bma}{...}
{title:Bayesian model averaging}

{synoptset 25 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{p2coldent:* {helpb bmaregress}}Bayesian model averaging for linear
regression{p_end}
{synoptline}
{p 4 6 2}
* {cmd:bmaregress} does not share all features of estimation
commands described in {findalias frestimate}.{p_end}
{p2colreset}{...}
