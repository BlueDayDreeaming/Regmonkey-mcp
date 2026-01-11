{smcl}
{* *! version 1.0.0  22aug2022}{...}
{vieweralsosee "[ST] stset" "mansection ST stset"}{...}
{title:if() versus if exp}

{pstd}
Both the {cmd:if} {it:exp} qualifier and the {cmd:if(}{it:exp}{cmd:)} option
select records for which {it:exp} is true.  We strongly recommend specifying
the {cmd:if()} option in preference to the {cmd:if} {it:exp} qualifier.  They
differ in that the {cmd:if} {it:exp} qualifier removes data from consideration
before calculating beginning and ending times and other quantities as well.
The {cmd:if()} option, on the other hand, sets the restriction after all
derived variables are calculated.

{pstd}
The only reason to specify the {cmd:if} {it:exp} qualifier is to ignore errors
in the data—observations that would confuse {helpb stset} and
{helpb streset}—without actually dropping the offending observations from the
dataset.

{pstd}
You specify the {cmd:if()} option to exclude observations that
are not themselves errors.  Specifying {cmd:if()} yields the same result as
specifying {cmd:if} {it:exp} on the subsequent st commands after the dataset
has been {cmd:stset}.

{pstd}
For more details, see
{mansection ST stsetRemarksandexamplesif()versusifexp:{it:if() versus if exp}} in {bf:[ST] stset}.
{p_end}
