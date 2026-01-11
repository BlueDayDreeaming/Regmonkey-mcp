{smcl}
{* *! version 1.0.3  04feb2023}{...}
{vieweralsosee "[CAUSAL] didregress" "mansection CAUSAL didregress"}{...}
{title:Heterogeneous treatment timing}

{pstd}
Treatment effects might differ 
for groups treated at different points in time. When you use 
{cmd:xtdidregress}, you assume the treatment effect is the same 
regardless of the time of treatment. If you believe the treatment 
effect is not homogeneous because of the different treatment timings, 
consider using {cmd:xthdidregress} instead of {cmd:xtdidregress}.
{p_end}
