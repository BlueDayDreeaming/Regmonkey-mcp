{smcl}
{* *! version 1.0.0  15apr2023}{...}
{vieweralsosee "[BMA] bmastats jointness" "mansection BMA bmastatsjointness"}{...}
{title:Some jointness measures undefined in bmastats jointness}

{pstd}
There are cases when jointness measures are not defined.
{helpb bmastats jointness} reports a missing value in those cases for the
corresponding pair of variables.  Below, we list, separately for each type of
jointness measure, the conditions under which the measures are defined.
Jointness measures are defined for a pair of two different variables, {it:x1}
and {it:x2}.

{pstd}
{bf:Doppelhofer and Weeks jointness measure} is defined when there is at least
one model in each of the following four cases:{p_end}
{pmore}1. Both {it:x1} and {it:x2} are included.{p_end}
{pmore}2. Both {it:x1} and {it:x2} are excluded.{p_end}
{pmore}3. {it:x1} is included but {it:x2} is excluded.{p_end}
{pmore}4. {it:x1} is excluded but {it:x2} is included.{p_end}

{pstd}
{bf:Ley and Steel (type 1) jointness measure} is defined if not all models
that include {it:x1} also include {it:x2} and vice versa.{p_end}

{pstd}
{bf:Ley and Steel (type 2) jointness measure} is defined if there is a model
that includes {it:x1} but not {it:x2} or vice versa.{p_end}

{pstd}
{bf:Yule's Q measure of jointness} is defined if at least one of the following
two conditions is satisfied:{p_end}
{p 8 11 2}1. There is a model that includes both {it:x1} and {it:x2}, and there
is a model that excludes both {it:x1} and {it:x2}.{p_end}
{p 8 11 2}2. There is a model that includes {it:x1} and excludes {it:x2}, and
there is a model that includes {it:x2} and excludes {it:x1}.{p_end}

{pstd}
{bf:Modified Yule's Q measure of jointness} is always defined when it is
available.  This measure is available with sampling methods when you also 
specify the {cmd:frequency} option to perform computations based on 
Markov chain Monte Carlo frequency-based estimates of posterior model
probabilities.{p_end}
