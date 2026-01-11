{smcl}
{* *! version 1.0.0  15apr2023}{...}
{viewerdialog bmapredict "dialog bmapredict"}{...}
{vieweralsosee "[BMA] bmapredict" "mansection BMA bmapredict"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] bmaregress" "help bmaregress"}{...}
{vieweralsosee "[BMA] bmacoefsample" "help bmacoefsample"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayespredict" "help bayespredict"}{...}
{viewerjumpto "Syntax" "bmapredict##syntax"}{...}
{viewerjumpto "Menu" "bmapredict##menu"}{...}
{viewerjumpto "Description" "bmapredict##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmapredict##linkspdf"}{...}
{viewerjumpto "Options" "bmapredict##options"}{...}
{viewerjumpto "Examples" "bmapredict##examples"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[BMA] bmapredict} {hline 2}}Predictions after BMA regression{p_end}
{p2col:}({mansection BMA bmapredict:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Syntax is presented under the following headings:

{phang2}{help bmapredict##predanalytical:Compute analytical posterior predictive summaries (available only with fixed g)}{p_end}
{phang2}{help bmapredict##predmcmc:Compute MCMC-sample posterior predictive summaries (available after bmacoefsample)}{p_end}
{phang2}{help bmapredict##predsimulated:Compute predictions of simulated outcome (available after bmacoefsample)}{p_end}
{phang2}{help bmapredict##replicates:Generate a subset of MCMC replicates of simulated outcome (available after bmacoefsample)}{p_end}
{phang2}{help bmapredict##predlps:Compute log predictive-scores}{p_end}


{marker predanalytical}{...}
{phang}{ul:{bf:Compute analytical posterior predictive summaries (available only with fixed g)}}

{pstd}
Analytical posterior mean

{p 8 16 2}
{cmd:bmapredict}
{dtype}
{newvar}
{ifin}{cmd:,}
{cmd:mean} [{opt analyt:ic}]


{pstd}
Analytical posterior standard deviation

{p 8 16 2}
{cmd:bmapredict}
{dtype}
{newvar}
{ifin}{cmd:,}
{cmd:std} [{opt analyt:ic}]


{pstd}
Analytical posterior predictive means and standard deviations are available
after {cmd:bmaregress} only for models with a
{help bma_glossary##fixedg:fixed {it:g}}, in which case the {cmd:analytic}
option is implied.


{marker predmcmc}{...}
{phang}{ul:{bf:Compute MCMC-sample posterior predictive summaries (available after bmacoefsample)}}

{pstd}
Posterior mean of simulated outcome

{p 8 16 2}
{cmd:bmapredict}
{dtype}
{newvar}
{ifin}{cmd:,}
{cmd:mean} [{opt mcmcsamp:le} 
{help bmapredict##meanopts:{it:meanopts}}
{help bmapredict##simopts:{it:simopts}}]


{pstd}
Posterior median or posterior standard deviation of simulated outcome

{p 8 16 2}
{cmd:bmapredict}
{dtype}
{newvar}
{ifin}{cmd:,}
{cmd:median} {c |} {cmd:std}
[{opt mcmcsamp:le}
{help bmapredict##simopts:{it:simopts}}]


{pstd}
Credible intervals of simulated outcome

{marker bmapredictcri}{...}
{p 8 16 2}
{cmd:bmapredict}
{dtype}
{newvar}_{it:l} {newvar}_{it:u}
{ifin}{cmd:,}
{cmd:cri}
[{opt mcmcsamp:le}
{help bmapredict##criopts:{it:criopts}}
{help bmapredict##simopts:{it:simopts}}]

{phang}
MCMC-sample posterior predictive summaries are available only after
{helpb bmacoefsample} with the {cmd:saving()} option is used after
{cmd:bmaregress}.  For models with a
{help bma_glossary##randomg:random {it:g}}, option {cmd:mcmcsample} is implied
for {cmd:mean} and {cmd:std}.  This option is always implied for {cmd:median}
and {cmd:cri}.


{marker predsimulated}{...}
{phang}{ul:{bf:Compute predictions of simulated outcome (available after bmacoefsample)}}

{pstd}
Simulate outcome and save in a file

{p 8 16 2}
{cmd:bmapredict}
{ifin}{cmd:,}
{opt sav:ing}{cmd:(}{it:{help filename}}[{cmd:, replace}]{cmd:)}
[{help bmapredict##simopts:{it:simopts}}]

{phang}
Also see {help bayespredict##syntax:{it:Syntax}} in
{manhelp bayespredict BAYES}, particularly for predictions of functions of a
simulated outcome.

{phang}
Predictions for a simulated outcome are available only after
{helpb bmacoefsample} with the {cmd:saving()} option is used after
{cmd:bmaregress}.


{marker replicates}{...}
{phang}{ul:{bf:Generate a subset of MCMC replicates of simulated outcome (available after bmacoefsample)}}

{p 8 16 2}
{cmd:bmareps}
{dtype}
{help bmapredict##newrepspec:{it:newrepspec}}
{ifin}{cmd:,} {opt nreps(#)}
[{help bmapredict##simopts:{it:simopts}}]

{marker newrepspec}{...}
{phang}
{it:newrepspec} is {newvar} with {cmd:nreps(1)} for a single replicate and
{it:{help newvarlist##stub*:stub}}{cmd:*} with {opt nreps(#)}, where {it:#} is
greater than 1, for multiple replicates.

{phang}
Replicates of a simulated outcome are available only after
{helpb bmacoefsample} with the {cmd:saving()} option is used after
{cmd:bmaregress}.


{marker predlps}{...}
{phang}{ul:{bf:Compute log predictive-scores}}

{marker bmapredict}{...}
{p 8 16 2}
{cmd:bmapredict}
{dtype}
{newvar}
{ifin}{cmd:,} {cmd:lps}


{synoptset 20 tabbed}{...}
{marker simopts}{...}
{synopthdr:simopts}
{synoptline}
{syntab:Simulation}
{synopt :{opt rseed(#)}}random-number seed{p_end}
INCLUDE help bma_dotsopts
{synoptline}

{marker meanopts}{...}
{synopthdr:meanopts}
{synoptline}
{syntab:Main}
{synopt :{opth mcse(newvar)}}create {it:newvar} containing Monte Carlo standard errors (MCSEs){p_end}

{syntab:Advanced}
INCLUDE help bayesmh_batchopt
INCLUDE help bayesmh_corropts
{synoptline}

{marker criopts}{...}
{synopthdr:criopts}
{synoptline}
{syntab:Main}
{synopt :{opt clev:el(#)}}set CrI level; default is {cmd:clevel(95)}{p_end}
{synopt :{opt hpd}}calculate highest posterior density (HPD) CrIs instead of the default equal-tailed CrIs{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Predictions}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bmapredict} computes Bayesian model averaging (BMA) predictions using
current estimation results produced by {helpb bmaregress}.  Certain
predictions such as credible intervals (CrIs) require that you also run
{helpb bmacoefsample} with the {cmd:saving()} option after {cmd:bmaregress}.

{pstd}
{cmd:bmareps} generates a random subset of Markov chain Monte Carlo (MCMC)
replicates of simulated outcomes from the entire MCMC sample and stores
them as new variables in the current dataset.  This command is useful for
checking model fit.  {cmd:bmareps} requires that you first save the MCMC
sample of model parameters by using the {cmd:saving()} option with the
{cmd:bmacoefsample} command.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmapredictQuickstart:Quick start}

        {mansection BMA bmapredictRemarksandexamples:Remarks and examples}

        {mansection BMA bmapredictMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{pstd}
Options are presented under the following headings:

{phang2}{help bmapredict##opts_predsum:Options for analytical posterior predictive summaries}{p_end}
{phang2}{help bmapredict##opts_mcmcpredsum:Options for MCMC-sample posterior predictive summaries}{p_end}
{phang2}{help bmapredict##opts_simoutcome:Options for predictions of simulated outcome}{p_end}
{phang2}{help bmapredict##opts_bmareps:Options for bmareps}{p_end}
{phang2}{help bmapredict##opts_lps:Option for log predictive-scores}{p_end}


{marker opts_predsum}{...}
    {title:Options for analytical posterior predictive summaries}

{dlgtab:Main}

{phang}
{opt mean} with {opt analytic} calculates analytical posterior predictive
means of an outcome and stores them as a new variable in the current
dataset.  For models with fixed {it:g}, option {opt analytic} is implied.

{phang}
{opt std} with {opt analytic} calculates analytical posterior predictive
standard deviations of an outcome and stores them as a new variable
in the current dataset.  For models with fixed {it:g}, option {opt analytic}
is implied.

{phang}
{opt analytic} specifies to use analytical expressions to calculate posterior
predictive means or standard deviations.  This option is implied for models
with fixed {it:g}, and it is not available with random {it:g}.  Analytical
computations are available directly after {cmd:bmaregress}.


{marker opts_mcmcpredsum}{...}
    {title:Options for MCMC-sample posterior predictive summaries}

{dlgtab:Main}

{phang}
{opt mean} with {opt mcmcsample} calculates MCMC-sample posterior
predictive means of a simulated outcome and stores them as a new variable in
the current dataset.  For models with random {it:g}, option {cmd:mcmcsample}
is implied.

{phang}
{opt median} calculates posterior medians of a simulated outcome and stores
them as a new variable in the current dataset.  Option {opt mcmcsample} is
always implied with {opt median}.

{phang}
{opt std} with {opt mcmcsample} calculates MCMC-sample posterior predictive
standard deviation of a simulated outcome and stores them as a new variable in
the current dataset.  For models with random {it:g}, option {opt mcmcsample}
is implied.

{phang}
{opt cri} calculates CrIs for a simulated outcome and stores the
corresponding lower and upper bounds in two new variables in the current
dataset.  Option {opt mcmcsample} is always implied with {opt cri}.

{phang}
{opt mcmcsample} specifies to estimate posterior predictive means or standard
deviations from the MCMC sample of model parameters instead of using analytical
expressions.  This option is the only choice for models with random {it:g} and
thus is implied with random {it:g}.

{phang}
{opth mcse(newvar)} is for use in a combination with option {opt mean}.  It
adds {it:newvar} of storage type {it:type} containing MCSEs for the
posterior means of a simulated outcome.

{* bma_credintoptsdes*}
{phang}
{opt clevel(#)} specifies the credible level, as a percentage, for
equal-tailed and HPD CrIs.  The default is {cmd:clevel(95)} or as set by
{manhelp clevel BAYES:set clevel}.  This option requires that {cmd:cri} also
be specified.

{phang}
{opt hpd} displays the HPD CrIs instead of the default equal-tailed CrIs.
This option requires that {cmd:cri} also be specified.

{dlgtab:Simulation}

{phang}
{opt rseed(#)} sets the random-number seed.  This option can
be used to reproduce results.  {opt rseed(#)} is equivalent to typing
{cmd:set seed} {it:#} prior to calling {cmd:bmapredict}; see
{manhelp set_seed R:set seed}.

INCLUDE help bma_dotsoptsdes

{dlgtab:Advanced}

{pstd}
The advanced options are available only with option {cmd:mean}.

INCLUDE help bayesmh_batchoptdes

INCLUDE help bayesmh_corroptsdes


{marker opts_simoutcome}{...}
    {title:Options for predictions of simulated outcome}

{dlgtab:Main}

{phang}
{opt saving}{cmd:(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves the
simulated outcome in {it:filename}{cmd:.dta}.  It also saves auxiliary
estimation results in {it:filename}{cmd:.ster}, which is accessible by
specifying {helpb estimates use} {it:filename}.  The {cmd:replace} option
specifies to overwrite {it:filename}{cmd:.dta} and {it:filename}{cmd:.ster}
if they exist.

{dlgtab:Simulation}

{phang}
{opt rseed(#)} sets the random-number seed.  This option can
be used to reproduce results.  {opt rseed(#)} is equivalent to typing
{cmd:set seed} {it:#} prior to calling {cmd:bmapredict}; see
{manhelp set_seed R:set seed}.

INCLUDE help bma_dotsoptsdes


{marker opts_bmareps}{...}
    {title:Options for bmareps}

{dlgtab:Main}

{phang}
{opt nreps(#)} specifies the number of MCMC replicates of simulated
outcome to be drawn at random from the entire sample of MCMC replicates.
{it:#} must be an integer between 1 and the MCMC sample size, inclusively.
The generated replicates are stored as new variables in the current dataset.
For a single replicate, {cmd:nreps(1)}, you specify one new variable name.
For multiple replicates, you specify a {it:{help
newvarlist##stub*:stub}}{cmd:*}, in which case the replicates will be stored
in variables {it:stub}{cmd:1}, {it:stub}{cmd:2}, ..., {it:stub}{it:R}, where
{it:R} is the number of replicates specified in {cmd:nreps()}.

{dlgtab:Simulation}

{phang}
{opt rseed(#)} sets the random-number seed.  This option can
be used to reproduce results.  {opt rseed(#)} is equivalent to typing
{cmd:set seed} {it:#} prior to calling {cmd:bmareps}; see
{manhelp set_seed R:set seed}.

INCLUDE help bma_dotsoptsdes


{marker opts_lps}{...}
    {title:Option for log predictive-scores}

{dlgtab:Main}

{phang}
{cmd:lps} calculates log predictive-scores and stores them as a new variable in
the current dataset.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}
Setup{p_end}
{phang2}{cmd:. webuse ameshouses}{p_end}
{phang2}{cmd:. splitsample, generate(sample) nsplit(2) split(2 1) rseed(18)}{p_end}
{phang2}{cmd:. generate double lsaleprice = log(saleprice)}{p_end}
{phang2}{cmd:. generate age = yrsold - yearbuilt + 1}{p_end}

{pstd}
Fit BMA model using the training data{p_end}
{phang2}{cmd}. bmaregress lsaleprice i.saletype overallqual overallcond age
	paveddrive grlivarea totalbsmtsf garagearea garagecars
	bedroom kitchenabvgr kitchenqual bsmtqual exterqual extercond
	fullbath halfbath fireplaces wooddecksf lotarea
	if sample == 1, rseed(18){txt}{p_end}

{pstd}
Compute the analytical posterior mean predictions using the test sample
and store them in new variable {cmd:pmean}{p_end}
{phang2}{cmd:. bmapredict pmean if sample == 2, mean}{p_end}

    {hline}
{pstd}
Setup{p_end}
{phang2}{cmd:. bmaregress, saving(bmasim)}{p_end}
{phang2}{cmd:. bmacoefsample, saving(bmacoefsim) rseed(18) mcmcsize(1000) nodots}{p_end}

{pstd}
Compute the frequency posterior mean predictions using the test sample and
save them in new variable {cmd:pmean_s}{p_end}
{phang2}{cmd:. bmapredict pmean_s if sample == 2, mean mcmcsample rseed(18)}{p_end}

{pstd}
Compare two predictions{p_end}
{phang2}{cmd:. generate double sqerr1 = (lsaleprice-pmean)^2}{p_end}
{phang2}{cmd:. generate double sqerr2 = (lsaleprice-pmean_s)^2}{p_end}
{phang2}{cmd:. summarize sqerr1 sqerr2 if sample == 2}{p_end}

{pstd}
Compute the 90% credible intervals for the test sample, store them in new 
variables {cmd:cri_l} and {cmd:cri_u}, and display dots as simulation is 
performed{p_end}
{phang2}{cmd:. bmapredict cri_l cri_u if sample == 2, cri clevel(90) dots rseed(18)}{p_end}

    {hline}
