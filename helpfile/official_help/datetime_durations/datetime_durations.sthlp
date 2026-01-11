{smcl}
{* *! version 1.1.0  23mar2023}{...}
{vieweralsosee "[D] Datetime durations" "mansection D Datetimedurations"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] Datetime" "help datetime"}{...}
{vieweralsosee "[D] Datetime business calendars" "help datetime_business_calendars"}{...}
{vieweralsosee "[D] Datetime conversion" "help datetime_conversion"}{...}
{vieweralsosee "[D] Datetime display formats" "help datetime_display_formats"}{...}
{vieweralsosee "[D] Datetime relative dates" "help datetime_relative_dates"}{...}
{vieweralsosee "[D] Datetime values from other software" "help datetime_values_from_other_software"}{...}
{viewerjumpto "Syntax" "datetime_durations##syntax"}{...}
{viewerjumpto "Description" "datetime_durations##description"}{...}
{viewerjumpto "Links to PDF documentation" "datetime_durations##linkspdf"}{...}
{viewerjumpto "Remarks and examples" "datetime_durations##remarks"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[D] Datetime durations} {hline 2}}Obtaining and working with durations
{p_end}
{p2col:}({mansection D Datetimedurations:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Syntax is presented under the following headings:
    
	{help datetime_durations##s1:Functions for calculating durations}
	{help datetime_durations##s2:Functions for converting units of a duration}


{marker s1}{...}
    {title:Functions for calculating durations}

    Description        Function                              Value returned
    {hline}
    age                {cmd:age(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}[{cmd:,}{it:s_nl}]{cmd:)}              years rounded down
                                                               to an integer

    age with fraction  {cmd:age_frac(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}[{cmd:,}{it:s_nl}]{cmd:)}         years with
                                                               fractional part

    datetime/C         {cmd:Clockdiff(}{it:e_tC1}{cmd:,}{it:e_tC2}{cmd:,}{it:s_tu}{cmd:)}           integer (rounded
      difference                                               down)

    datetime/c         {cmd:clockdiff(}{it:e_tc1}{cmd:,}{it:e_tc2}{cmd:,}{it:s_tu}{cmd:)}           integer (rounded
      difference                                               down)

    datetime/C         {cmd:Clockdiff_frac(}{it:e_tC1}{cmd:,}{it:e_tC2}{cmd:,}{it:s_tu}{cmd:)}      floating point
      difference
      with fraction

    datetime/c         {cmd:clockdiff_frac(}{it:e_tc1}{cmd:,}{it:e_tc2}{cmd:,}{it:s_tu}{cmd:)}      floating point
      difference   
      with fraction

    date difference    {cmd:datediff(}{it:e_d1}{cmd:,}{it:e_d2}{cmd:,}{it:s_du}[{cmd:,}{it:s_nl}]{cmd:)}       integer (rounded
                                                               down)

    date difference    {cmd:datediff_frac(}{it:e_d1}{cmd:,}{it:e_d2}{cmd:,}{it:s_du}[{cmd:,}{it:s_nl}]{cmd:)}  floating point
      with fraction

    days since         {cmd:dayssinceweekday(}{it:e_d}{cmd:,}{it:d}{cmd:)}               integers 1 to 7
      previous         or {cmd:dayssincedow(}{it:e_d}{cmd:,}{it:d}{cmd:)}
      day of week

    days until next    {cmd:daysuntilweekday(}{it:e_d}{cmd:,}{it:d}{cmd:)}               integers 1 to 7
      day of week      or {cmd:daysuntildow(}{it:e_d}{cmd:,}{it:d}{cmd:)}
    {hline}
{p 4 6 2}
{it:e_d}, {it:e}_{{it:d}DOB}, {it:e_d1}, and {it:e_d2} are 
	{help datetime##s3:Stata dates}.{p_end}
{p 4 6 2}
{it:e_tC1} and {it:e_tC2} are 
	{help datetime##s3:Stata datetime/C values}.{p_end}
{p 4 6 2}
{it:e_tc1} and {it:e_tc2} are 
	{help datetime##s3:Stata datetime/c values}.{p_end}
{p 4 6 2}
{it:s_nl} is a string specifying nonleap-year birthdays or anniversaries of
29feb and may be{break}
   {cmd:"01mar"}, {cmd:"1mar"}, {cmd:"mar01"}, or {cmd:"mar1"} (the default);
   or{break}
   {cmd:"28feb"} or {cmd:"feb28"} (case insensitive).{p_end}
{p 4 6 2}
{it:s_tu} is a string specifying time units:{break}
   {cmd:"day"} or {cmd:"d"} for day;{break}
   {cmd:"hour"} or {cmd:"h"} for hour;{break}
   {cmd:"minute"}, {cmd:"min"}, or {cmd:"m"} for minute;{break}
   {cmd:"second"}, {cmd:"sec"}, or {cmd:"s"} for second; or{break}
   {cmd:"millisecond"} or {cmd:"ms"} for millisecond (case
   insensitive).{p_end}
{p 4 6 2}
{it:s_du} is a string specifying date units:{break}
   {cmd:"day"} or {cmd:"d"} for day;{break}
   {cmd:"month"}, {cmd:"mon"}, or {cmd:"m"} for month; or{break}
   {cmd:"year"} or {cmd:"y"} for year (case insensitive).{p_end}
{p 4 6 2}
{it:d} is a numeric day of week ({cmd:0}=Sunday, {cmd:1}=Monday, ...,
{cmd:6}=Saturday); alternatively, it is a string specifying the first two or
more letters of the day of week (case insensitive).

{pstd}
Notes:

{p 8 11 2}1. The string {it:s_nl} specifying nonleap-year birthdays or
anniversaries is an optional argument.  It rarely needs to be specified.  See
{mansection D DatetimedurationsRemarksandexamplesex_born_leap_day:example 3}
in {bf:[D] Datetime durations}.

{p 8 11 2}2. When {it:e_d} < {it:e}_{{it:d}DOB}, 
{cmd:age(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}[{cmd:,}{it:s_nl}]{cmd:)} and 
{cmd:age_frac(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}[{cmd:,}{it:s_nl}]{cmd:)}
return {it:missing} ({cmd:.}).

{p 8 11 2}3. {cmd:Clockdiff(}{it:e_tC1}{cmd:,}{it:e_tC2}{cmd:,}{it:s_tu}{cmd:)}
= -{cmd:Clockdiff(}{it:e_tC2}{cmd:,}{it:e_tC1}{cmd:,}{it:s_tu}{cmd:)}.
{cmd:clockdiff()}, {cmd:Clockdiff_frac()}, {cmd:clockdiff_frac()},
{cmd:datediff()}, and {cmd:datediff_frac()} have the same anticommutative
property.


{marker s2}{...}
{title:Functions for converting units of a duration}

    Desired conversion        Function          Value returned
    {hline}
    milliseconds to hours     {cmd:hours(}{it:ms}{cmd:)}         {it:ms}/(60 x 60 x 1000)
    milliseconds to minutes   {cmd:minutes(}{it:ms}{cmd:)}       {it:ms}/(60 x 1000)
    milliseconds to seconds   {cmd:seconds(}{it:ms}{cmd:)}       {it:ms}/1000
    hours to milliseconds     {cmd:msofhours(}{it:h}{cmd:)}*     {it:h} x 60 x 60 x 1000
    minutes to milliseconds   {cmd:msofminutes(}{it:m}{cmd:)}*   {it:m} x 60 x 1000
    seconds to milliseconds   {cmd:msofseconds(}{it:s}{cmd:)}*   {it:s} x 1000
    {hline}
{p 4 6 2}
* {help datetime##s3:Stata datetime} values are in milliseconds and must be
stored as {cmd:double}s.  When using millisecond results to add to or subtract
from a Stata datetime, store the results as {cmd:double}s.


{marker description}{...}
{title:Description}

{pstd}
This entry describes functions that calculate durations, such as the number of
years between two dates (for example, a person's age).  These functions account
for leap years and leap days and produce results that are more consistent than
simply taking arithmetic differences of numerical dates and converting to
another unit.

{pstd}
This entry also describes functions that convert durations from one unit (for
example, milliseconds) to another (for example, hours).


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D DatetimedurationsQuickstart:Quick start}

        {mansection D DatetimedurationsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker remarks}{...}
{title:Remarks and examples}

{pstd}
Remarks are presented under the following headings:

        {help datetime_durations##r1:Calculating ages and differences of dates}
        {help datetime_durations##r2:Calculating differences of datetimes}

{pstd}
We assume you have read {manhelp Datetime D} and are familiar with how Stata
stores dates and datetimes.  String dates and times must be
{help datetime##s3:converted} into numeric values to become Stata dates and
datetimes.  Stata date and time values are durations (positive or negative)
from 01jan1960.  Stata date values record the number of days from 01jan1960.
Stata datetime/c values record the number of milliseconds from 01jan1960
00:00:00.  Stata datetime/C is the same as datetime/c, except that it accounts
for leap seconds and encodes Coordinated Universal Time (UTC).

{pstd}
There are other types of Stata date and time values, ones for weeks, months,
quarters, half years, and years, but the functions described here are intended
for use with daily dates or datetimes.


{marker r1}{...}
{title:Calculating ages and differences of dates}

{pstd}
The {cmd:age()} function calculates age just as one would expect.  Typing

        {cmd:. generate subject_age = age(date_of_birth, current_date)}

{pstd}
produces integers that are a person's age in years on {cmd:current_date}
given birthdate {cmd:date_of_birth}.  The variables {cmd:date_of_birth} and
{cmd:current_date} must be Stata dates.

{pstd}
The arguments of {cmd:age()} need not be variables, but they must be Stata
date values, which are numeric.  To get Stata date values for literal dates,
we can use the {help datetime##s9:date pseudofunction {cmd:td()}} and use its
results as arguments to {cmd:age()}.  For example,

        {cmd:. display age(td(05feb1927), td(24may2006))}

{pstd}
shows that an individual born on 05feb1927 was 79 years old on 24may2006.

{pstd}
{cmd:age_frac()} returns age including the fractional part.  For example,
let's use {cmd:age_frac()} with the dates we specified above:

        {cmd:. display age_frac(td(05feb1927), td(24may2006))}

{pstd}
The {cmd:datediff()} and {cmd:datediff_frac()} functions produce results in
units of years, months, or days.  For example, to determine the number of
months between 05feb1927 and 24may2006, first as an integer (rounded down) and
as a number including the fractional part, we type

        {cmd:. display datediff(td(05feb1927), td(24may2006), "month")}
        {cmd:. display datediff_frac(td(05feb1927), td(24may2006), "month")}

{pstd}
The optional last argument, {it:s_nl}, for {cmd:age()}, {cmd:age_frac()},
{cmd:datediff()}, and {cmd:datediff_frac()} was not specified in any of the
above examples.  It applies only to a date of birth (or starting date) on 29feb
when the ending date is not in a leap year.  The argument controls whether to
use 01mar (the default) or 28feb as the birthday (or anniversary) in nonleap
years.  Setting this argument is important only when the data you are using have
a set rule for determining the age of persons born on 29feb.  For example, you
might have data on the dates when people first get their driver's licenses.
You would want the argument to match the legal rule for the data.  See
{mansection D DatetimedurationsRemarksandexamplesex_born_leap_day:example 3}
in {bf:[D] Datetime durations}.

{pstd}
The functions {cmd:age()} and {cmd:age_frac()} are based on 
{cmd:datediff()} and {cmd:datediff_frac()}, respectively,

{phang}
   {cmd:age(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}{cmd:,}{it:s_nl}{cmd:)} 
   =
   {cmd:datediff(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}{cmd:,"year",}{it:s_nl}{cmd:)}

{pstd}
and

{phang}
   {cmd:age_frac(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}{cmd:,}{it:s_nl}{cmd:)} 
    =
   {cmd:datediff_frac(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}{cmd:,"year",}{it:s_nl}{cmd:)}

{pstd}
when {it:e_d} {ul:>} {it:e}_{{it:d}DOB}.  When {it:e_d} < {it:e}_{{it:d}DOB},
{cmd:age()} and {cmd:age_frac()} return {it:missing} ({cmd:.}).

{pstd}
{cmd:datediff(}...{cmd:,"year",}...{cmd:)} and 
{cmd:datediff_frac(}...{cmd:,"year",}...{cmd:)} calculate the number of years
between two dates just as one would expect.  The only wrinkles are leap days
and leap years.  See {mansection FN DateandtimefunctionsMethodsandformulas:{it: Methods and formulas}} in
{bf:[FN] Date and time functions} for details.

{pstd}
The usefulness of these functions is solely in the way they handle leap days
and leap years.  Suppose, for example, you are doing an analysis of
age of onset of some disorder.  If you use values from {cmd:age_frac()} as
time in a survival model, these times will match up perfectly with recorded
ages (or ages from {cmd:age()} of course).  If instead you used 

        {cmd:. generate time_years = (onset_date - date_of_birth)/365.25}

{pstd}
as your time variable, there would be minor discrepancies between this time
and ages at birthdays.  See
{mansection D DatetimedurationsRemarksandexamplesex_ages:examples}
in {bf:[D] Datetime durations}.

{pstd}
{cmd:datediff(}...{cmd:,"month",}...{cmd:)} and 
{cmd:datediff_frac(}...{cmd:,"month",}...{cmd:)} calculate the number of months
between two dates as one would expect for starting days 1-28.  For example, a
starting date on the 28th of the month will have month anniversaries on the
28th of all other months.  When the day of the starting date is 29, 30, or 31,
other months may not have this day of the month.  The last day of February will
be 28 or 29.  When the starting date is on the 31st, the months ending on the
30th obviously do not have a 31st.  In these cases, the first day of the next
month is considered the month anniversary.  (This is consistent with the
default handling of 29feb start dates when calculating year anniversaries in
nonleap years; the nonleap year anniversaries are on 01mar.)

{pstd}
Fractional months are also a bit tricky because lengths of months vary.  There
is an {mansection D DatetimedurationsRemarksandexamplesex_diff_months:example}
in {bf:[D] Datetime durations}, and see
{mansection FN DateandtimefunctionsMethodsandformulas:{it:Methods and formulas}}
in {bf:[FN] Date and time functions} for how they are calculated.

{pstd}
Note that 
{cmd:datediff(}...{cmd:,"year",}...{cmd:)}, 
{cmd:datediff_frac(}...{cmd:,"year",}...{cmd:)},
{cmd:datediff(}...{cmd:,"month",}...{cmd:)}, and 
{cmd:datediff_frac(}...{cmd:,"month",}...{cmd:)}
all match up.  That is, on an ending date on which 
{cmd:datediff(}...{cmd:,"year",}...{cmd:)}
increases by one from the previous day, the value of
{cmd:datediff_frac(}...{cmd:,"year",}...{cmd:)} 
is exactly an integer and equal to
{cmd:datediff(}...{cmd:,"year",}...{cmd:)}.
On this ending date,  
{cmd:datediff_frac(}...{cmd:,"month",}...{cmd:)}
is also an integer and equal to 12 times the year difference.

{pstd}
{cmd:datediff(}{it:e_d1}{cmd:,}{it:e_d2}{cmd:,"day",}{it:s_nl}{cmd:)} and
{cmd:datediff_frac(}{it:e_d1}{cmd:,}{it:e_d2}{cmd:,"day",}{it:s_nl}{cmd:)} 
have no complications in how they are calculated.
Both are equal to {it:e_d2} - {it:e_d1} and are always integers.
The optional argument {it:s_nl} has no bearing on the 
calculation and is ignored if specified.
{p_end}


{marker r2}{...}
{title:Calculating differences of datetimes}

{pstd}
The {cmd:clockdiff()} function calculates differences of datetime/c values in
units of days, hours, minutes, seconds, or milliseconds, with the result
rounded down to an integer.  The {cmd:Clockdiff()} function does the same,
except it calculates differences for datetime/C values (UTC times with leap
seconds).

{pstd}
The {cmd:clockdiff_frac()} and {cmd:Clockdiff_frac()} functions calculate the
corresponding differences for datetime/c and datetime/C values, respectively,
but the fractional part of the difference is also included.

{pstd}
See {it:{mansection D DatetimedurationsRemarksandexamples:Remarks and examples}}
in {bf:[D] Datetime durations} for additional remarks and examples.
{p_end}
