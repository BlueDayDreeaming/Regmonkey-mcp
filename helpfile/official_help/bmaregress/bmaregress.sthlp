{smcl}
{* *! version 1.0.0  12apr2023}{...}
{viewerdialog bmaregress "dialog bmaregress"}{...}
{vieweralsosee "[BMA] bmaregress" "mansection BMA bmaregress"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BMA] BMA postestimation" "help bma_postestimation"}{...}
{vieweralsosee "[BMA] Intro" "mansection BMA Intro"}{...}
{vieweralsosee "[BMA] BMA commands" "help bma_commands"}{...}
{vieweralsosee "[BMA] Glossary" "help bma_glossary"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: regress" "help bayes regress"}{...}
{vieweralsosee "[BAYES] bayesmh" "help bayesmh"}{...}
{vieweralsosee "[R] regress" "help regress"}{...}
{vieweralsosee "[D] splitsample" "help splitsample"}{...}
{vieweralsosee "[D] vl" "help vl"}{...}
{viewerjumpto "Syntax" "bmaregress##syntax"}{...}
{viewerjumpto "Menu" "bmaregress##menu"}{...}
{viewerjumpto "Description" "bmaregress##description"}{...}
{viewerjumpto "Links to PDF documentation" "bmaregress##linkspdf"}{...}
{viewerjumpto "Options" "bmaregress##options"}{...}
{viewerjumpto "Examples" "bmaregress##examples"}{...}
{viewerjumpto "Stored results" "bmaregress##results"}{...}
{viewerjumpto "References" "bmaregress##references"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[BMA] bmaregress} {hline 2}}Bayesian model averaging for linear
regression{p_end}
{p2col:}({mansection BMA bmaregress:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
BMA linear regression with in-out predictors

{p 8 16 2}
{cmd:bmaregress}
{depvar}
[{help varlist:{it:inoutvars}}]
{ifin}
[{help bmaregress##weight:{it:weight}}]
[{cmd:,}
{opth mprior:(bmaregress##mspec:mspec)}
{opth gprior:(bmaregress##gspec:gspec)}
{help bmaregress##optstbl:{it:options}}]


{pstd}
BMA linear regression with always-included predictors

{p 8 16 2}
{cmd:bmaregress}
{depvar}
{cmd:(}{help varlist:{it:alwaysvars}}{cmd:, always)}
[{help varlist:{it:inoutvars}}]
{ifin}
[{help bmaregress##weight:{it:weight}}]
[{cmd:,}
{opth mprior:(bmaregress##mspec:mspec)}
{opth gprior:(bmaregress##gspec:gspec)}
{help bmaregress##optstbl:{it:options}}]


{pstd}
BMA linear regression with groups of predictors

{p 8 16 2}
{cmd:bmaregress}
{depvar}
[{cmd:(}{help varlist:{it:alwaysvars}}{cmd:, always)}]
[{help bmaregress##inoutspec:{it:inoutspec}}]
{ifin} 
[{help bmaregress##weight:{it:weight}}]
[{cmd:,}
{opth mprior:(bmaregress##mspec:mspec)}
{opth gprior:(bmaregress##gspec:gspec)}
{help bmaregress##optstbl:{it:options}}]


{pstd}
{help varlist:{it:inoutvars}}
and
{help varlist:{it:alwaysvars}} are {varlist}.

{marker inoutspec}{...}
{marker inoutterm}{...}
{pstd}
{help bmaregress##inoutspec:{it:inoutspec}}
is a combination of in-out terms
{help bmaregress##inoutterm:{it:inoutterm}}, where
{it:inoutterm} is one of in-out predictors,
{varname}, or one of in-out groups of predictors, {cmd:(}{varlist}{cmd:)}.
{it:varname} is always its own group; that is, {cmd:(}{it:varname}{cmd:)} is
implied.  Also see
{mansection BMA bmaregressRemarksandexamplesGroupsofpredictors:{it:Groups of predictors}}
in {bf:[BMA] bmaregress}.

{pstd}
{help varlist:{it:inoutvars}}, {help varlist:{it:alwaysvars}}, and
{help bmaregress##inoutspec:{it:inoutspec}} may not contain duplicate terms.
See {manhelp vl D} for managing large variable lists.

{marker optstbl}{...}
{synoptset 30 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Model}
{synopt :{opth mprior:(bmaregress##mspec:mspec)}}prior for model space; default is {cmd:mprior(betabinomial)}{p_end}
{synopt :{opth gprior:(bmaregress##gspec:gspec)}}prior for Zellner's {it:g} parameter; default is {cmd:gprior(bench)}{p_end}
{synopt :{opth hered:ity(bmaregress##heredspec:heredspec)}}heredity rule for interactions of predictors; default is {cmd:heredity(strong)}{p_end}
{synopt :{opt groupfv}}group all factor variables and their interactions{p_end}

{syntab:Simulation}
{synopt :{opt enum:eration}}model enumeration; default with {help bma_glossary##fixedg:fixed {it:g}} and no more than 12 predictors or groups; not allowed with {help bma_glossary##randomg:random {it:g}}{p_end}
{synopt :{opt samp:ling}}model sampling; default with {help bma_glossary##randomg:random {it:g}} or with more than 12 predictors or groups{p_end}
{synopt :{opt mcmcs:ize(#)}}MCMC sample size; default is {cmd:mcmcsize(10000)}{p_end}
{synopt :{opt burn:in(#)}}burn-in period; default is {cmd:burnin(2500)}{p_end}
{synopt :{opt thin:ning(#)}}thinning interval; default is {cmd:thinning(1)}{p_end}
{synopt :{opth minit:ial(bmaregress##minitspec:minitspec)}}initial model for MC3 sampling; default varies{p_end}
{synopt :{opth ginit:ial(bmaregress##ginitspec:ginitspec)}}initial value for random {it:g} for MC3 sampling; default varies{p_end}
{synopt :{opt rseed(#)}}random-number seed{p_end}

{syntab:Reporting}
{synopt :{opt sav:ing}{cmd:(}{it:{help filename:filename}}[{cmd:, replace}]{cmd:)}}save simulation results to {it:filename}{cmd:.dta}{p_end}
{synopt :{opt clev:el(#)}}set credible interval (CrI) level for random {it:g}; default is {cmd:clevel(95)}{p_end}
{synopt :{opt hpd}}display highest posterior density (HPD) CrIs instead of the default equal-tailed CrIs for random {it:g}{p_end}
INCLUDE help bma_dotsopts
{synopt :{opt inputord:er}}display results in input order; default is descending order of PIP{p_end}
{synopt :{opt recent:ered}}show coefficients for recentered predictors{p_end}
{synopt :{opt pipcut:off(#)}}lowest PIP value for displaying results; default is {cmd:pipcutoff(.01)}{p_end}
{synopt :{opt notab:le}}suppress estimation table{p_end}
{synopt :{opt nohead:er}}suppress output header{p_end}
{synopt :{opth title:(strings:string)}}display {it:string} as title above the table of parameter estimates{p_end}
{synopt :{it:{help bmaregress##display_options:display_options}}}control spacing, line width, and base and empty cells{p_end}

{synopt :{opt allcoef}}show all coefficients; equivalent to {cmd:pipcutoff(0)}{p_end}
{synoptline}
{p 4 6 2}
{help varlist:{it:inoutvars}}, {help varlist:{it:alwaysvars}}, and
{help bmaregress##inoutspec:{it:inoutspec}}
may contain factor variables; 
see {help fvvarlist}.{p_end}
{p 4 6 2}
{depvar}, {help varlist:{it:inoutvars}}, {help varlist:{it:alwaysvars}},
and {help bmaregress##inoutspec:{it:inoutspec}}
may contain time-series operators; see {help tsvarlist}.{p_end}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.{p_end}
{marker weight}{...}
{p 4 6 2}
Only {cmd:fweight}s are allowed; see {help weight}.{p_end}
{p 4 6 2}
{cmd:allcoef} does not appear in the dialog box.{p_end}
{p 4 6 2}
See {manhelp bma_postestimation BMA:BMA postestimation} for features
available after estimation.{p_end}

{synoptset 30}{...}
{marker mspec}{...}
{synopthdr:mspec}
{synoptline}
{synopt :{opt betabinom:ial}}same as {cmd:betabinomial 1 1}; the default{p_end}
{synopt :{opt betabinom:ial} {it:#1} {it:#2}}beta-binomial prior using shape parameters of beta distribution{p_end}
{synopt :{opt betabinom:ial} {it:#}}beta-binomial prior using expected model size {it:#}{p_end}
{synopt :{opt unif:orm}}uniform prior{p_end}
{synopt :{opt binom:ial} {it:#}}binomial prior with the same inclusion probability {it:#} for all in-out terms{p_end}
{synopt :{opt binom:ial}}same as {cmd:binomial 0.5}{p_end}
{synopt :{opt binom:ial} {help varlist:{it:inoutterm}} {it:#} [...]}binomial prior with specified inclusion probabilities{p_end}
{synoptline}

{marker gspec}{...}
{synopthdr:gspec}
{synoptline}
    {it:Fixed priors:}
{synopt :{opt bench}}set {it:g} = max(n, {it:p}^2); the default{p_end}
{synopt :{opt uip}}set {it:g} = n (n is sample size); unit-information prior{p_end}
{synopt :{opt ric}}set {it:g} = {it:p}^2 ({it:p} is the number of predictors); risk inflation criterion{p_end}
{synopt :{opt sqrtn}}set {it:g} = sqrt(n){p_end}
{synopt :{opt fixed} {it:#}}set {it:g} to fixed value {it:#}{p_end}
{synopt :{opt ebl}}empirical Bayes local estimate{p_end}

    {it:Random priors:}
{synopt :{opt betashrink} {it:#1} {it:#2}}beta prior with shapes {it:#1} and 
      {it:#2} on shrinkage delta = {it:g}/(1 + {it:g}){p_end}
{synopt :{opt betabench} {it:#}}benchmark beta-shrinkage prior with shapes {it:#} x max(n,{it:p}^2) and {it:#}{p_end}
{synopt :{opt hyperg} {it:#}}hyper-{it:g} prior with hyperparameter {it:#}{p_end}
{synopt :{opt hypergn} {it:#}}hyper-{it:g}/n prior with hyperparameter {it:#}{p_end}
{synopt :{opt zsiow}}Zellner-Siow prior{p_end}
{synopt :{opt robust}}robust prior{p_end}
{synoptline}

{marker heredspec}{...}
{synopthdr:heredspec}
{synoptline}
{synopt :{opt strong}}strong heredity; the default{p_end}
{synopt :{opt weak}}weak heredity{p_end}
{synopt :{opt none}}no heredity{p_end}
{synoptline}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Bayesian model averaging > Linear regression}


{marker description}{...}
{title:Description}

{pstd}
{opt bmaregress} performs Bayesian model averaging (BMA) for linear
regression, which accounts for the uncertainty of which
{help bma_glossary##predictor:predictors} should be included in
the regression model.  It can be used for inference, prediction, or model
selection.  Inference can be made about models based on posterior model
probabilities ({help bma_glossary##PMP:PMP}s), importance of predictors based
on posterior inclusion probabilities ({help bma_glossary##PIP:PIP}s), and
regression coefficients based on their posterior distributions.
{opt bmaregress} allows you to include predictors as groups and provides
several ways of dealing with interaction terms.  It supports a variety of
priors for models and regression coefficients.  Also see
{mansection BMA IntroRemarksandexamplesBriefmotivation:{it:Brief motivation}}
in {bf:[BMA] Intro} for a quick overview of BMA.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BMA bmaregressQuickstart:Quick start}

        {mansection BMA bmaregressRemarksandexamples:Remarks and examples}

        {mansection BMA bmaregressMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Model}
{phang}
{opt mprior(mspec)} specifies model prior, a prior distribution
on the model space.  In a regression setting, this is equivalent to specifying
prior probabilities for the inclusion of predictors in a model.  A group of
predictors is viewed as one term in the model prior specification.  That is,
the prior inclusion probability is specified for the entire group and not the
individual predictors.

{pmore}
{it:mspec} is one of {cmd:betabinomial}, {cmd:betabinomial} {it:#1} {it:#2},
{cmd:betabinomial} {it:#}, {cmd:uniform}, {cmd:binomial {it:#}}, 
{cmd:binomial}, and {cmd:binomial} {help bmaregress##inoutterm:{it:inoutterm}}
{it:#} [...].

{phang2}
{cmd:betabinomial}, the default, and 
{cmd:betabinomial} {it:#1} {it:#2} specify a binomial model prior with an
inclusion probability (IP) and a beta prior on the IP.  The two arguments
specify the shape parameters of the beta distribution.  {cmd:betabinomial} is a
synonym for {cmd:betabinomial 1 1}.

{phang2}
{cmd:betabinomial} {it:#} specifies a binomial model prior and a beta prior for
the IP.  This specification includes one argument {it:#}, which is the expected
number of {help bmaregress##inoutterm:{it:inoutterm}}s to be included
({help bmaregress##leysteel2009:Ley and Steel 2009}).  {it:#} must be greater
than 0 and less than the total number of {it:inoutterm}s specified in the
regression model.  If there are no groups specified, {it:#} is the expected
model size.

{phang2}
{cmd:uniform} specifies a uniform model prior, which assumes an equal
probability for each model.

{phang2}
{cmd:binomial} {it:#} specifies a binomial model prior, in which all
{help bmaregress##inoutterm:{it:inoutterm}}s have the same IP {it:#} between 0
and 1.

{phang2}
{cmd:binomial} is a synonym for {cmd:binomial 0.5}.

{phang2}
{cmd:binomial} {help bmaregress##inoutterm:{it:inoutterm}} {it:#}
 [{it:inoutterm} {it:#} [...]] specifies a binomial model prior with different
values of IP for {it:inoutterm}s.  IPs are specified as pairs consisting of an
{it:inoutterm} and the corresponding IP {it:#}, 0 < {it:#} < 1.
{it:inoutterm}s for which no IP is specified are assumed to have probability of
0.5.  The specified {it:inoutterm}s must be one of the {it:inoutterm}s from the
regression model specification.  For grouped terms, it is sufficient to list
one of the predictors from the group to specify the IP, and this probability
will be used for the entire group.  But you may not specify different IPs for
multiple predictors from the same group.  You can specify the same IP {it:#}
for multiple predictors from different groups by using {cmd:binomial}
{it:inoutterm} [{it:inoutterm} [...]] {it:#}.

{phang}
{opt gprior(gspec)} specifies a fixed value or a prior distribution
(hyperprior) for parameter {it:g} of a Zellner's {it:g}-prior assumed for
regression coefficients.  Let {it:p} be the number of predictors and n be the
sample size.

{pmore}
{it:gspec} is one of the fixed priors -- {cmd:bench}, {cmd:uip}, {cmd:ric},
{cmd:sqrtn}, {cmd:fixed} {it:#}, or {cmd:ebl} -- or one of the random priors
-- {cmd:betashrink} {it:#1} {it:#2}, {cmd:betabench} {it:#}, {cmd:hyperg}
{it:#}, {cmd:hypergn} {it:#}, {cmd:zsiow}, or {cmd:robust}.

{pmore}
The following are the fixed priors:

{phang2}
{cmd:bench} specifies the benchmark prior with {it:g} = max(n, {it:p}^2),
which is a combination of the unit-information and risk inflation criterion
priors.  This is the default.  This prior was suggested by
{help bmaregress##fernandezleysteel2001a:Fern{c a'}ndez, Ley, and Steel (2001a)},
 who found it to perform well in a variety of cases with respect to a model's
predictive performance.

{phang2}
{cmd:uip} specifies the unit-information prior with {it:g} = n
({help bmaregress##kasswasserman1995:Kass and Wasserman 1995}), which assigns
the same amount of information to the prior for regression coefficients as is
contained in one observation.  Under this prior, the Bayes factors behave like
the Bayesian information criterion (BIC).

{phang2}
{cmd:ric} specifies the prior based on the risk inflation criterion with 
{it:g} = {it:p}^2 ({help bmaregress##fostergeorge1994:Foster and George 1994}).
This prior has good small-sample properties.

{phang2}
{cmd:sqrtn} specifies the square-root n prior with {it:g} = sqrt(n)
({help bmaregress##porwalraftery2022:Porwal and Raftery 2022}).

{phang2}
{cmd:fixed} {it:#} specifies a fixed value {it:#} for {it:g}.

{phang2}
{cmd:ebl} use the empirical Bayes local estimate for {it:g} as suggested by
{help bmaregress##liangetal2008:Liang et al. (2008)}.  Instead of using an a
priori value for {it:g}, this prior estimates {it:g} from the data and does it
separately for each model.

{pmore}
The following are the random priors:

{phang2}
{cmd:betashrink} {it:#1} {it:#2} specifies a general beta-shrinkage prior,
which uses a beta prior with shape parameters {it:#1} and {it:#2} for the
shrinkage factor delta = {it:g}/({it:g} + 1).

{phang2}
{cmd:betabench} {it:#} specifies the benchmark beta-shrinkage prior suggested
by {help bmaregress##leysteel2012:Ley and Steel (2012)}, which uses a beta
prior with shape parameters {it:#} x max(n,{it:p}^2) and {it:#} on the
shrinkage factor delta = {it:g}/({it:g} + 1).

{phang2}
{cmd:hyperg} {it:#} specifies the hyper-{it:g} prior suggested by
{help bmaregress##liangetal2008:Liang et al. (2008)}, which is a beta prior
with shape parameters 1 and {it:#}/2 - 1 on shrinkage factor delta =
{it:g}/({it:g} + 1).  The hyperparameter {it:#} must satisfy
{bind:2 < {it:#} {ul:<} 4}.

{phang2}
{cmd:hypergn} {it:#} specifies the hyper-{it:g}/n prior suggested by
{help bmaregress##liangetal2008:Liang et al. (2008)}, which is a beta prior
with shape parameters 1 and {it:#}/2 - 1 on {it:g}/({it:g} + n).  The
hyperparameter {it:#} must satisfy {bind:2 < {it:#} {ul:<} 4}.

{phang2}
{cmd:zsiow} specifies a prior suggested by
{help bmaregress##zellnersiow1980:Zellner and Siow (1980)}, which
is an inverse-gamma prior on {it:g} with shape 0.5 and rate n/2.

{phang2}
{cmd:robust} specifies the robust prior as defined in
{help bmaregress##bayarrietal2012:Bayarri et al. (2012)}.

{phang}
{opt heredity(heredspec)} specifies a heredity rule for interaction terms.
This option is relevant only when interaction terms, terms that include {cmd:#}
or {cmd:##}, are present; see {help fvvarlist} and
{mansection BMA bmaregressRemarksandexamplesHandlingfactorvariablesandinteractions:{it:Handling factor variables and interactions}} in {bf:[BMA] bmaregress}.

{pmore}
{it:heredspec} is one of {cmd:strong}, {cmd:weak}, or {cmd:none}.

{phang2}
{cmd:strong} specifies that whenever an interaction is included in a model,
all main effects are also included, which aids interpretation.  This is the
default.  This rule is the most restrictive for the model space.  If your goal
is prediction, you may decide to choose a less restrictive rule.

{phang2}
{cmd:weak} specifies that whenever an interaction is included in a model, at
least one main effect is also included.  This rule is less restrictive for the
model space than {cmd:heredity(strong)}.

{phang2}
{cmd:none} specifies that interactions be included independently of the main
effects.  This rule does not make any additional restrictions for the model
space and may be more beneficial when prediction is of interest.

{phang}
{cmd:groupfv} specifies that all factor-variable terms be grouped and is
relevant only in the presence of factor variables; see {help fvvarlist} and
{mansection BMA bmaregressRemarksandexamplesHandlingfactorvariablesandinteractions:{it:Handling factor variables and interactions}} in {bf:[BMA] bmaregress}.

{dlgtab:Simulation}

{phang}
{cmd:enumeration} specifies that model enumeration be used to explore the
model space.  This option considers all 2^{it:p} models, where {it:p} is the
number of predictors, and is thus not feasible with many predictors.  It is the
default for a fixed {it:g} when the number of predictors or groups is less than
or equal to 12.  And it may not be specified with more than 24 predictors or
groups of predictors.  Only one of {cmd:enumeration} or {cmd:sampling} may be
specified.

{pmore}
{cmd:enumeration} is not allowed with a random {it:g}, meaning when one of the
random {it:g} priors is specified in option {cmd:gprior()}: {cmd:betashrink},
{cmd:betabench}, {cmd:hyperg}, {cmd:hypergn}, {cmd:zsiow}, or {cmd:robust}.

{pmore}
Model enumeration is a deterministic procedure, so the following sampling
options are not available with it: {cmd:mcmcsize()}, {cmd:burnin()},
{cmd:thinning()}, {cmd:minitial()}, {cmd:ginitial()}, {cmd:rseed()},
{cmd:clevel()}, and {cmd:hpd}.  Also, options {cmd:nodots}, {cmd:dots}, and
{cmd: dots()} are not relevant and thus ignored.

{phang}
{cmd:sampling} specifies that sampling be used to explore the model space.
This is the default with a random {it:g} or when the number of predictors or
groups is greater than 12.  With a fixed {it:g}, the MC3 algorithm
({help bmaregress##madiganyork1995:Madigan and York 1995})
is used to sample from the model space
({help bmaregress##fernandezleysteel2001a:Fern{c a'}ndez, Ley, and Steel 2001a}
and
{help bmaregress##leysteel2012:Ley and Steel 2012}).  With a random
{it:g}, a modified MC3 is used -- MC3 is used to sample models, and
an adaptive Metropolis-Hastings method is used to sample {it:g}.  Only one
of {cmd:sampling} or {cmd:enumeration} may be specified.

{phang}
{opt mcmcsize(#)} specifies the target MCMC sample size for the
model space.  The default is {cmd:mcmcsize(10000)}.  The total number of
iterations for the MC3 algorithm equals the sum of the burn-in iterations
and the MCMC sample size (in the absence of thinning).  If thinning is
present, the total number of MCMC iterations is computed as {cmd:burnin()} +
({cmd:mcmcsize()} - 1) x {cmd:thinning()} + 1.  Computation
time is proportional to the total number of iterations.  The MCMC sample
size determines the precision of posterior summaries.  Also see
{mansection BMA bmaregressRemarksandexamplesConvergenceofBMA:{it:Convergence of BMA}}
in {bf:[BMA] bmaregress} and
{mansection BAYES bayesmhRemarksandexamplesBurn-inperiodandMCMCsamplesize:{it:Burn-in period and MCMC sample size}}
in {bf:[BAYES] bayesmh}.  This option is not allowed with model enumeration.

{phang}
{opt burnin(#)} specifies the number of iterations for the burn-in
period of MCMC.  The MCMC states simulated during burn-in are not used
for estimation.  The default is {cmd:burnin(2500)}.  Also see
{mansection BMA bmaregressRemarksandexamplesConvergenceofBMA:{it:Convergence of BMA}}
in {bf:[BMA] bmaregress} and
{mansection BAYES bayesmhRemarksandexamplesBurn-inperiodandMCMCsamplesize:{it:Burn-in period and MCMC sample size}}
in {bf:[BAYES] bayesmh}.  This option is not allowed with model enumeration.

{phang}
{opt thinning(#)} specifies the thinning interval.  Only simulated values from
every (1 + k x {it:#})th iteration for k = 0, 1, 2, ... are saved in the final
MCMC sample; all other simulated values are discarded.  The default is
{cmd:thinning(1)}; that is, all simulation values are saved.  Thinning greater
than one is typically used for decreasing the autocorrelation of the simulated
MCMC sample.  This option is not allowed with model enumeration.

{phang}
{opt minitial(minitspec)} specifies an initial model for the MCMC
sample of models.  This option is not allowed with model enumeration.

{marker minitspec}{...}
{pmore}
{it:minitspec} is one of {cmd:random}, {varlist}, {cmd:null}, or {cmd:full}.

{phang2}
{cmd:random} specifies that the initial model for the MCMC be generated
randomly from the model prior distribution.  This is the default with fewer 
than 1,000 predictors.

{phang2}
{varlist} specifies that the initial model include a given set of predictors
{it:varlist}.  The initial model must be compatible with the specified
regression model for the in-out predictors.  For example, if you specified the
following command,

            {cmd:. bmaregress x1 (x2 x3) (x4, always)}

{pmore2}
then the valid initial model may 1) include or
exclude both {cmd:x2} and {cmd:x3} and 2) include or exclude {cmd:x1}.

{phang2}
{cmd:null} specifies that the null model, the model with only a constant term,
be used as initial.  This is the default with 1,000 predictors or more.

{phang2}
{cmd:full} specifies that the full model, the model that includes all
predictors, be used as initial.

{phang}
{opt ginitial(ginitspec)} specifies the initial {it:g} value for the
MCMC for random {it:g}.  This option is allowed only with random {it:g} priors
specified in option {cmd:gprior()}: {cmd:betashrink}, {cmd:betabench},
{cmd:hyperg}, {cmd:hypergn}, {cmd:zsiow}, or {cmd:robust}.  This option is not
allowed with model enumeration.

{marker ginitspec}{...}
{pmore}
{it:ginitspec} is one of {cmd:ebl}, {cmd:random}, or {it:#}.

{phang2}
{cmd:ebl} specifies that the empirical Bayes local estimate for the initial
model be used as the initial value for {it:g}.  This is the default.

{phang2}
{cmd:random} specifies that the initial value for {it:g} be generated randomly
from its prior distribution.

{phang2}
{it:#} specifies the initial value for {it:g}.

{phang}
{opt rseed(#)} sets the random-number seed.  This option can be used to
reproduce results.  {opt rseed(#)} is equivalent to typing {cmd:set seed}
{it:#} prior to calling {cmd:bmaregress}; see {manhelp set_seed R:set seed}.
This option is not allowed with model enumeration.

{dlgtab:Reporting}

{phang}
{cmd:saving(}{it:{help filename}}[{cmd:, replace}]{cmd:)} saves simulation
results in {it:filename}{cmd:.dta}.  The {cmd:replace} option specifies to
overwrite {it:filename}{cmd:.dta} if it exists.  If the {cmd:saving()} option
is not specified, {cmd:bmaregress} saves simulation results in a temporary
file for later access by postestimation commands.  This temporary file will be
overridden every time {cmd:bmaregress} is run and will also be erased if the
current estimation results are cleared.  {cmd:saving()} may be specified during
estimation or on replay.

{marker simulation_dataset}{...}
{pmore}
The saved dataset has the following structure.  Variable {cmd:_chain} is the
chain identifier; it is always 1.  Variable {cmd:_index} records iteration
numbers.  Variables {cmd:_loglikelihood}, {cmd:_logposterior}, and
{cmd:_logmprior} record the log-likelihood, log-posterior, and log model-prior, 
respectively.  {cmd:_logposterior} records the joint posterior of models
and {it:g}.  Variable {cmd:g} records the used fixed value of Zellner's {it:g}
parameter or a sample from its posterior distribution.  Variable
{cmd:logs2delta} contains a sample from the posterior distribution of
parameter ln(s^2_{j,delta}), defined in 
{mansection BMA bmaregressMethodsandformulasConditionalposteriordistributionofmodelparameters:{it:Conditional posterior distribution of model parameters}}
in {bf:[BMA] bmaregress}.  This parameter corresponds to the log of two times
the inverse-gamma scale parameter of the posterior distribution of error
variance for a given model.  Model states are encoded as binary vectors and
saved in variables {cmd:state_eq1_p1} through {cmd:state_eq1_p}{it:p} for each
of the {it:p} predictors.  Each of these variables can be viewed as a sample
from a posterior distribution of a random indicator for inclusion of the
respective predictor in a model.  The model-specific posterior mean estimates
of coefficients are saved in {cmd:mean_eq1_p1} through {cmd:mean_eq1_p}{it:p}.
The model-specific posterior variance estimates of coefficients are saved in
{cmd:var_eq1_p1} through {cmd:var_eq1_p}{it:p}.  Variable {cmd:_hash} records
information used by {cmd:bmaregress} to identify models.  {cmd:bmaregress}
saves only model states and parameter values that are different from one
iteration to another and the frequency of each state in variable
{cmd:_frequency}.  Thus, {cmd:_index} may not necessarily contain consecutive
integers.  Remember to use {cmd:_frequency} as a frequency weight if you need
to obtain any summaries of this dataset.

{* similar to bma_credintoptsdes and bayesmh_credintoptsdes *}{...}
{phang}
{opt clevel(#)} specifies the credible level, as a percentage, for
equal-tailed and HPD CrIs for random {it:g}.  The default is {cmd:clevel(95)}
or as set by {manhelp clevel BAYES:set clevel}.

{phang}
{opt hpd} displays the HPD CrIs instead of the default equal-tailed CrIs for
random {it:g}. 

{pstd}
Options {cmd:clevel()} and {cmd:hpd} are not allowed with model enumeration.
These options are allowed only with random {it:g} priors specified in option
{cmd:gprior()}: {cmd:betashrink}, {cmd:betabench}, {cmd:hyperg}, {cmd:hypergn},
{cmd:zsiow}, or {cmd:robust}.

INCLUDE help bma_dotsoptsdes
During the adaptation period, a symbol {cmd:a} is displayed instead of a dot.
The dots options are ignored with model enumeration.

{phang}
{cmd:inputorder} specifies that the results be displayed in the order in
which predictors are specified in the model.  By default, the results are
displayed in the descending order of PIP.

{phang}
{cmd:recentered} specifies that coefficients for the recentered
predictors be shown in the output table.  By default, the coefficients
for the untransformed predictors are shown.  The two representations are
related by a linear transformation that affects only the constant term
in the model.

{phang}
{opt pipcutoff(#)} specifies the lowest PIP limit for displaying
the results.  The results for predictors with PIP lower than this limit are
not shown in the output table.  The default is {cmd:pipcutoff(0.01)}.  For
models with many predictors, you can limit the displayed results
by using a higher {cmd:pipcutoff()}.

{phang}
{cmd:notable} suppresses the estimation table from the output.

{phang}
{cmd:noheader} suppresses the output header either at estimation or upon
replay.

{phang}
{opth title:(strings:string)} specifies an optional title for the command that
is displayed above the table of the parameter estimates.

INCLUDE help bayesmh_displayoptsdes

{pstd}
The following option is available with {cmd:bmaregress} but is not
shown in the dialog box:

{phang}
{cmd:allcoef} shows all regression coefficients.  This is equivalent to
{cmd:pipcutoff(0)}.  This option may produce a lengthy output with many
predictors.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse performance}{p_end}

{pstd}Perform BMA for linear regression of {cmd:rating} on {cmd:complaints}, 
{cmd:privileges}, {cmd:learning}, and {cmd:raises} using the default 
model enumeration and the default priors {p_end}
{phang2}{cmd:. bmaregress rating complaints privileges learning raises}{p_end}

{pstd}As above, but specify binomial model prior distribution
with a 0.4 probability of inclusion for all predictors{p_end}
{phang2}{cmd:. bmaregress rating complaints privileges learning raises, mprior(binomial 0.4)}{p_end}

{pstd}Include {cmd:complaints} in all models and specify 
that {cmd:privileges} and {cmd:learning} be considered as a group{p_end}
{phang2}{cmd:. bmaregress rating (complaints, always) (privileges learning) raises}{p_end}

{pstd}Redisplay results in input order and save BMA simulation results in 
{cmd:bmasim.dta} on replay{p_end}
{phang2}{cmd:. bmaregress, inputorder saving(bmasim)}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse econgrowth}{p_end}

{pstd}Perform BMA for linear regression of {cmd:gdpgrowth} on all
variables in the dataset from {cmd:abslat} to {cmd:yrsopen}, using the 
MC3 sampling algorithm (the default with more than 12 predictors), the default
beta-binomial(1,1) model prior, the default benchmark prior for g, and a 
random-number seed for reproducibility{p_end}
{phang2}{cmd:. bmaregress gdpgrowth abslat-yrsopen, rseed(18)}{p_end}

{pstd}As above, but specify the uniform model prior, a random hyper-g(3) 
prior for g, and display dots as simulation is performed{p_end}
{phang2}{cmd:. bmaregress gdpgrowth abslat-yrsopen, mprior(uniform) gprior(hyperg 3) rseed(18) dots}{p_end}

{pstd}As above, but specify a fixed value of 0.5 for the g
parameter, increase the burn-in iterations to 5,000, and increase the
MCMC sample size to 40,000{p_end}
{phang2}{cmd:. bmaregress gdpgrowth abslat-yrsopen, mprior(uniform) gprior(fixed 0.5) burnin(5000) mcmcsize(40000) rseed(18) dots}{p_end}

{pstd}Perform BMA for linear regression of {cmd:gdpgrowth} on 
{cmd:equipinv}, life expectancy, and levels of {cmd:ecoorg}, and group
all the factor-variable terms{p_end}
{phang2}{cmd:. bmaregress gdpgrowth equipinv lifeexp i.ecoorg, groupfv}{p_end}

    {hline}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:bmaregress} stores the following in {cmd:e()}: 

{synoptset 23 tabbed}{...}
{p2col 5 23 26 2: Scalars}{p_end}
{synopt :{cmd:e(N)}}number of observations{p_end}
{synopt :{cmd:e(p)}}number of predictors{p_end}
{synopt :{cmd:e(p_groups)}}number of groups of predictors{p_end}
{synopt :{cmd:e(p_always)}}number of always included predictors{p_end}
{synopt :{cmd:e(k_models)}}number of visited models{p_end}
{synopt :{cmd:e(k_models_cpmp)}}number of highest PMP models accounting for at least 90% of CPMP{p_end}
{synopt :{cmd:e(k_models_all)}}number of all available models{p_end}
{synopt :{cmd:e(msize_mean)}}posterior mean model size as displayed in the header{p_end}
{synopt :{cmd:e(msize_mean_a)}}analytical posterior mean model size; not available with random {it:g}{p_end}
{synopt :{cmd:e(msize_mean_f)}}frequency posterior mean model size; not available with model enumeration{p_end}
{synopt :{cmd:e(msize_mean_prior)}}prior mean model size{p_end}
{synopt :{cmd:e(mcmcsize)}}MCMC size with sampling{p_end}
{synopt :{cmd:e(burnin)}}number of burn-in iterations with sampling{p_end}
{synopt :{cmd:e(thinning)}}thinning interval with sampling{p_end}
{synopt :{cmd:e(arate)}}acceptance rate with sampling{p_end}
{synopt :{cmd:e(sampcorr)}}correlation between frequency and analytical PMP; not available with model enumeration{p_end}
{synopt :{cmd:e(sigma2)}}posterior mean of the error variance{p_end}
{synopt :{cmd:e(g)}}value of {it:g} when {it:g} is a fixed constant{p_end}
{synopt :{cmd:e(g_init)}}initial {it:g}-value with sampling{p_end}
{synopt :{cmd:e(shrinkage)}}shrinkage with fixed {it:g}{p_end}
{synopt :{cmd:e(groupfv)}}{cmd:1} if {cmd:groupfv} is specified; {cmd:0} otherwise{p_end}
{synopt :{cmd:e(clevel)}}credible interval level with random {it:g}{p_end}
{synopt :{cmd:e(hpd)}}{cmd:1} if {cmd:hpd} is specified; {cmd:0} otherwise (random {it:g}){p_end}

{p2col 5 23 26 2: Macros}{p_end}
{synopt :{cmd:e(cmd)}}{cmd:bmaregress}{p_end}
{synopt :{cmd:e(cmdline)}}command as typed{p_end}
{synopt :{cmd:e(title)}}first title appearing in header{p_end}
{synopt :{cmd:e(title2)}}second title appearing in header{p_end}
{synopt :{cmd:e(depvar)}}name of dependent variable{p_end}
{synopt :{cmd:e(wtype)}}weight type{p_end}
{synopt :{cmd:e(wexp)}}weight expression{p_end}
{synopt :{cmd:e(indepvars)}}names of predictors included in the models{p_end}
{synopt :{cmd:e(alwaysvars)}}names of predictors that are always included{p_end}
{synopt :{cmd:e(omitvars)}}names of predictors marked as omitted{p_end}
{synopt :{cmd:e(sampling)}}sampling algorithm{p_end}
{synopt :{cmd:e(sampling_lab)}}label for sampling algorithm{p_end}
{synopt :{cmd:e(heredity)}}heredity rule; only available in the presence of interactions{p_end}
{synopt :{cmd:e(mprior)}}model prior option{p_end}
{synopt :{cmd:e(mprior_dist)}}name of model prior distribution{p_end}
{synopt :{cmd:e(mprior_lab)}}label for model prior distribution{p_end}
{synopt :{cmd:e(gprior)}}{it:g}-prior option{p_end}
{synopt :{cmd:e(gprior_dist)}}name of {it:g}-prior distribution{p_end}
{synopt :{cmd:e(gprior_lab)}}label for {it:g}-prior distribution{p_end}
{synopt :{cmd:e(minitial)}}model prior initial option{p_end}
{synopt :{cmd:e(ginitial)}}{it:g}-prior initial option{p_end}
{synopt :{cmd:e(modelfilename)}}name of the file with simulation results{p_end}
{synopt :{cmd:e(rngstate)}}random-number state at the time of simulation{p_end}

{p2col 5 23 26 2: Matrices}{p_end}
{synopt :{cmd:e(b_bma)}}posterior means{p_end}
{synopt :{cmd:e(V_bma)}}posterior variance-covariance matrix{p_end}
{synopt :{cmd:e(b_bma_c)}}posterior means in estimation (recentered) metric{p_end}
{synopt :{cmd:e(V_bma_c)}}posterior variance-covariance matrix in estimation (recentered) metric{p_end}
{synopt :{cmd:e(pip)}}probabilities of inclusion{p_end}
{synopt :{cmd:e(group)}}group indices for predictors{p_end}
{synopt :{cmd:e(mprior_params)}}parameters of model prior distribution (if any){p_end}
{synopt :{cmd:e(gprior_params)}}parameters of {it:g}-prior (if any){p_end}
{synopt :{cmd:e(modelinit)}}initial model state binary vector with sampling{p_end}

{p2col 5 23 26 2: Functions}{p_end}
{synopt :{cmd:e(sample)}}marks estimation sample{p_end}
{p2colreset}{...}


{marker references}{...}
{title:References}

{marker bayarrietal2012}{...}
{phang}
Bayarri, M. J., J. O. Berger, A. Forte, and G. Garc{c i'}a-Donato. 2012.
Criteria for Bayesian model choice with application to variable selection.
{it:Annals of Statistics} 40: 1550-1577.
{browse "https://doi.org/10.1214/12-AOS1013"}.

{marker fernandezleysteel2001a}{...}
{phang}
Fern{c a'}ndez, C., E. Ley, and M. F. J. Steel. 2001a. Benchmark priors for
Bayesian model averaging. {it:Journal of Econometrics} 100: 381-427.
{browse "https://doi.org/10.1016/S0304-4076(00)00076-2"}.

{marker fostergeorge1994}{...}
{phang}
Foster, D. P., and E. I. George. 1994. The risk inflation criterion for
multiple regression. {it:Annals of Statistics} 22: 1947-1975.
{browse "https://doi.org/10.1214/aos/1176325766"}.

{marker kasswasserman1995}{...}
{phang}
Kass, R. E., and L. Wasserman. 1995. A reference Bayesian test for nested
hypotheses and its relationship to the Schwarz criterion.
{it:Journal of the American Statistical Association} 90: 928-934.
{browse "https://doi.org/10.1080/01621459.1995.10476592"}.

{marker leysteel2009}{...}
{phang}
Ley, E., and M. F. J. Steel. 2009. On the effect of prior assumptions in
Bayesian model averaging with applications to growth regression.
{it:Journal of Applied Econometrics} 24: 651-674.
{browse "https://doi.org/10.1002/jae.1057"}.

{marker leysteel2012}{...}
{phang}
------. 2012. Mixtures of g-priors for Bayesian model averaging with economic
applications. {it:Journal of Econometrics} 171: 251-266.
{browse "https://doi.org/10.1016/j.jeconom.2012.06.009"}.

{marker liangetal2008}{...}
{phang}
Liang, F., R. Paulo, G. Molina, M. A. Clyde, and J. O. Berger. 2008. Mixtures
of g priors for Bayesian variable selection.
{it:Journal of the American Statistical Association} 103: 410-423.
{browse "https://doi.org/10.1198/016214507000001337"}.

{marker madiganyork1995}{...}
{phang}
Madigan, D., and J. York. 1995. Bayesian graphical models for discrete data.
{it:Journal of Statistical Review} 63: 215-232.
{browse "https://doi.org/10.2307/1403615"}.

{marker porwalraftery2022}{...}
{phang}
Porwal, A., and A. E. Raftery. 2022. Comparing methods for statistical
inference with model uncertainty.  {it:PNAS} 119(16): e2120737119.
{browse "https://doi.org/10.1073/pnas.2120737119"}.

{marker zellnersiow1980}{...}
{phang}
Zellner, A., and A. Siow. 1980. Posterior odds ratios for selected regression
hypotheses.
{it:Trabajos de estad{c i'}stica y de investigaci{c o'}n operativa}
31: 585-603. {browse "https://doi.org/10.1007/BF02888369"}.
{p_end}
