{smcl}
{* *! version 1.0.1  01mar2023}{...}
{vieweralsosee "[ST] stintcox" "mansection ST stintcox"}{...}
{title:Missing values in option status() of command stintcox}

{pstd}
When you specify option {cmd:statussysmissok} with {helpb stintcox}, 
{help missing_values:system missing values} ({cmd:.}) in the event-time
variable {it:statusvar} specified in option {opt status()} have a special
meaning.  The observations with system missing {it:statusvar} are excluded
from the calculations used to determine the event-time intervals and censoring
types of the corresponding subjects.  But these observations are still used
during estimation to provide covariate values at the specified examination
times.  If you have observations that you need to exclude from all
computations, use {help missing_values:extended missing values} for those
observations.

{pstd}
Option {cmd:statussysmissok} can be useful to create time-varying covariates 
in a multiple-record-per-subject format; see
{mansection ST stintcoxRemarksandexamplesSingle-versusmultiple-recordinterval-censoreddataformats:{it:Single- versus multiple-record interval-censored data formats}}
in {bf:[ST] stintcox}.
{p_end}
