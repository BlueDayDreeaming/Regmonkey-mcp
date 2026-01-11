{smcl}
{* *! version 1.0.0  05apr2023}{...}
{vieweralsosee "[BMA] bmaregress" "mansection BMA bmaregress"}{...}
{title:How do I interpret BMA coefficients in bmaregress?}

{pstd}
{helpb bmaregress} reports model-averaged estimates for the coefficients.  The
averaging is appropriate for parameters that have the same interpretation in
all visited models, such as the intercept (after centering) and the error
variance.  But the interpretation of (partial) regression coefficients depends
on the predictors included in the model and may change when the included
predictors change.  This is not an issue for a simple linear regression or
when the predictors are orthogonal.  But you should be careful with the
interpretation of the BMA results as partial regression coefficients if the
orthogonality does not hold.  See
{mansection BMA bmaregressRemarksandexamplesInterpretationofBMAregressioncoefficients:{it:Interpretation of BMA regression coefficients}} in {manlink BMA bmaregress}.
{p_end}
