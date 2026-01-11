{smcl}
{* *! version 1.0.0  08apr2021}{...}
{vieweralsosee "[BAYES] bayes: dsge postestimation" "mansection BAYES bayesdsgepostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: dsge" "help bayes dsge"}{...}
{vieweralsosee "[BAYES] bayes: dsgenl" "help bayes dsgenl"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian_postestimation"}{...}
{vieweralsosee "[BAYES] Glossary" "help bayes_glossary"}{...}
{viewerjumpto "Postestimation commands" "bayes_dsge_postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayes_dsge_postestimation##linkspdf"}{...}
{viewerjumpto "Examples" "bayes_dsge_postestimation##examples"}{...}
{p2colset 1 39 41 2}{...}
{p2col:{bf:[BAYES] bayes: dsge postestimation} {hline 2}}Postestimation tools
for bayes: dsge and bayes: dsgenl{p_end}
{p2col:}({mansection BAYES bayesdsgepostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following Bayesian postestimation commands are of special interest after 
{cmd:bayes: dsge} and {cmd:bayes: dsgenl}:

{synoptset 20}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb bayesirf}}Bayesian impulse-response functions{p_end}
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
{synopt :{helpb bayesstats summary}}Bayesian summary statistics for model parameters and their functions{p_end}
{synopt :{helpb bayesstats ic}}Bayesian information criteria and Bayes factors{p_end}
{synopt :{helpb bayestest model}}hypothesis testing using model posterior probabilities{p_end}
{synopt :{helpb bayestest interval}}interval hypothesis testing{p_end}
{p2coldent :* {bf:{help estimates}}}cataloging estimation results{p_end}
{synoptline}
{p 4 6 2}
* {cmd:estimates table} and {cmd:estimates stats} are not appropriate with
{cmd:bayes: var} estimation results.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesdsgepostestimationRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup for Bayesian linear DSGE model{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1)) saving(bdsgemcmc): dsge}
      {cmd:(y=z) (F.z = {rho}*z, state)}

{pstd}Obtain an estimate of 1/rho{p_end}
{phang2}{cmd:. bayesstats summary (1/{rho})}

{pstd}Graph an IRF{p_end}
{phang2}{cmd:. bayesirf set dsgeirf.irf}{p_end}
{phang2}{cmd:. bayesirf create model1}{p_end}
{phang2}{cmd:. bayesirf graph irf, impulse(z) response(y)}{p_end}

    {hline}
{pstd}Setup for Bayesian nonlinear DSGE model{p_end}
{phang2}{cmd:. webuse usmacro2}{p_end}
{phang2}{cmd:. bayes, prior({rho}, uniform(0,1)) prior({alpha}, beta(6,14))}
    {cmd:saving(bdsgenlmcmc): dsgenl (y=z^({alpha})) (ln(f.z)={rho}*ln(z)),}
    {cmd:exostate(z) observed(y)}

{pstd}Obtain an estimate of 1/alpha{p_end}
{phang2}{cmd:. bayesstats summary (1/{alpha})}

{pstd}Graph an IRF{p_end}
{phang2}{cmd:. bayesirf set dsgeirf.irf, replace}{p_end}
{phang2}{cmd:. bayesirf create model1}{p_end}
{phang2}{cmd:. bayesirf graph irf, impulse(z) response(y)}{p_end}

    {hline}
