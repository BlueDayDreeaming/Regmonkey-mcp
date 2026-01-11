{smcl}
{* *! version 1.1.0  23mar2023}{...}
{vieweralsosee "[CAUSAL] teffects" "mansection CAUSAL teffects"}{...}
{vieweralsosee "[CAUSAL] teffects intro" "mansection CAUSAL teffectsintro"}{...}
{vieweralsosee "[CAUSAL] teffects intro advanced" "mansection CAUSAL teffectsintroadvanced"}{...}
{viewerjumpto "Description" "did_intro##description"}{...}
{viewerjumpto "Links to PDF documentation" "did_intro##linkspdf"}{...}
{p2colset 1 23 25 2}{...}
{p2col:{bf:[CAUSAL] DID intro} {hline 2}}Introduction to difference-in-differences
estimation{p_end}
{p2col:}({mansection CAUSAL DIDintro:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Difference in differences (DID) is a method to estimate the average effect of
a treatment on those who receive the treatment.  The method can be applied to
two types of observational data: repeated cross-sections, in which different
individuals are observed at different time points, and panel data,  in which
the same individuals are observed over time.  We provide commands that estimate
the average treatment effect on the treated (ATET).  The effect may be the
same for all (homogeneous) or may differ across time and across groups
(heterogeneous).  {helpb didregress} and {helpb xtdidregress} are for
homogeneous treatment effects; {helpb hdidregress} and {helpb xthdidregress}
are for heterogeneous treatment effects.

{pstd}
{cmd:didregress} and {cmd:xtdidregress} estimate the ATET of a binary or
continuous treatment on a continuous outcome by fitting a linear model with
time fixed effects and group or panel fixed effects.  These commands also
estimate difference in difference in differences (DDD), in which we augment
the DID framework to include additional control groups to obtain the ATET.

{pstd}
{cmd:hdidregress} and {cmd:xthdidregress} estimate ATETs that vary over time
and over treatment cohorts.  Treatment cohorts are groups that are subject to
intervention at different points in time.  As in the homogeneous case, we can
fit a linear model with time fixed effects and group or panel fixed effects,
but we also incorporate interactions of the treatment with time and treatment
cohorts.  We fit these models using the two-way fixed-effects (TWFE)
estimator.  {cmd:hdidregress} and {cmd:xthdidregress} additionally allow for
regression adjustment (RA), inverse-probability weighting (IPW), and augmented
inverse-probability weighting (AIPW) to estimate the ATETs.  See
{mansection CAUSAL teffectsintro:[CAUSAL] teffects intro} for a discussion of
RA, AIPW, and IPW estimators.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection CAUSAL DIDintroRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.
{p_end}
