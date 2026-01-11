{smcl}
{* *! version 1.3.0  15nov2021}{...}
{viewerdialog egen "dialog egen"}{...}
{vieweralsosee "[D] egen" "mansection D egen"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] collapse" "help collapse"}{...}
{vieweralsosee "[D] generate" "help generate"}{...}
{viewerjumpto "Syntax" "egen##syntax"}{...}
{viewerjumpto "Menu" "egen##menu"}{...}
{viewerjumpto "Description" "egen##description"}{...}
{viewerjumpto "Links to PDF documentation" "egen##linkspdf"}{...}
{viewerjumpto "Examples" "egen##examples"}{...}
{p2colset 1 13 15 2}{...}
{p2col:{bf:[D] egen} {hline 2}}Extensions to generate{p_end}
{p2col:}({mansection D egen:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 14 2}
{cmd:egen} {dtype} {newvar} {cmd:=} {it:fcn}{cmd:(}{it:arguments}{cmd:)} {ifin} 
[{cmd:,} {it:options}]

{phang}
{cmd:by} is allowed with some of the {cmd:egen} functions, as noted below.

{pstd}
Depending on {it:fcn}, {it:arguments} refers to an
expression, {varlist}, or {it:{help numlist}}, and the {it:options}
are also {it:fcn} dependent.  {it:fcn} and its dependencies are listed below.

{phang2}{opth anycount(varlist)}{cmd:,}
{opt v:alues}{cmd:(}{it:integer} {it:{help numlist}}{cmd:)}{p_end}
{pmore2}may not be combined with {cmd:by}.  It returns the number of variables 
in {it:varlist} for which values are equal to any integer value in a
supplied {it:numlist}.  Values for any observations excluded by either
{helpb if} or {helpb in} are set to 0 (not missing).  Also see
{opt anyvalue(varname)} and {opt anymatch(varlist)}.

{phang2}
{opth anymatch(varlist)}{cmd:,}
{opt v:alues}{cmd:(}{it:integer} {it:{help numlist}}{cmd:)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It is 1 if any variable in
{it:varlist} is equal to any integer value in a supplied
{it:numlist} and 0 otherwise.  Values for any observations excluded by either
{helpb if} or {helpb in} are set to 0 (not missing).  Also see
{opt anyvalue(varname)} and {opt anycount(varlist)}.

{phang2}
{opth anyvalue(varname)}{cmd:,}
{opt v:alues}{cmd:(}{it:integer} {it:{help numlist}}{cmd:)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It takes the value of {it:varname} if
{it:varname} is equal to any integer value in a supplied {it:numlist}
and is missing otherwise.  Also see {opt anymatch(varlist)} and 
{opt anycount(varlist)}.

{phang2}
{opth concat(varlist)} [{cmd:,} {opth f:ormat(%fmt)} {opt d:ecode}
{opt maxl:ength(#)} {opt p:unct}{cmd:(}{it:pchars}{cmd:)}]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It concatenates {it:varlist} to produce a
string variable.  Values of string variables are unchanged.  Values of numeric
variables are converted to string, as is, or are converted using a numeric
format under the {cmd:format(%}{it:fmt}{cmd:)} option or decoded under the
{opt decode} option, in which case {opt maxlength()} may also be used to
control the maximum label length used.  By default, variables are added end to
end: {opt punct(pchars)} may be used to specify punctuation, such as a space,
{cmd:punct(" ")}, or a comma, {cmd:punct(,)}.

        {opth count(exp)} {right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the number of nonmissing
observations of {it:exp}.  Also see 
{help egen##rownonmiss():{bf:rownonmiss()}} and
{help egen##rowmiss():{bf:rowmiss()}}.

{phang2}
{opth cut(varname)}{cmd:,}
{c -(}{cmd:at(}{it:{help numlist}}{cmd:)}|{opt g:roup}{cmd:(}{it:#}{cmd:)}{c )-} [{opt ic:odes} {opt lab:el}]{p_end}
{pmore2}
may not be combined with {cmd:by}.  Either {cmd:at()} or {cmd:group()} must be
specified.  When {cmd:at()} is specified, it creates a new categorical
variable coded with the left-hand ends of the grouping intervals specified in
the {cmd:at()} option.  When {cmd:group()} is specified, groups of roughly
equal frequencies are created.

{pmore2}
{cmd:at(}{it:numlist}{cmd:)} with {it:numlist} in ascending order
supplies the breaks for the groups.  {newvar} is set to missing for
observations with {it:varname} less than the first number specified in
{cmd:at()} and for observations with {it:varname} greater than or equal to
the last number specified in {cmd:at()}.

{pmore2}
{opt group(#)} specifies the number of equal-frequency grouping intervals
when breaks are now specified.  Specifying this option automatically invokes
{opt icodes}.

{pmore2}
{opt icodes} requests that the codes 0, 1, 2, etc., be used in place of
the left-hand ends of the intervals.

{pmore2}
{cmd:label} requests that the integer-coded values of the grouped
variable be labeled with the left-hand ends of the grouping intervals.
Specifying this option automatically invokes {opt icodes}.

{phang2}
{opth diff(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It creates an indicator variable equal to
1 if the variables in {it:varlist} are not equal and 0 otherwise.

{phang2}
{opt ends}{cmd:(}{it:strvar}{cmd:)} [{cmd:,} {cmdab:p:unct:(}{it:pchars}{cmd:)}
{cmdab:tr:im} [{cmdab:h:ead}|{cmdab:l:ast}|{cmdab:t:ail}]]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the first "word" or head (with
the {opt head} option), the last "word" (with the {opt last} option), or the
remainder or tail (with the {opt tail} option) from string variable
{it:strvar}.

{pmore2}
{opt head}, {opt last}, and {opt tail} are determined by the occurrence
of {it:pchars}, which is by default one space (" ").

{pmore2}
The head is whatever precedes the first occurrence of {it:pchars}, or
the whole of the string if it does not occur.  For example, the head of
"frog toad" is "frog" and that of "frog" is "frog".  With {cmd:punct(,)}, the
head of "frog,toad" is "frog".

{pmore2}
The last word is whatever follows the last occurrence of {it:pchars} or
is the whole of the string if a space does not occur.  The last word of "frog
toad newt" is "newt" and that of "frog" is "frog".  With {cmd:punct(,)}, the
last word of "frog,toad" is "toad".

{pmore2}
The remainder or tail is whatever follows the first occurrence of {it:pchars},
which will be the empty string "" if {it:pchars} does not occur.  The 
tail of "frog toad newt" is "toad newt" and that of "frog" is "".  With
{cmd:punct(,)}, the tail of "frog,toad" is "toad".

{pmore2}
The {opt trim} option trims any leading or trailing spaces.

{phang2}
{opth fill(numlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It creates a variable of ascending or
descending numbers or complex repeating patterns.  {it:numlist} must contain
at least two numbers and may be specified using standard {it:numlist}
notation; see {help numlist}.  {helpb if} and {helpb in} are not
allowed with {opt fill()}.

{phang2}
{opth group(varlist)} [{cmd:,} {opt m:issing} {opt autotype}
{opt l:abel}[{cmd:(}{it:lblname}[{cmd:,} {cmd:replace}
{opt t:runcate}{cmd:(}{it:#}{cmd:)}]{cmd:)}]]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It creates one variable taking on
values 1, 2, ... for the groups formed by {it:varlist}.  {it:varlist} may
contain numeric variables, string variables, or a combination of the two.  The
order of the groups is that of the sort order of {it:varlist}.

{pmore2}
{cmd:missing} indicates that missing values in {it:varlist} (either {cmd:.}
or {cmd:""}) are to be treated like any other value when assigning groups.
By default, any observation with a missing value is assigned to the group
with {it:newvar} equal to missing ({cmd:.}).

{pmore2}
{cmd:autotype} specifies that {it:newvar} be the smallest {dtype}
possible to hold the integers generated.  The resulting {it:type} will be
{cmd:byte}, {cmd:int}, {cmd:long}, or {cmd:double}.

{pmore2}
{cmd:label} or {opt label(lblname)} creates a
{help label:value label} for {it:newvar}.  The integers in {it:newvar} are
labeled with the values of {it:varlist} or their value labels, if they exist.
{opt label(lblname)} specifies {it:lblname} as the name of the value label.
If {cmd:label} alone is specified, the name of the value label is {it:newvar}.
{cmd:label(}...{cmd:, replace)} allows an existing value label to be
redefined.  {cmd:label(}...{cmd:,} {opt truncate(#)}{cmd:)} truncates the
values contributed to the label from each variable in {it:varlist} to the
length specified by the integer argument {it:#}.

        {opth iqr(exp)}[{cmd:, autotype}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the interquartile range of
{it:exp}.  {cmd:autotype} specifies that {it:newvar} be the smallest
{it:{help data type:type}} possible to hold the result.  The resulting
{it:type} will be {cmd:byte}, {cmd:int}, {cmd:long}, or {cmd:double}.  Also
see {help egen##pctile():{bf:pctile()}}.

        {opth kurt(exp)}{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
returns the kurtosis (within {it:varlist}) of {it:exp}.

        {opth mad(exp)}{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
returns the median absolute deviation from the median (within {it:varlist}) 
of {it:exp}.

        {opth max(exp)} [{cmd:,} {opt miss:ing}] {right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the maximum value
of {it:exp}.  {cmd:missing} indicates that missing values be treated like
other values.

        {opth mdev(exp)}{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
returns the mean absolute deviation from the mean (within {it:varlist})
of {it:exp}.

{marker mean()}{...}
        {opth mean(exp)}{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the mean of
{it:exp}.

{marker median()}{...}
        {opth median(exp)}[{cmd:, autotype}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the median of
{it:exp}.
{cmd:autotype} specifies that {it:newvar} be the smallest
{it:{help data type:type}} possible to hold the result.  The resulting
{it:type} will be {cmd:byte}, {cmd:int}, {cmd:long}, or {cmd:double}.  Also
see {help egen##pctile():{bf:pctile()}}.

        {opth min(exp)} [{cmd:,} {opt miss:ing}] {right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the minimum value
of {it:exp}.  {cmd:missing} indicates that missing values be treated like
other values.

        {opth mode(varname)} [{cmd:,} {opt min:mode} {opt max:mode} {opt num:mode}{cmd:(}{it:integer}{cmd:)} {opt miss:ing}] {right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
produces the mode (within {it:varlist}) for {it:varname}, which may be numeric
or string.  The mode is the value occurring most frequently.  If two or more
modes exist or if {it:varname} contains all missing values, the mode produced
will be a missing value.  To avoid this, the {opt minmode}, {opt maxmode}, or
{opt nummode()} option may be used to specify choices for selecting among the
multiple modes.  {cmd:minmode} returns the lowest value, and {cmd:maxmode}
returns the highest value.  {opt nummode(#)} returns the {it:#}th mode,
counting from the lowest up.  {cmd:missing} indicates that missing values be
treated like other values.

        {opth pc(exp)} [{cmd:, prop}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
returns {it:exp} (within {it:varlist}) scaled to be a percentage of the total,
between 0 and 100.  The {opt prop} option returns {it:exp} scaled to be a
proportion of the total, between 0 and 1.

{marker pctile()}{...}
        {opth pctile(exp)} [{cmd:, p(}{it:#}{cmd:)} {cmd:autotype}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the {it:#}th percentile
of {it:exp}.  If {opt p(#)} is not specified, 50 is assumed, meaning medians.
{cmd:autotype} specifies that {it:newvar} be the smallest
{it:{help data type:type}} possible to hold the result.  The resulting
{it:type} will be {cmd:byte}, {cmd:int}, {cmd:long}, or {cmd:double}.  Also
see {help egen##median():{bf:median()}}.

        {opth rank(exp)} [{cmd:,} {opt f:ield}|{opt t:rack}|{opt u:nique}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates ranks (within {it:varlist}) of {it:exp}; by default, equal
observations are assigned the average rank.  The {cmd:field} option calculates
the field rank of {it:exp}: the highest value is ranked 1, and there is no
correction for ties.  That is, the field rank is 1 + the number of values
that are higher.  The {opt track} option calculates the track rank of
{it:exp}: the lowest value is ranked 1, and there is no correction for ties.
That is, the track rank is 1 + the number of values that are lower.  The
{opt unique} option calculates the unique rank of {it:exp}: values are ranked
1, ..., {it:#}, and values and ties are broken arbitrarily.  Two values that
are tied for second are ranked 2 and 3.

{phang2}
{opth rowfirst(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the first nonmissing value in
{it:varlist} for each observation (row).
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.

{phang2}
{opth rowlast(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the last nonmissing value in
{it:varlist} for each observation (row).
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.

{phang2}
{opth rowmax(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the maximum value (ignoring
missing values) in {it:varlist} for each observation (row).
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.

{phang2}
{opth rowmean(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It creates the (row) means of the
variables in {it:varlist}, ignoring missing values.  For example, if three
variables are specified and, in some observations, one of the variables is
missing, in those observations {newvar} will contain the mean of the two
variables that do exist.  Other observations will contain the mean of all
three variables.
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.

{marker rowmedian()}{...}
{phang2}
{opth rowmedian(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the (row) median of the variables
in {it:varlist}, ignoring missing values.
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.
Also see {help egen##rowpctile():{bf:rowpctile()}}.

{phang2}
{opth rowmin(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the minimum value in {it:varlist}
for each observation (row).
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.

{marker rowmiss()}{...}
{phang2}
{opth rowmiss(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the number of missing values 
in {it:varlist} for each observation (row).

{marker rownonmiss()}{...}
{phang2}
{opth rownonmiss(varlist)} [{cmd:,} {opt s:trok}]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the number of nonmissing
values in {it:varlist} for each observation (row).

{pmore2}
String variables may not be specified unless the {opt strok} option is also
specified.  When {opt strok} is specified, {it:varlist} may contain a mixture
of string and numeric variables.

{marker rowpctile()}{...}
{phang2}
{opth rowpctile(varlist)} [{cmd:, p(}{it:#}{cmd:)}]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It gives the {it:#}th percentile of the
variables in {it:varlist}, ignoring missing values.
If {cmd:p()} is not specified, {cmd:p(50)} is assumed,
meaning medians.
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.
Also see {help egen##rowmedian():{bf:rowmedian()}}.

{phang2}
{opth rowsd(varlist)}{p_end}
{pmore2}
may not be combined with {cmd:by}.  It creates the (row) standard deviations
of the variables in {it:varlist}, ignoring missing values.
If all values in {it:varlist} are missing for an observation, {newvar} is set
to missing for that observation.

{phang2}
{opth rowtotal(varlist)} [{cmd:,} {opt m:issing}]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It creates the (row) sum of the variables
in {it:varlist}, treating missing as 0.  If {opt missing} is specified and all
values in {it:varlist} are missing for an observation, {it:newvar} is set to
missing for that observation.

        {opth sd(exp)}{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the standard
deviation of {it:exp}.  Also see {help egen##mean():{bf:mean()}}.

        {opt seq()} [{cmd:,} {opt f:rom(#)} {opt t:o(#)} {opt b:lock(#)}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
returns integer sequences.  Values start from {opt from()} (default 1) and
increase to {opt to()} (the default is the maximum number of values) in blocks
(default size 1).  If {opt to()} is less than the maximum number, sequences
restart at {opt from()}.  Numbering may also be separate within groups defined
by {it:varlist} or decreasing if {opt to()} is less than {opt from()}.
Sequences depend on the sort order of observations, following three
rules: 1) observations excluded by {helpb if} or {helpb in} are not counted;
2) observations are sorted by {it:varlist}, if specified; and 3) otherwise,
the order is that when called.  No {it:arguments} are specified.

        {opth skew(exp)}{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
returns the skewness (within {it:varlist}) of {it:exp}.

        {opth std(exp)} [{cmd:,} {opt m:ean(#)} {opt s:d(#)}]{right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates the standardized values (within {it:varlist}) of {it:exp}.
The options specify the desired mean and standard deviation.  The
default is {cmd:mean(0)} and {cmd:sd(1)}, producing a variable with mean 0
and standard deviation 1 (within each group defined by {it:varlist}).

{phang2}
{opth tag(varlist)} [{cmd:,} {opt m:issing}]{p_end}
{pmore2}
may not be combined with {cmd:by}.  It tags just one observation in each
distinct group defined by {it:varlist}.  When all observations in a group have
the same value for a summary variable calculated for the group, it will be
sufficient to use just one value for many purposes.  The result will be 1 if
the observation is tagged and never missing, and 0 otherwise.  Values
for any observations excluded by either {helpb if} or {helpb in}
are set to 0 (not missing).  Hence, if {opt tag} is the variable
produced by {cmd:egen tag =} {opt tag(varlist)}, the idiom {opt if tag}
is always safe.  {opt missing} specifies that missing values of {it:varlist}
may be included.

{marker total()}{...}
        {opth total(exp)} [{cmd:,} {opt m:issing}] {right:(allows {help by:{bf:by} {it:varlist}{bf::}})  }
{pmore2}
creates a constant (within {it:varlist}) containing the sum of {it:exp}
treating missing as 0.  If {opt missing} is specified and all values in
{it:exp} are missing, {it:newvar} is set to missing.  Also see
{help egen##mean():{bf:mean()}}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Data > Create or change data > Create new variable (extended)}


{marker description}{...}
{title:Description}

{pstd}
{cmd:egen} creates a new variable of the optionally specified storage type
equal to the given function based on arguments of that function.  The
functions are specifically written for {cmd:egen}, as documented below or as
written by users.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D egenQuickstart:Quick start}

        {mansection D egenRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse egenxmpl}

{pstd}Describe the data{p_end}
{phang2}{cmd:. describe}

{pstd}Create variable containing the mean value of {cmd:cholesterol}{p_end}
{phang2}{cmd:. egen avg = mean(cholesterol)}

{pstd}Create variable containing the deviation from the mean cholesterol
level{p_end}
{phang2}{cmd:. generate deviation = chol - avg}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse egenxmpl2, clear}

{pstd}Describe the data{p_end}
{phang2}{cmd:. describe}

{pstd}Create variable containing the median length of stay for each
diagnostic code{p_end}
{phang2}{cmd:. by dcode, sort: egen medstay = median(los)}

{pstd}Create variable containing the deviation from the median length of
stay{p_end}
{phang2}{cmd:. generate deltalos = los - medstay}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. clear}{p_end}
{phang2}{cmd:. set obs 5}{p_end}
{phang2}{cmd:. generate x = _n if _n != 3}

{pstd}Create variable containing the running sum of {cmd:x}{p_end}
{phang2}{cmd:. generate runsum = sum(x)}

{pstd}Create variable containing a constant equal to the overall sum of
{cmd:x}{p_end}
{phang2}{cmd:. egen totalsum = total(x)}

{pstd}List the results{p_end}
{phang2}{cmd:. list}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse egenxmpl3, clear}

{pstd}Describe the data{p_end}
{phang2}{cmd:. describe}

{pstd}Create {cmd:differ} containing 1 if {cmd:inc1}, {cmd:inc2}, and
{cmd:inc3} are not all equal, and 0 otherwise{p_end}
{phang2}{cmd:. egen byte differ = diff(inc1 inc2 inc3)}

{pstd}List the observations where incomes differ{p_end}
{phang2}{cmd:. list if differ == 1}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto, clear}

{pstd}Create variable containing the ranks of {cmd:mpg}{p_end}
{phang2}{cmd:. egen rank = rank(mpg)}

{pstd}Sort the data on {cmd:rank}{p_end}
{phang2}{cmd:. sort rank}

{pstd}List the results{p_end}
{phang2}{cmd:. list mpg rank}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse states1, clear}

{pstd}Describe the data{p_end}
{phang2}{cmd:. describe}

{pstd}Create {cmd:stdage} containing the standardized value of
{cmd:age}{p_end}
{phang2}{cmd:. egen stdage = std(age)}

{pstd}Summarize the results{p_end}
{phang2}{cmd:. summarize age stdage}

{pstd}Display the correlation between {cmd:age} and {cmd:stdage}{p_end}
{phang2}{cmd:. correlate age stdage}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse egenxmpl4, clear}

{pstd}Create {cmd:hsum} containing the row sum of {cmd:a}, {cmd:b},
and {cmd:c} for each row{p_end}
{phang2}{cmd:. egen hsum = rowtotal(a b c)}

{pstd}Create {cmd:havg} containing the row mean of {cmd:a}, {cmd:b},
and {cmd:c} for each row{p_end}
{phang2}{cmd:. egen havg = rowmean(a b c)}

{pstd}Create {cmd:hstd} containing the row standard deviation of {cmd:a},
{cmd:b}, and {cmd:c} for each row{p_end}
{phang2}{cmd:. egen hsd = rowsd(a b c)}

{pstd}Create {cmd:hnonmiss} containing the number of nonmissing observations
of {cmd:a}, {cmd:b}, and {cmd:c} for each row{p_end}
{phang2}{cmd:. egen hnonmiss = rownonmiss(a b c)}

{pstd}Create {cmd:hmiss} containing the number of missing observations
of {cmd:a}, {cmd:b}, and {cmd:c} for each row{p_end}
{phang2}{cmd:. egen hmiss = rowmiss(a b c)}

{pstd}List the results{p_end}
{phang2}{cmd:. list}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse egenxmpl5, clear}

{pstd}Create {cmd:rmin} containing the minimum within an observation (row) for
{cmd:x}, {cmd:y}, and {cmd:z}{p_end}
{phang2}{cmd:. egen rmin = rowmin(x y z)}

{pstd}Create {cmd:rmax} containing the maximum within an observation (row) for
{cmd:x}, {cmd:y}, and {cmd:z}{p_end}
{phang2}{cmd:. egen rmax = rowmax(x y z)}

{pstd}Create {cmd:rfirst} containing the first nonmissing value within an
observation (row) for {cmd:x}, {cmd:y}, and {cmd:z}{p_end}
{phang2}{cmd:. egen rfirst = rowfirst(x y z)}

{pstd}Create {cmd:rlast} containing the last nonmissing value within an
observation (row) for {cmd:x}, {cmd:y}, and {cmd:z}{p_end}
{phang2}{cmd:. egen rlast = rowlast(x y z)}

{pstd}List the results{p_end}
{phang2}{cmd:. list}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto, clear}

{pstd}Create {cmd:highrep78} containing the value of {cmd:rep78} if
{cmd:rep78} is equal to 3, 4, or 5, otherwise {cmd:highrep78} contains missing
({cmd:.}){p_end}
{phang2}{cmd:. egen highrep78 = anyvalue(rep78), v(3/5)}

{pstd}List the result{p_end}
{phang2}{cmd:. list rep78 highrep78}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse egenxmpl6, clear}

{pstd}Create {cmd:racesex} containing values 1, 2, ..., for the groups formed
by {cmd:race} and {cmd:sex} and containing missing if {cmd:race} or {cmd:sex}
are missing{p_end}
{phang2}{cmd:. egen racesex = group(race sex)}

{pstd}List the result{p_end}
{phang2}{cmd:. list race sex racesex in 1/7}

{pstd}Create {cmd:rs2} containing values 1, 2, ..., for the groups formed by
{cmd:race} and {cmd:sex}, treating missing like any other value{p_end}
{phang2}{cmd:. egen rs2 = group(race sex), missing}

{pstd}List the result{p_end}
{phang2}{cmd:. list race sex rs2 in 1/7}{p_end}
    {hline}
