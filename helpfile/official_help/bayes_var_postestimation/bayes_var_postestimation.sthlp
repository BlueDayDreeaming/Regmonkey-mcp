{smcl}
{* *! version 1.0.0  08apr2021}{...}
{vieweralsosee "[BAYES] bayes: var postestimation" "mansection BAYES bayesvarpostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: var" "help bayes var"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[TS] var postestimation" "help var_postestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Postestimation commands" "bayes_var_postestimation##description"}{...}
{viewerjumpto "Examples" "bayes_var_postestimation##examples"}{...}
{p2colset 1 38 40 2}{...}
{p2col:{bf:[BAYES] bayes: var postestimation} {hline 2}}Postestimation tools
for bayes: var{p_end}
{p2col:}({mansection BAYES bayesvarpostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following Bayesian postestimation commands are of special interest after 
{cmd:bayes: var}:

{synoptset 20}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb bayesfcast}}Bayesian dynamic forecasts{p_end}
{synopt :{helpb bayesirf}}Bayesian impulse-response functions{p_end}
{synopt :{helpb bayesvarstable}}check stability condition of estimates{p_end}
{synoptline}

{pstd}
The following standard Bayesian postestimation commands are also available:

{synoptset 20 tabbed}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb bayesgraph}}graphical summaries and convergence
diagnostics{p_end}
{synopt :{helpb bayesstats grubin}}Gelman-Rubin convergence diagnostics{p_end}
{synopt :{helpb bayesstats ess}}effective sample sizes and related statistics{p_end}
{synopt :{helpb bayesstats ppvalues}}Bayesian predictive {it:p}-values{p_end}
{synopt :{helpb bayesstats summary}}Bayesian summary statistics for model parameters and their functions{p_end}
{synopt :{helpb bayesstats ic}}Bayesian information criteria and Bayes factors{p_end}
{synopt :{helpb bayestest model}}hypothesis testing using model posterior probabilities{p_end}
{synopt :{helpb bayestest interval}}interval hypothesis testing{p_end}
{synopt :{helpb bayespredict}}Bayesian predictions{p_end}
{p2coldent :* {bf:{help estimates}}}cataloging estimation results{p_end}
{synoptline}
{p 4 6 2}
* {cmd:estimates table} and {cmd:estimates stats} are not appropriate with
{cmd:bayes: var} estimation results.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}
    
{pstd}Fit a Bayesian vector autoregressive model and save MCMC results to
{cmd:bvarmcmc.dta}{p_end}
{phang2}{cmd:. bayes, saving(bvarmcmc): var dln_inv dln_inc dln_consump}

{pstd}Check stability{p_end}
{phang2}{cmd:. bayesvarstable}

{pstd}Estimate IRFs and FEVDs and save under {cmd:order1} in
{cmd:myirf1.irf}{p_end}
{phang2}{cmd:. bayesirf create order1, set(myirf1)}

{pstd}Graph the orthogonalized impulse-response function, using {cmd:dln_inc} as the
impulse variable and {cmd:dln_consump} as the response variable{p_end}
{phang2}{cmd:. bayesirf graph oirf, impulse(dln_inc) response(dln_consump)}

{pstd}Compute forecasts for next 4 periods{p_end}
{phang2}{cmd:. bayesfcast compute f_, step(4)}

{pstd}Graph forecasts just made{p_end}
{phang2}{cmd:. bayesfcast graph f_dln_inv f_dln_inc f_dln_consump}
{p_end}
