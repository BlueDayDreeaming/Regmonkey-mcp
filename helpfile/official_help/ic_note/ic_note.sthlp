{smcl}
{* *! version 1.3.0  15mar2022}{...}
{vieweralsosee "[R] IC note" "mansection R ICnote"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] estat ic" "help estat ic"}{...}
{vieweralsosee "[R] estimates stats" "help estimates_stats"}{...}
{viewerjumpto "Description" "ic note##description"}{...}
{viewerjumpto "Links to PDF documentation" "ic_note##linkspdf"}{...}
{p2colset 1 16 18 2}{...}
{p2col:{bf:[R] IC note} {hline 2}}Calculating and interpreting information
criteria{p_end}
{p2col:}({mansection R ICnote:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
This entry discusses a statistical issue that arises when using the Bayesian
(BIC), consistent Akaike's (CAIC), and corrected Akaike's (AICc) information
criteria to compare models.

{pstd}
Stata calculates BIC, CAIC, and AICc using {it:N} = {cmd:e(N)}, unless
{cmd:e(N_ic)} has been set; in that instance, it uses {it:N} = {cmd:e(N_ic)}.
For example, choice-model {helpb cm} commands set {cmd:e(N_ic)} to the number
of cases because these commands use a data arrangement in which multiple Stata
observations represent a single statistical observation, which is called a
case.

{pstd}
Sometimes, it would be better if a different {it:N} than {cmd:e(N)} were used.
Commands that calculate BIC, CAIC, and AICc have an {cmd:n()} option, allowing
you to specify the {it:N} to be used.

{pstd}
In summary, 

{p 8 11 2}
1. if you are comparing results estimated by the same estimation command,
    using the default BIC, CAIC, or AICc calculation is probably fine.  There
    is an issue, but most researchers would ignore it.

{p 8 11 2}
2. if you are comparing results estimated by different estimation commands,
    you need to be on your guard.

{p 11 14 2}
    a. If the different estimation commands share the same definitions of
        observations, independence, and the like, you are back to case 1.

{p 11 14 2}
     b. If they differ in these regards, you need to think about the value 
         of {it:N} that should be used.
         For example, {helpb logit} and {helpb xtlogit} differ in that 
         the former assumes independent observations and the latter, 
         independent panels.

{p 11 14 2}
     c. If estimation commands differ in the events being used over which 
	 the likelihood function is calculated, the information criteria may
	 not be comparable at all.  We say information criteria because this
	 would apply equally to the Akaike information criterion (AIC) and its
	 possible extensions AICc and CAIC, as well as to the BIC.  For
	 instance, {helpb streg} and {helpb stcox} produce such incomparable
	 results. The events used by {cmd:streg} are the actual survival
	 times, whereas the events used by {cmd:stcox} are failures within
	 risk pools, conditional on the times at which failures occurred.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R ICnoteRemarksandexamples:Remarks and examples}

        {mansection R ICnoteMethodsandformulas:Methods and formulas}

{pstd}
The above sections are not included in this help file.
{p_end}
