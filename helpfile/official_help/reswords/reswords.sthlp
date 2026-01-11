{smcl}
{* *! version 1.1.0  01jun2023}{...}
{findalias asfrnames}{...}
{title:Title}

{title:{findalias frnames}}

{pstd}
A name is a sequence of one to 32 letters ({cmd:A}-{cmd:Z} and 
{cmd:a}-{cmd:z}), digits ({cmd:0}-{cmd:9}), and underscores ({cmd:_}). 

{pstd}
Programmers: Local macro names can have no more than 31 characters in the
name; see {findalias frlocal}.

{pstd}
Stata reserves the following names:

        {cmd:alias}       {cmd:_n}          {cmd:_r_lb}
        {cmd:_all}        {cmd:_N}          {cmd:_r_p}
        {cmd:_b}          {cmd:_pi}         {cmd:_r_se}
        {cmd:byte}        {cmd:_pred}       {cmd:_r_ub}
        {cmd:_coef}       {cmd:_r_b}        {cmd:_r_z}
        {cmd:_cons}       {cmd:_rc}         {cmd:_se}
        {cmd:double}      {cmd:_r_ci}       {cmd:_skip}
        {cmd:float}       {cmd:_r_cri}      {cmd:str}{it:#}
        {cmd:if}          {cmd:_r_crlb}     {cmd:strL}
        {cmd:in}          {cmd:_r_crub}     {cmd:using}
        {cmd:int}         {cmd:_r_df}       {cmd:with}
	{cmd:long}

{pstd}
You may not use these reserved names for your variables.  

{pstd}
The first character of a name must be a letter or an underscore.  We
recommend, however, that you not begin your variable names with an underscore.
All of Stata's built-in variables begin with an underscore, and we reserve the
right to incorporate new {it:_variables} freely.

{pstd}
Stata respects case; that is, {cmd:myvar}, {cmd:Myvar}, and {cmd:MYVAR} are
three distinct names.

{pstd}
Most objects in Stata -- not just variables -- follow this naming convention.
{p_end}
