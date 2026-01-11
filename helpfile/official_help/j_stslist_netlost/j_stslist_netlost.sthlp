{smcl}
{* *! version 1.0.0  09nov2020}{...}
{vieweralsosee "[ST] sts list" "mansection ST stslist"}{...}

{title:What is net lost, and why is it sometimes negative?}

{pstd}
Net lost is defined as the number lost or censored minus the number who
entered.  {helpb sts list} reports net lost instead of the number lost (in the
fourth column) with complicated survival data -- data with delayed entry
or gaps or, more generally, with multiple records per subject.

{pstd}
The notion of "lost" can mean many things with complicated survival data.  A
subject may be truly lost at time t, or the subject may leave at time t only
to reenter at time t+1 with a different value of covariates.  And there are
other possibilities.

{pstd}
In such cases, net lost represents the number really lost if there are no gaps
or delayed entry.  For instance, if there are three subjects lost at time t but
three more enter, no one is lost time t, and net lost properly reflects this.
Consequently, if more subjects enter at time t than are lost, net lost will be
negative, meaning a gain in the number of subjects.

{pstd}
You can specify the {cmd:enter} option to report both the pure number lost and
the number who entered instead of a single net lost, but the pure number lost
should be interpreted in combination with the number who entered.  In our
example, the pure number lost is three, but because three subjects enter, the
actual number lost is zero.

{pstd}
See {mansection ST stsRemarksandexamplesCountingthenumberlosttocensoring:{it:Counting the number lost to censoring}} in {bf:[ST] sts}.
{p_end}
