{smcl}
{* *! version 1.0.0  05apr2023}{...}
{vieweralsosee "[BMA] bmastats jointness" "mansection BMA bmastats jointness"}{...}
{title:Jointness as a measure of variable-inclusion dependence}

{pstd}
Jointness assesses the tendency of two covariates to be included together or
exclusively across the model space.  Below, we provide the thresholds for the
Doppelhofer{ch_endash}Weeks and Ley{ch_endash}Steel measures.

{pstd}
{bf:Thresholds for the Doppelhofer{ch_endash}Weeks measure}

{p2col 11 35 40 17:DW}Interpretation{p_end}
{p2line 10 17}
{p2col 11 35 40 17:{bind:(-infinity, -2)}}{bind:Strong disjointness}{p_end}
{p2col 11 35 40 17:{bind:[-2, -1)}}{bind:Significant disjointness}{p_end}
{p2col 11 35 40 17:{bind:[-1, 1]}}{bind:Independent inclusion}{p_end}
{p2col 11 35 40 17:{bind:(1, 2]}}{bind:Significant jointness}{p_end}
{p2col 11 35 40 17:{bind:(2, infinity)}}{bind:Strong jointness}{p_end}
{p2line 10 17}


{pstd}
{bf:Thresholds for Ley{ch_endash}Steel measures}

{col 11}LS2{col 28}LS1*{col 45}Interpretation
{p2line 10 7}
{col 11}{bind:[0, 0.01)}{col 28}{bind:[0, 0.01)}{col 45}Decisive disjointness
{col 11}{bind:[0.01, 0.03)}{col 28}{bind:[0.01, 0.03)}{col 45}Very strong disjointness
{col 11}{bind:[0.03, 0.1)}{col 28}{bind:[0.03, 0.09)}{col 45}Strong disjointness
{col 11}{bind:[0.1, 0.22)}{col 28}{bind:[0.09, 0.18)}{col 45}Favorable disjointness
{col 11}{bind:[0.22, 3)}{col 28}{bind:[0.18, 0.75)}{col 45}Independent inclusion
{col 11}{bind:[3, 10)}{col 28}{bind:[0.75, 0.91)}{col 45}Favorable jointness
{col 11}{bind:[10, 30)}{col 28}{bind:[0.91, 0.97)}{col 45}Strong jointness
{col 11}{bind:[30, 100)}{col 28}{bind:[0.97, 0.99)}{col 45}Very strong jointness
{col 11}{bind:[100, infinity)}{col 28}{bind:[0.99, 1]}{col 45}Decisive jointness
{p2line 10 7}
{col 11}* rounded to 0.01 based on LS1 = LS2/(1 + LS2)


{pstd}
{bf:Thresholds for Yule's Q and modified Yule's Q measures}

{pstd}
The values of Q above 0.7 suggest very strong jointness, and the values less
than -0.7 suggest very strong disjointness.  The values close to 0 
{bind:(-0.3 < Q < 0.3)} suggest independent inclusion.
{p_end}
