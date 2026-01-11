{smcl}
{* *! version 1.0.0  13apr2023}{...}
{vieweralsosee "[BMA] Glossary" "mansection BMA Glossary"}{...}
{viewerjumpto "Description" "bma_glossary##description"}{...}
{viewerjumpto "References" "bma_glossary##references"}{...}
{p2colset 1 19 23 2}{...}
{p2col:{bf:[BMA] Glossary} {hline 2}}Glossary of terms{p_end}
{p2col:}({mansection BMA Glossary:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
See {helpb bayes_glossary:Glossary} for definitions standard to Bayesian
analysis.

{marker alwayspred}{...}
{phang}
{bf:always predictor}.
Predictor that is always included in a model, that is, included in every model
in the {help bma_glossary##model_space:model space}.
In {manhelp bmaregress BMA}, it is specified with the command within the
always group of variables:

            {cmd:. bmaregress (}{varlist}{cmd:, always)} ...

{phang}
{bf:analytical mean model size}.  See
{help bma_glossary##meanmsize:{it:mean model size}}.

{phang}
{bf:analytical model-size distribution}.  See
{help bma_glossary##msizedist:{it:model-size distribution}}.

{phang}
{bf:analytical PIP}.  See
{help bma_glossary##PIP:{it:posterior inclusion probability}}.

{phang}
{bf:analytical PMP}.  See
{help bma_glossary##PMP:{it:posterior model probability (PMP)}}.

{marker BMA}{...}
{phang}
{bf:Bayesian model averaging (BMA)}.
A special case of {help bma_glossary##model_averaging:model averaging},
where the weights correspond to
{help bma_glossary##PMP:posterior model probabilities}.  BMA considers a
{help bma_glossary##model_space:space} of plausible models and views a model
as a discrete random variable over this space.  It uses the Bayes theorem to
estimate the posterior model probability based on the model prior and observed
data.  The posterior distribution of model parameters is then estimated by an
average over the posterior distributions conditional on a model weighted by
the corresponding posterior model probability.

{marker bma_regression}{...}
{phang}
{bf:Bayesian model averaging (BMA) regression}.
BMA applied to regression analysis, where each model from the
{help bma_glossary##model_space:model space} corresponds to a unique
set of predictors.  Model uncertainty in the context of Bayesian model
averaging regression amounts to the uncertainty of the inclusion of predictors
in a model.  See {manhelp bmaregress BMA}.

{phang}
{bf:bivariate inclusion probability}.  See
{help bma_glossary##jointincprob:{it:joint inclusion probability}}.

{phang}
{bf:bivariate jointness}.  See
{help bma_glossary##jointness:{it:jointness}}.

{phang}
{bf:BMA}.  See
{help bma_glossary##BMA:{it:Bayesian model averaging (BMA)}}.

{phang}
{bf:coefficient sample}.  See
{help bma_glossary##modelparam_sample:{it:model parameter sample}}.

{phang}
{bf:complements}.  See {help bma_glossary##jointness:{it:jointness}}.

{phang}
{bf:CPMP}.
See
{help bma_glossary##CPMP:{it:cumulative posterior model probability (CPMP)}}.

{marker CPMP}{...}
{phang}
{bf:cumulative posterior model probability (CPMP)}.
The running sum of the highest to lowest
{help bma_glossary##PMP:PMP} of models.  See
{manhelp bmastats_models BMA:bmastats models}.

{marker disjointness}{...}
{phang}
{bf:disjointness}.
A tendency of the two predictors to be included in a model exclusively; that
is, if one is included, the other is not.  Such predictors are known as
{it:substitutes}, which means that each of them carries the same amount of
information about the outcome.  There are several
{help bma_glossary##jointness_measures:measures} proposed to estimate
disjointness, see {manhelp bmastats_jointness BMA:bmastats jointness}.  Also
see {help bma_glossary##jointness:{it:jointness}}.

{marker entropy}{...}
{phang}
{bf:entropy}.
The negative of the mean of the log density.  For a normal distribution with
mean mu and variance sigma^2, it is defined as
{1 + log(2 pi sigma^2)}/2.  It is used for comparison with the mean
{help bma_glossary##LPS:log predictive-score} (LPS) when checking
model fit using out-of-sample observations.  When the variance is known (see
{cmd:bmastats lps}'s {cmd:sigma2()} option), the comparison can also be made
for in-sample observations.  The closer the mean LPS to the entropy, the
better the model fit.  See {manhelp bmastats_lps BMA:bmastats lps}.

{phang}
{bf:enumeration}.  See
{help bma_glossary##model_enumeration:{it:model enumeration}}.

{phang}
{bf:explored model space}.  See
{help bma_glossary##visitedmspace:{it:visited model space}}.

{marker fixedg}{...}
{phang}
{bf:fixed g}, {bf:fixed-g case}.
A case when a fixed value is used for the {it:g} parameter of a
{help bma_glossary##zgprior:Zellner's {it:g}-prior}.  This is the case when
one of the following is specified in the {cmd:gprior()} option of
{helpb bmaregress}: {cmd:bench} (the default), {cmd:uip}, {cmd:ric},
{cmd:sqrtn}, {cmd:fixed}, or {cmd:ebl}.  Also see
{help bma_glossary##randomg:random {it:g}}.

{phang}
{bf:frequency mean model size}.  See
{help bma_glossary##meanmsize:{it:mean model size}}.

{phang}
{bf:frequency model-size distribution}.  See
{help bma_glossary##msizedist:{it:model-size distribution}}.

{phang}
{bf:frequency PIP}.  See
{help bma_glossary##PIP:{it:posterior inclusion probability (PIP)}}.

{phang}
{bf:frequency PMP}.  See
{help bma_glossary##PMP:{it:posterior model probability (PMP)}}.

{phang}
{bf:fully explored model space}.  See
{help bma_glossary##model_enumeration:{it:model enumeration}}.

{marker fullmspace}{...}
{phang}
{bf:full model space}.
An entire {help bma_glossary##model_space:model space} as defined for a
Bayesian model averaging model.

{marker gprior}{...}
{phang}
{bf:g-prior}, {bf:g-hyperprior}.
A prior for the {it:g} parameter; see
{help bma_glossary##fixedg:{it:random g}} and
{help bma_glossary##randomg:{it:fixed g}}.

{phang}
{bf:grouped predictors}.  See
{help bma_glossary##inoutgroup:{it:in-out group}}.

{marker HPM}{...}
{phang}
{bf:highest probability model (HPM)}.
Model with the highest {help bma_glossary##PMP:posterior model probability}.
{help bma_glossary##clarke2003:Clarke (2003)}, among others, states that the
HPM is the model closest to the data-generating model whether the latter is
in the
{help bma_glossary##visitedmspace:explored model space} or not.  See
{manhelp bmastats_models BMA:bmastats models}.

{phang}
{bf:HPM}.  See
{help bma_glossary##HPM:{it:highest probability model (HPM)}}.

{marker hyperprior}{...}
{phang}
{bf:hyperprior}.
A distribution for a parameter of a prior distribution.  In the context of a
Bayesian model averaging regression, this is a prior distribution for the
{it:g} parameter; see {help bma_glossary##gprior:{it:g}-prior}.

{phang}
{bf:important predictor}.  See
{help bma_glossary##predictor:{it:predictor}}.

{marker inoutgroup}{...}
{phang}
{bf:in-out group}.
A group of predictors that is included in or excluded from a model together
during estimation.  In {helpb bmaregress}, it is specified with the command
in parentheses:

            {cmd:. bmaregress (}{varlist}{cmd:)} ...

{marker inoutpred}{...}
{phang}
{bf:in-out predictor}, {bf:in-out variable}.
A predictor (variable) that is included in or excluded from a model during
estimation.  Also see {help bma_glossary##alwayspred:{it:always predictor}}
and {manhelp bmaregress BMA}.

{marker inoutterm}{...}
{phang}
{bf:in-out term}.
An {help bma_glossary##inoutpred:in-out predictor} ({varname}) or an
{help bma_glossary##inoutgroup:in-out group of predictors}
({varlist}); see {manhelp bmaregress BMA}.

{phang}
{bf:inclusion map}.  See
{help bma_glossary##varmap:{it:variable-inclusion map}}.

{marker incprob}{...}
{phang}
{bf:inclusion probability}.
In the context of a
{help bma_glossary##bma_regression:Bayesian model averaging regression}, a
probability over the considered
{help bma_glossary##model_space:model space} that a predictor is included in a
regression model.  This is known as a marginal inclusion probability.  Also
see {help bma_glossary##jointincprob:{it:joint inclusion probability}} and
{help bma_glossary##PIP:{it:posterior inclusion probability (PIP)}}.

{phang}
{bf:influential predictor}.  See
{help bma_glossary##predictor:{it:predictor}}.

{marker jointincprob}{...}
{phang}
{bf:joint inclusion probability}.
In the context of a
{help bma_glossary##bma_regression:Bayesian model averaging regression}, a
joint probability of inclusion of multiple predictors in a model.  This
probability is defined over the considered
{help bma_glossary##model_space:model space}.  For example, for a pair
of predictors X_1 and X_2 and a model M, a bivariate inclusion
probability is defined as P(X_1 in M,X_2 in M).  If the inclusion of X_1
is independent of X_2, then the bivariate joint probability is simply the
product of the corresponding marginal
{help bma_glossary##incprob:inclusion probabilities},
P(X_1 in M,X_2 in M) = P(X_1 in M) P(X_2 in M).  Similarly, one can define a
joint noninclusion probability as P(X_1 notin M,X_2 notin M).  The other two
joint probabilities of interest are P(X_1 in M,X_2 notin M) and
P(X_1 notin M,X_2 in M).  You can view these four probabilities as
probabilities corresponding to the cross-tabulation of two random binary
indicators I(X_1 in M) and I(X_2 in M), where I() is an indicator
function.  The joint probabilities are used to define various
{help bma_glossary##jointness_measures:jointness measures}.  See
{manhelp bmastats_jointness BMA:bmastats jointness}.

{marker jointinf}{...}
{phang}
{bf:joint inference}.
In the context of Bayesian model averaging, joint inference considers
{help bma_glossary##jointincprob:joint inclusion probabilities} and,
more specifically, various
{help bma_glossary##jointness_measures:jointness measures}.  Also see
{help bma_glossary##marginf:{it:marginal inference}}.

{phang}
{bf:joint noninclusion probability}.  See
{help bma_glossary##jointincprob:{it:joint inclusion probability}}.

{marker jointness}{...}
{phang}
{bf:jointness}.
A tendency of the two predictors to be included in a model together; that is,
if one is included, the other is included too.  Such predictors are known as
{it:complements}, which means that, when included together, they provide
additional information about the outcome.  There are several
{help bma_glossary##jointness_measures:measures} proposed to estimate
jointness; see {manhelp bmastats_jointness BMA:bmastats jointness}.  Also see
{help bma_glossary##disjointness:{it:disjointness}}.

{marker jointness_measures}{...}
{phang}
{bf:jointness measures}.
Jointness measures assess the degree of inclusion dependency between
predictors across the considered
{help bma_glossary##model_space:model space}.  They are
typically defined for a pair of predictors and are based on the
{help bma_glossary##jointincprob:joint inclusion probabilities}.  See
{help bma_glossary##jointness:{it:jointness}} and
{help bma_glossary##disjointness:{it:disjointness}}.  Also see
{manhelp bmastats_jointness BMA:bmastats jointness}.

{marker LPS}{...}
{phang}
{bf:log predictive-score (LPS)}.
The negative of the log of the posterior predictive density evaluated at an
observation.  It is often used to evaluate the model's predictive performance.
The smaller the LPS, the better the predictive performance.  Also see
{help bma_glossary##entropy:{it:entropy}} and
{manhelp bmastats_lps BMA:bmastats lps}.

{phang}
{bf:LPS}.  See
{help bma_glossary##LPS:{it:log predictive-score (LPS)}}.

{marker marginf}{...}
{phang}
{bf:marginal inference}.
In the context of Bayesian model averaging, marginal inference explores
individual characteristics of predictors such as
{help bma_glossary##PIP:posterior inclusion probability}.  Also see
{help bma_glossary##jointinf:{it:joint inference}}.

{phang}
{bf:MC3}.  See
{help bma_glossary##MC3:{it:Markov chain Monte Carlo model composition (MC3) algorithm}}.

{marker MC3}{...}
{phang}
{bf:Markov chain Monte Carlo model composition (MC3) algorithm},
{bf:MC3 sampling}.
MC3 ({help bma_glossary##madiganyork1995:Madigan and York 1995})
is a stochastic algorithm used in Bayesian model averaging to sample models
from their posterior distribution over the model space.  It explores discrete
model spaces formed by subsets of potential predictors by changing one
variable, or group of variables, at a time.  See {manhelp bmaregress BMA}.

{phang}
{bf:MCMC model sample}.  See 
{help bma_glossary##model_sample:{it:model sample}}.

{phang}
{bf:MCMC model parameter sample}.  See
{help bma_glossary##modelparam_sample:{it:model parameter sample}}.

{marker meanmsize}{...}
{phang}
{bf:mean model size}.
The mean of the {help bma_glossary##msizedist:model-size distribution}.
In the Bayesian model averaging context, there are prior and posterior mean
{help bma_glossary##model_size:model sizes}.  The prior mean model size
is the mean of the prior model-size distribution.  The posterior mean model
size is the mean of the posterior model-size distribution.  Posterior mean
model size can be computed by using analytical or frequency
{help bma_glossary##PMP:posterior model probability}, in which case it
is referred to as, respectively, the analytical or frequency posterior mean
model size.  The prior mean model size is always computed analytically, but in
cases when the model space is not explored
{help bma_glossary##model_enumeration:fully}, it is conditional on the
{help bma_glossary##visitedmspace:visited models}.  It is often compared
with the posterior mean model size to evaluate the impact of the data on the
prior assumption about the model size.
See {manhelp bmastats_msize BMA:bmastats msize}.

{marker MPM}{...}
{phang}
{bf:median probability model (MPM)}.
The MPM is a model that includes only influential predictors, predictors
with {help bma_glossary##PIP:posterior inclusion probability} of 0.5 or
above.  See {manhelp bmastats_models BMA:bmastats models}.

{marker model_averaging}{...}
{phang}
{bf:model averaging}.
In statistics, model averaging is an inferential technique that estimates a
quantity of interest by a weighted average of individual model estimates over
a {help bma_glossary##model_space:space} of candidate models.  The
weights are chosen according to various criteria with the aim of achieving
certain asymptotic properties or improving prediction performance.  Also see
{help bma_glossary##BMA:{it:Bayesian model averaging (BMA)}}.

{marker model_distribution}{...}
{phang}
{bf:model distribution}.
In the Bayesian model averaging context, a model is viewed as a random
quantity and thus has a distribution.  This distribution is defined by
{help bma_glossary##model_probability:model probabilities}.  There are
prior and posterior model distributions.  A prior model distribution is a
(discrete) distribution defined over the
{help bma_glossary##model_space:model space} and assumed for a model
before observing the data.  A posterior model distribution is a distribution
of the model after observing the data given the assumed prior model
distribution.

{pmore}
A prior model distribution represents an assumption about a model before
observing the data.  Common choices include a uniform prior on the
{help bma_glossary##model_size:model size} and a uniform prior on the
model space.  The former assigns an equal probability to a model of any size.
The latter assigns the same probability 1/|M| to each model M,
where |M| is the total number of models in the model space M.

{pmore}
A posterior model distribution reflects the effect of the observed data
on the prior assumption.  The estimation of a posterior model distribution is
at the heart of Bayesian model averaging.

{marker model_enumeration}{...}
{phang}
{bf:model enumeration}.
A full enumeration of the model space.  In the regression framework with p
predictors, model enumeration considers all 2^p models formed by
including or excluding each of the p predictors.  Enumeration is feasible
only with a moderate number of predictors.  In {helpb bmaregress}, model
enumeration is available only when p {ul:<} 24.  If p {ul:<} 12,
{cmd:bmaregress} uses model enumeration automatically.  For 12 < p {ul:<} 24,
you can use the {cmd:enumeration} option to perform model enumeration.
Also see {help bma_glossary##model_sampling:{it:model sampling}}.

{marker modelparam_sample}{...}
{phang}
{bf:model parameter sample}.
A Markov chain Monte Carlo sample from the posterior distribution of a model
parameter.  In a Bayesian model averaging regression, model parameters are the
regression coefficients, the intercept, and the error variance.  The posterior
samples for these parameters are generated by the {cmd:bmacoefsample} command;
see {manhelp bmacoefsample BMA}.

{marker model_posterior}{...}
{phang}
{bf:model posterior}.  See
{help bma_glossary##model_distribution:{it:posterior model distribution}}.

{marker model_prior}{...}
{phang}
{bf:model prior}.  See
{help bma_glossary##model_distribution:{it:prior model distribution}}.

{marker model_probability}{...}
{phang}
{bf:model probability}.
In the context of Bayesian model averaging, a model M is viewed as a
discrete random variable defined on a
{help bma_glossary##model_space:model space} M with a
probability 0 {ul:<} P(M) {ul:<} 1, such that sum_{M^*in{M}} P(M^*) = 1.
Model probabilities P(M)'s define a
{help bma_glossary##model_distribution:model distribution}.  Prior model
probabilities P(M)'s define a prior
{help bma_glossary##model_distribution:model distribution}.  Posterior
model probabilities P(M|by)'s, model probabilities given the observed
outcome (by), define a posterior model distribution; also see
{help bma_glossary##PMP:{it:posterior model probability (PMP)}}.

{marker model_sample}{...}
{phang}
{bf:model sample}.
A Markov chain Monte Carlo sample from a posterior
{help bma_glossary##model_distribution:model distribution}, estimated
by the {help bma_glossary##MC3:MC3 algorithm}.  Also see
{help bma_glossary##PMP:{it:posterior model probability (PMP)}}.

{marker model_sampling}{...}
{phang}
{bf:model sampling}.
Simulation of a Markov chain Monte Carlo
{help bma_glossary##model_sample:model sample}.  See
{manhelp bmaregress BMA}.

{marker model_size}{...}
{phang}
{bf:model size}.
The number of predictors in the model, typically ignoring the constant term.
For a model M, the model size is commonly denoted as |M|.  See
{manhelp bmastats_msize BMA:bmastats msize} and 
{manhelp bmagraph_msize BMA:bmagraph msize}.

{marker model_space}{...}
{phang}
{bf:model space}.
A set of models considered for
{help bma_glossary##model_averaging:model averaging}.  In a regression
setting, the model space includes 2^p distinct models, which correspond
to all possible combinations of inclusions and exclusions of p predictors.
In the presence of {help bma_glossary##alwayspred:always predictors}
p_a, the model space contains 2^{p-p_a} models.  In the presence of
{help bma_glossary##inoutgroup:groups} of predictors, an entire group
is considered as one predictor in the definition of the model space.
Depending on the context, the model space can sometimes imply the
{help bma_glossary##visitedmspace:visited model space}.

{marker model_uncertainty}{...}
{phang}
{bf:model uncertainty}.
Model uncertainty can be defined in many ways.  In a regression setting, model
uncertainty is uncertainty associated with the inclusion of predictors in a
regression model.  With p predictors, there are 2^p possible models.  In
this case, model uncertainty is defined with respect to these 2^p models.

{marker msizedist}{...}
{phang}
{bf:model-size distribution}.
In the Bayesian model averaging context, a model is viewed as a random
quantity.  Its {help bma_glossary##model_size:model size} is random too
and thus has a distribution.  There are prior and posterior model-size
distributions.  The prior model-size distribution represents an assumption
about the model size before observing the data.  The posterior model-size
distribution reflects the effect of the observed data on this prior
assumption.  It is useful to explore these distributions to evaluate the
presumed and observed complexity of a Bayesian model averaging model.

{pmore}
The posterior model-size distribution can be computed by using the analytical
or frequency {help bma_glossary##PMP:posterior model probability}, in
which case it is referred to as, respectively, the analytical or frequency
posterior model-size distribution.  The prior model-size distribution is
always computed analytically, but when the model space is not explored
{help bma_glossary##model_enumeration:fully}, it is conditional on the
{help bma_glossary##visitedmspace:visited models}.  A beta-binomial
distribution with shape parameters of one is commonly used as a noninformative
prior for the model size.  This is the default used by {helpb bmaregress}.
See {manhelp bmagraph_msize BMA:bmagraph msize} and
{manhelp bmastats_msize BMA:bmastats msize}.

{marker MMC3}{...}
{phang}
{bf:modified MC3}.
A Markov chain Monte Carlo sampling algorithm used by {helpb bmaregress} in
the case of a random {it:g}.  It uses the {help bma_glossary##MC3:MC3}
algorithm to sample from the model space and an adaptive Metropolis-Hastings
algorithm to sample the {it:g} parameter.  See
{mansection BMA bmaregressMethodsandformulas:{it:Methods and formulas}} of
{bf:[BMA] bmaregress}.

{phang}
{bf:MPM}.  See
{help bma_glossary##MPM:{it:median probability model (MPM)}}.

{marker nonincprob}{...}
{phang}
{bf:noninclusion probability}.
The complementary probability of the
{help bma_glossary##incprob:inclusion probability}.

{phang}
{bf:PIP}.  See
{help bma_glossary##PIP:{it:posterior inclusion probability (PIP)}}.

{phang}
{bf:PMP}.  See
{help bma_glossary##PMP:{it:posterior model probability (PMP)}}.

{phang}
{bf:posterior coefficient sample}.  See
{help bma_glossary##modelparam_sample:{it:model parameter sample}}.

{marker posterior}{...}
{phang}
{bf:posterior distribution}.
In a Bayesian model averaging regression, there is a posterior distribution of
models and parameter {it:g}, which is estimated or simulated by
{helpb bmaregress}.  There is also a posterior distribution of model
parameters, which is simulated by {helpb bmacoefsample} after {cmd:bmaregress}
and defined as a mixture of the conditional posterior distributions given a
model weighted by the {help bma_glossary##PMP:posterior model probability}.

{marker PIP}{...}
{phang}
{bf:posterior inclusion probability (PIP)}.
PIP is the probability that a predictor is included in a model computed
over the model space given the observed data and a
{help bma_glossary##model_probability:prior model probability}.  PIP is used
as a measure of the predictor's importance.  Often, predictors with PIP of
0.5 or above are considered important predictors.  Analytical and frequency
PIPs are computed based on the respective analytical or frequency
{help bma_glossary##PMP:posterior model probabilities}.  See
{manhelp bmaregress BMA} and {manhelp bmastats_pip BMA:bmastats pip}.

{marker postmsizemean}{...}
{phang}
{bf:posterior mean model size}.  See
{help bma_glossary##meanmsize:{it:mean model size}}.

{phang}
{bf:posterior model distribution}.  See
{help bma_glossary##model_distribution:{it:model distribution}}.

{phang}
{bf:posterior model parameter sample}.  See
{help bma_glossary##modelparam_sample:{it:model parameter sample}}.

{marker PMP}{...}
{phang}
{bf:posterior model probability (PMP)}.
PMP is a {help bma_glossary##model_probability:model probability}
after observing the data with respect to the considered
{help bma_glossary##model_space:model space} and given the assumed
prior model probability.  Consider a model M from a model space M and
an observed outcome (by).  Let P(M) be a prior model probability,
f(by|M) be the density of (by) given M, and f(by) be the marginal
density of (by).  Then, using the Bayes formula, PMP is defined as

            P(M|by)= {f(by|M)P(M)}/{f(by)}

{pmore}
Analytical PMP is computed by using the analytical expressions, which are
available only with a {help bma_glossary##fixedg:fixed {it:g}}.  Frequency
PMP is computed from a Markov chain Monte Carlo
{help bma_glossary##model_sample:model sample}, which is available with
a {help bma_glossary##randomg:random {it:g}} or with a fixed {it:g} when
{helpb bmaregress}'s {cmd:sampling} option is specified or implied.  See
{manhelp bmastats_models BMA:bmastats models} and
{manhelp bmagraph_pmp BMA:bmagraph pmp}.

{phang}
{bf:posterior model sample}.  See
{help bma_glossary##model_sample:{it:model sample}}.

{phang}
{bf:posterior model-size distribution}.  See
{help bma_glossary##msizedist:{it:model-size distribution}}.

{marker pnp}{...}
{phang}
{bf:posterior noninclusion probability}, {bf:1 - PIP}.
The complementary probability of the
{help bma_glossary##PIP:posterior inclusion probability}.  This is the
probability mass at zero in a mixture posterior distribution of a regression
coefficient.  See {manhelp bmagraph_coefdensity BMA:bmagraph coefdensity}.

{marker predictor}{...}
{phang}
{bf:predictor}, {bf:predictor variable}.
A variable used to predict an outcome or included in a model for the outcome.
In the Stata context, this can be an existing variable in the dataset, or it
can be a virtual variable, as described in {help fvvarlist}, corresponding to
a level of a factor variable or to an interaction term.  In a regression
context, predictor refers to any term in the specification of a regression
function.  A predictor with a high
{help bma_glossary##PIP:posterior inclusion probability} (PIP), typically 0.5
or above, is considered an important predictor. A predictor with a lower PIP,
typically less than 0.5, is considered a weak predictor. By default,
{helpb bmaregress} does not report predictors with PIP less than 0.01.

{marker predmap}{...}
{phang}
{bf:predictor-inclusion map}.  See
{help bma_glossary##varmap:{it:variable-inclusion map}}.

{marker priormsizemean}{...}
{phang}
{bf:prior mean model size}.  See
{help bma_glossary##meanmsize:{it:mean model size}}.

{phang}
{bf:prior model distribution}.  See
{help bma_glossary##model_distribution:{it:model distribution}}.

{phang}
{bf:prior model probability}.  See
{help bma_glossary##model_probability:{it:model probability}}.

{phang}
{bf:prior model-size distribution}.  See
{help bma_glossary##msizedist:{it:model-size distribution}}.

{marker randomg}{...}
{phang}
{bf:random g}, {bf:random-g case}.
A case when a random value is used for the {it:g} parameter of a
{help bma_glossary##zgprior:Zellner's {it:g}-prior}.  This is the case when
{it:g} is assumed to follow a distribution,
{help bma_glossary##hyperprior:hyperprior}, and one of the following
hyperpriors is specified in the {cmd:gprior()} option of
{helpb bmaregress}: {cmd:betashrink}, {cmd:betabench}, {cmd:hyperg},
{cmd:hypergn}, {cmd:zsiow}, or {cmd:robust}.  Also see
{help bma_glossary##fixedg:{it:fixed g}}.

{phang}
{bf:regression, Bayesian model averaging}.  See
{help bma_glossary##bma_regression:{it:Bayesian model averaging (BMA) regression}}.

{phang}
{bf:regression coefficient sample}.  See
{help bma_glossary##modelparam_sample:{it:model parameter sample}}.

{marker sampcorr}{...}
{phang}
{bf:sampling correlation}.
A correlation between the analytical
{help bma_glossary##PMP:posterior model probability} (PMP) and the frequency
PMP.  {helpb bmaregress} reports it in the header when Markov chain Monte
Carlo sampling is used.  The sampling correlation is used to assess Markov
chain Monte Carlo convergence.  The closer it is to unity, the better.  With a
{help bma_glossary##randomg:random {it:g}}, when the analytical PMP is not
available, the sampling correlation is computed as a correlation between the
harmonic-mean estimator of the analytical PMP and the frequency PMP.  See
{mansection BMA bmaregressRemarksandexamplesConvergenceofBMA:{it:Convergence of BMA}}.

{marker shrinkage}{...}
{phang}
{bf:shrinkage}, {bf:shrinkage factor}, {bf:shrinkage parameter}.
Shrinkage is defined as {it:g}/({it:g} + 1), where {it:g} is the parameter of
a {help bma_glossary##zgprior:Zellner's {it:g}-prior}.  The smaller this value,
the more the coefficients are shrunk toward zero.

{phang}
{bf:strong predictor}.
See {help bma_glossary##predictor:{it:predictor}}.

{marker substitutes}{...}
{phang}
{bf:substitutes}.  See
{help bma_glossary##disjointness:{it:disjointness}}.

{marker varsumm}{...}
{phang}
{bf:variable-inclusion summary}, {bf:predictor-inclusion summary}.
A summary of the inclusion or exclusion of a predictor in a model.
{cmd:bmastats models} provides this information in a tabular format with a
column for each model and with a row for each predictor.  Predictors that are
included in the model are marked with an {cmd:x} in the corresponding row.
For brevity, predictors with
{help bma_glossary##PIP:posterior inclusion probability} less
than 0.01 are not displayed.  Also see
{help bma_glossary##varmap:{it:variable-inclusion map}} for the
graphical representation.  See {manhelp bmastats_models BMA:bmastats models}.

{marker varmap}{...}
{phang}
{bf:variable-inclusion map}.
A bar graph that plots models and their
{help bma_glossary##CPMP:cumulative posterior model probability} on the
{it:x} axis and the predictors on the {it:y} axis.  The bars of this graph
represent coefficients.  The signs of the coefficients are distinguished by
color.  For instance, {cmd:bmagraph varmap} uses blue for positive
coefficients, red for negative coefficients, and gray for zero coefficients of
predictors that were not included in a model.  Also see
{help bma_glossary##varsumm:{it:variable-inclusion summary}} for the tabular
representation.  See {manhelp bmagraph_varmap BMA:bmagraph varmap}.

{marker visitedmspace}{...}
{phang}
{bf:visited model space}, {bf:visited models}.
A subset of models from a {help bma_glossary##model_space:model space}
considered or "visited" by a Markov chain Monte Carlo sampling algorithm.
With {help bma_glossary##model_enumeration:model enumeration}, the
visited model space is the same as the
{help bma_glossary##fullmspace:full model space}.

{phang}
{bf:weak predictor}.  See
{help bma_glossary##predictor:{it:predictor}}.

{marker zgprior}{...}
{phang}
{bf:Zellner's} {it:g}{bf:-prior}.
A prior assumed for regression coefficients in a Bayesian model averaging
regression.  The {it:g} parameter controls the shrinkage of the coefficients
toward zero.  It can be {help bma_glossary##fixedg:fixed} or
{help bma_glossary##randomg:random}.  Large {it:g}-values mean less
shrinkage.  In general, the larger the values of {it:g}, the more similar the
Bayesian model averaging results are to the standard regression results.  See
{manhelp bmaregress BMA}.


{marker references}{...}
{title:References}

{marker clarke2003}{...}
{phang}
Clarke, B. 2003. Comparing Bayes model averaging and stacking when model
approximation error cannot be ignored.
{it:Journal of Machine Learning Research} 4: 683-712.

{marker madiganyork1995}{...}
{phang}
Madigan, D., and J. York. 1995. Bayesian graphical models for discrete data.
{it:Journal of Statistical Review} 63: 215-232.
{browse "https://doi.org/10.2307/1403615"}.
{p_end}
