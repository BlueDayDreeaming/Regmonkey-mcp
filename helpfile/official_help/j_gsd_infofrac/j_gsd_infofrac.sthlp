{smcl}
{* *! version 1.0.0  05apr2023}{...}
{vieweralsosee "[ADAPT] gsdesign" "mansection ADAPT gsdesignRemarksandexamplesex1"}{...}
{title:Spacing of looks in a group sequential design}

{pstd}
By default, {cmd:gsdesign} rounds sample sizes up to whole numbers, which can
cause the information fraction attained to differ from the information
fraction requested.  For fractional sample sizes that produce the requested
information fraction, specify option {bf:nfractional}.  See 
{mansection ADAPT gsdesignRemarksandexamplesex1:example 1} in 
{it:Remarks and examples} of {bf:[ADAPT] gsdesign} for a demonstration.
{p_end}
