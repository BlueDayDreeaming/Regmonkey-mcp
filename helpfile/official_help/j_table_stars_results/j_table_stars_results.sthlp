{smcl}
{* *! version 1.0.0  22jan2021}{...}
{vieweralsosee "[R] table" "mansection R table"}{...}
{title:Specifying stars representing statistical significance}

{pstd}
When adding stars to a table, we must identify the result on which
the star labels (number of stars) are to be determined by specifying
the name of the result in the {cmd:Results for determining significance:} 
box.  You may select a result from the list of statistics or type
the name of a result in this box.

{pstd}
Often, the number of stars is based on a {it:p}-value, so you need 
to specify the name of the result corresponding to the {it:p}-value.  
If you have requested that {helpb table} run an estimation command, 
the {it:p}-values for the coefficients are stored in {cmd:_r_p}, and 
you can either select {cmd:Coefficient test p-value (_r_p)} from the list
or type {cmd:_r_p} in the box.  Any other result stored by the command 
run by {cmd:table} may also be selected.  For instance, if the command 
run by {cmd:table} stores a {it:p}-value in {cmd:r(p)}, you can type 
{cmd:p}, or if the command stores {cmd:e(p1)}, you can type {cmd:p1}.


{pstd} 
Stars may be optionally attached to another result.  The name of this result is
specified in the {cmd:Attach stars to:} box.  You may select a result from the
list of statistics or type the name of a result in this box.  If you have
requested that {helpb table} run an estimation command, the coefficients are
stored in {cmd:_r_b}.  If you want stars attached to the coefficients, select
{cmd:Coefficient (_r_b)} from the list, or simply type {cmd:_r_b}.  Any other
result stored by the command run by {cmd:table} may also be typed in the box.
For instance, if the command run by {cmd:table} stores means in {cmd:r(mean)},
you can type {cmd:mean} to attach the stars to the means in the table.


