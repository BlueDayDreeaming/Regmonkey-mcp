{smcl}
{* *! version 1.0.0  13apr2023}{...}
{viewerdialog bmacoefsample "dialog bmacoefsample"}{...}
{vieweralsosee "[BMA] bmacoefsample" "mansection BMA bmacoefsample"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] Bayesian postestimation" "help bayesian postestimation"}{...}
{viewerjumpto "Syntax" "bmacoefsample##syntax"}{...}
{viewerjumpto "Menu" "bmacoefsample##menu"}{...}
{viewerjumpto "Description" "bmacoefsample##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmacoefsample##linkspdf"}{...}
{viewerjumpto "Options" "bmacoefsample##options"}{...}
{viewerjumpto "Examples" "bmacoefsample##examples"}{...}
{viewerjumpto "Stored results" "bmacoefsample##results"}{...}
{p2colset 1 24 26 2}{...}
{p2col:{bf:[BMA] bmacoefsample} {hline 2}}Posterior samples of regression
coefficients{p_end}
{p2col:}({mansection BMA bmacoefsample:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{marker coefsim_cmd}{...}
{p 8 16 2}
{cmd:bmacoefsample}
[{cmd:,} {help bmacoefsample##coefsimopts:{it:coefsimopts}}]

{marker coefsimopts}{...}
{synoptset 30 tabbed}{...}
{synopthdr:coefsimopts}
{synoptline}
{syntab:Simulation}
{synopt :{opt mcmcs:ize(#)}}Markov chain Monte Carlo (MCMC) sample size; default is {cmd:mcmcsize(10000)} or as specified with {cmd:bmaregress}{p_end}
{synopt :{opt rseed(#)}}random-number seed{p_end}

{syntab:Reporting}
{synopt :{opt sav:ing}{cmd:(}{it:{help filename}}[{cmd:, replace}]{cmd:)}}save simulation results to {it:filename}{cmd:.dta}{p_end}
{synopt :[{cmd:no}]{cmd:dots}}suppress or display dots every 1,000 iterations and iteration numbers every 5,000 iterations; default is {cmd:dots}{p_end}
{synopt :{cmd:dots(}{it:#}[{cmd:,} {opt every(#)}]{cmd:)}}display dots as simulation is performed{p_end}

{synopt :{opt sim:ulate}}simulate new results instead of saving existing ones{p_end}
{synoptline}
{p 4 6 2}
{cmd:simulate} does not appear in the dialog box.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Posterior samples of coefficients}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmacoefsample} simulates regression coefficients and other model
parameters from their posterior distributions after {helpb bmaregress}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmacoefsampleQuickstart:Quick start}

        {mansection BMA bmacoefsampleRemarksandexamples:Remarks and examples}

        {mansection BMA bmacoefsampleMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Simulation}

{phang}
{opt mcmcsize(#)} specifies the target MCMC sample size.  The default is
{cmd:mcmcsize(10000)} or as specified in {cmd:bmaregress}'s {cmd:mcmcsize()}
option.

{phang}
{opt rseed(#)} sets the random-number seed.  This option can be used to
reproduce results.  Option {opt rseed(#)} is equivalent to typing
{cmd:set seed} {it:#} prior to calling the {cmd:bmacoefsample} command; see
{manhelp set_seed R:set seed}.

{dlgtab:Reporting}

{marker savespec}{...}
{phang}
{cmd:saving(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves simulation
results in {it:filename}{cmd:.dta}.  The {cmd:replace} option specifies to
overwrite {it:filename}{cmd:.dta} if it exists.  If the {cmd:saving()} option
is not specified, {cmd:bmacoefsample} saves simulation results in a temporary
file for later access.  This temporary file will be overwritten every time
{cmd:bmacoefsample} or {cmd:bmaregress} is run and will be erased if the
current estimation results are cleared.  The simulation dataset has the same
structure as described in option {cmd:saving()} of {manhelp bayesmh BAYES}.
The simulation results include posterior samples of regression coefficients,
the intercept, and the error variance.

{pmore}
If you first run {cmd:bmacoefsample} without option {cmd:saving()}, you can
rerun it with this option later to save the current simulation results in a
file without having to redo a potentially time-consuming simulation.  If, for
some reason, you need to simulate a new sample in this case, you should
specify option {cmd:simulate} in addition to {cmd:saving()}.

{phang}
{cmd:dots}, {cmd:nodots}, 
{opt dots(#)}, and {cmd:dots(}{it:#}{cmd:,} {cmd:every(}{it:#}{cmd:))} specify
to display or suppress dots during simulation.  {cmd:dots}, the default,
displays dots every 1,000 iterations and iteration numbers every 5,000
iterations; it is a synonym for {cmd:dots(1000, every(5000))}.  {opt dots(#)}
displays a dot every {it:#} iterations.  If
{cmd:dots(}...{cmd:,} {opt every(#)}{cmd:)} is specified, then an iteration
number is displayed every {it:#}th iteration instead of a dot.  {cmd:dots(,}
{opt every(#)}{cmd:)} is equivalent to {cmd:dots(1,} {opt every(#)}{cmd:)}.

{pstd}
The following option is available with {cmd:bmacoefsample} but is not
shown in the dialog box:

{phang}
{opt simulate} is used with option {opt saving()} to simulate a new set of
results and save them in a file instead of saving the previously simulated
results.  This option is implied with {opt bmacoefsample} in all but one
case -- when option {opt saving()} is used and simulation results from a
previous run of {opt bmacoefsample} have not been saved in a file already.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}

{pstd}Perform a BMA linear regression and save BMA simulation results in a 
dataset{p_end}
{phang2}{cmd:. bmaregress rating complaints-advance, saving(bmareg)}{p_end}

{pstd}Simulate regression coefficients and other model parameters from their 
posterior distributions{p_end}
{phang2}{cmd:. bmacoefsample}{p_end}

{pstd}Report posterior summaries for all regression coefficients and 
the intercept{p_end}
{phang2}{cmd:. bayesstats summary {rating:}}{p_end}

{pstd}Save previously simulated MCMC sample of model parameters in 
{cmd:bmacoefmcmc.dta}{p_end}
{phang2}{cmd:. bmacoefsample, saving(bmacoefmcmc)}{p_end}

{pstd}Use {cmd:bmapredict} to compute the 90% lower and upper credible 
intervals using the simulation results saved in {cmd:bmacoefmcmc.dta} and save
them in new variables {cmd:bma_l} and {cmd:bma_u}{p_end}
{phang2}{cmd:. bmapredict bma_l bma_u, cri clevel(90)}{p_end}

{pstd}Generate a smaller MCMC model parameter sample and resave it in 
{cmd:bmacoefmcmc.dta}, and specify a random-number seed{p_end}
{phang2}{cmd:. bmacoefsample, rseed(1234) mcmcsize(5000) saving(bmacoefmcmc, replace)}{p_end}


{marker results}{...}
{title:Stored results}

{pstd}
In addition to the estimation results stored by {cmd:bmaregress},
{cmd:bmacoefsample} stores the following in {cmd:e()}:

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(mcmcsize2)}}MCMC sample size{p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmd2)}}{cmd:bmacoefsample}{p_end}
{synopt :{cmd:e(filename)}}name of the file with simulation results{p_end}
{synopt :{cmd:e(parnames)}}names of model parameters{p_end}
{synopt :{cmd:e(postvars)}}variable names corresponding to model parameters in {cmd:e(parnames)}{p_end}
{synopt :{cmd:e(scparams)}}scalar model parameters{p_end}
{synopt :{cmd:e(pareqmap)}}model parameters in display order{p_end}
{synopt :{cmd:e(rngstate2)}}random-number state at the time of simulation{p_end}
{p2colreset}{...}
