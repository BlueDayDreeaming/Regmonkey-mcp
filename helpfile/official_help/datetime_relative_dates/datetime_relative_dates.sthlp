{smcl}
{* *! version 1.1.0  24mar2023}{...}
{vieweralsosee "[D] Datetime relative dates" "mansection D Datetimerelativedates"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] Datetime" "help datetime"}{...}
{vieweralsosee "[D] Datetime business calendars" "help datetime_business_calendars"}{...}
{vieweralsosee "[D] Datetime conversion" "help datetime_conversion"}{...}
{vieweralsosee "[D] Datetime display formats" "help datetime_display_formats"}{...}
{vieweralsosee "[D] Datetime durations" "help datetime_durations"}{...}
{vieweralsosee "[D] Datetime values from other software" "help datetime_values_from_other_software"}{...}
{viewerjumpto "Syntax" "datetime_relative_dates##syntax"}{...}
{viewerjumpto "Description" "datetime_relative_dates##description"}{...}
{viewerjumpto "Links to PDF documentation" "datetime_relative_dates##linkspdf"}{...}
{viewerjumpto "Remarks and examples" "datetime_relative_dates##remarks"}{...}
{p2colset 1 32 34 2}{...}
{p2col:{bf:[D] Datetime relative dates} {hline 2}}Obtaining dates and date information from other dates{p_end}
{p2col:}({mansection D Datetimerelativedates:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

                                                               Value
    Description         Function                               returned
    {hline}
    today               {cmd:today()}                                Stata date

    current date and    {cmd:now()}                                  Stata 
      time						 	 datetime/c


    birthday in year    {cmd:birthday(}{it:e}_{{it:d}DOB}{cmd:,}{it:Y}[{cmd:,}{it:s_nl}]{cmd:)}            Stata date

    previous birthday   {cmd:previousbirthday(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}[{cmd:,}{it:s_nl}]{cmd:)}  Stata date

    next birthday       {cmd:nextbirthday(}{it:e}_{{it:d}DOB}{cmd:,}{it:e_d}[{cmd:,}{it:s_nl}]{cmd:)}      Stata date


    days in month       {cmd:daysinmonth(}{it:e_d}{cmd:)}                       28-31

    first day of month  {cmd:firstdayofmonth(}{it:e_d}{cmd:)}                   Stata date

    last day of month   {cmd:lastdayofmonth(}{it:e_d}{cmd:)}                    Stata date


    leap year           {cmd:isleapyear(}{it:Y}{cmd:)}                          0 or 1
      indicator

    previous leap year  {cmd:previousleapyear(}{it:Y}{cmd:)}                    year

    next leap year      {cmd:nextleapyear(}{it:Y}{cmd:)}                        year


    leap second         {cmd:isleapsecond(}{it:e_tC}{cmd:)}                     0 or 1
      indicator

    first day of week   {cmd:firstweekdayofmonth(}{it:M}{cmd:,}{it:Y}{cmd:,}{it:d}{cmd:)}             Stata date
      of month          or {cmd:firstdowofmonth(}{it:M}{cmd:,}{it:Y}{cmd:,}{it:d}{cmd:)}

    last day of week    {cmd:lastweekdayofmonth(}{it:M}{cmd:,}{it:Y}{cmd:,}{it:d}{cmd:)}              Stata date
      of month          or {cmd:lastdowofmonth(}{it:M}{cmd:,}{it:Y}{cmd:,}{it:d}{cmd:)}

    previous day of     {cmd:previousweekday(}{it:e_d}{cmd:,}{it:d}{cmd:)}                 Stata date
      week              or {cmd:previousdow(}{it:e_d}{cmd:,}{it:d}{cmd:)}

    next day of week    {cmd:nextweekday(}{it:e_d}{cmd:,}{it:d}{cmd:)}                     Stata date
                        or {cmd:nextdow(}{it:e_d}{cmd:,}{it:d}{cmd:)}
    {hline}
{p 4 6 2}
{it:e_d} and {it:e}_{{it:d}DOB} are {help datetime:Stata dates}.{p_end}
{p 4 6 2}
{it:e_tC} is a {help datetime##s3:Stata datetime/C value} (UTC time with leap
seconds).{p_end}
{p 4 6 2}
{it:s_nl} is a string specifying nonleap-year birthdays of 29feb and may be
{cmd:"01mar"}, {cmd:"1mar"}, {cmd:"mar01"}, or {cmd:"mar1"} (the default); or 
{cmd:"28feb"} or {cmd:"feb28"} (case insensitive).{p_end}
{p 4 6 2}
{it:Y} is a numeric year.{p_end}
{p 4 6 2}
{it:d} is a numeric day of week ({cmd:0}=Sunday, {cmd:1}=Monday, ...,
{cmd:6}=Saturday); alternatively, it is a string specifying the first two or
more letters of the day of week (case insensitive).

{pstd}
Note: The string {it:s_nl} specifying nonleap-year birthdays is an optional
argument.  It rarely needs to be specified.  See
{mansection D DatetimedurationsRemarksandexamplesex_born_leap_day:example 3}
in {bf:[D] Datetime durations}.


{marker description}{...}
{title:Description}

{pstd}
This entry describes functions that calculate dates from other dates, such
as the date of a birthday in another year or the next year after a given
year. It also describes functions that return the current date and current
datetime.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D DatetimerelativedatesQuickstart:Quick start}

        {mansection D DatetimerelativedatesRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker remarks}{...}
{title:Remarks and examples}

{pstd}
Remarks are presented under the following headings:

        {help datetime_relative_dates##r1:Current date and time}
        {help datetime_relative_dates##r2:Birthdays and anniversaries}
        {help datetime_relative_dates##r3:Months: Number of days, first day, and last day}
        {help datetime_relative_dates##r4:Determining leap years}
        {help datetime_relative_dates##r5:Determining leap seconds}
        {help datetime_relative_dates##r6:Dates of days of weeks}

{pstd}
We assume you have read {manhelp Datetime D} and are familiar with how Stata
stores and formats dates.


{marker r1}{...}
{title:Current date and time}

{pstd}
{cmd:today()} and {cmd:now()} return date and datetime/c values for today's
date and the current datetime, respectively. Note that the datetime value
returned by {cmd:now()} is not adjusted for leap seconds.


{marker r2}{...}
{title:Birthdays and anniversaries}

{pstd}
The {cmd:birthday()} function returns a Stata date giving the birthday in a
specified year.  For example, suppose {cmd:date_of_birth} is a variable 
containing Stata dates and {cmd:yvar} is a numeric variable containing years; 
typing

        {cmd:. generate bday = birthday(date_of_birth, yvar)}

{pstd}
produces a Stata date variable {cmd:bday} containing birthdays in those 
years.  However, it will not be formatted as a date variable.  If you list 
{cmd:bday}, you will see numbers, not dates.  To see dates, you must give it
a date format, such as

        {cmd:. format bday %td}

{pstd}
We used the format {cmd:%td}, the simplest
{help datetime display formats:format specification for daily dates}.

{pstd}
Of course, {cmd:birthday()} can be used for more than just birthdays.
It can be used to give anniversary dates of any date in different years.

{pstd}
The {cmd:previousbirthday()} and {cmd:nextbirthday()} functions do what their 
names suggest.  Typing

        {cmd:. generate pbday = previousbirthday(date_of_birth, current_date)}
        {cmd:. format pbday %td}

{pstd}
gives birthdays immediately before {cmd:current_date}.  Typing

        {cmd:. generate nbday = nextbirthday(date_of_birth, current_date)}
        {cmd:. format nbday %td}

{pstd}
gives birthdays immediately after {cmd:current_date}.  Note that if
{cmd:current_date} is a birthday, {cmd:previousbirthday()} returns the 
previous birthday, not the value of {cmd:current_date}.  Similarly,
{cmd:nextbirthday()} returns the next birthday when the argument is a birthday.

{pstd}
The optional last argument, {it:s_nl}, for {cmd:birthday()},
{cmd:previousbirthday()}, and {cmd:nextbirthday()} applies only to a date of
birth on 29feb.  The argument controls whether to use 01mar (the default) or
28feb as the birthday in nonleap years.  See
{mansection D DatetimedurationsRemarksandexamplesex_born_leap_day:example 3} in
{bf:[D] Datetime durations} and the
{help datetime_relative_dates##ex_birthdays:example}
below.

{marker ex_birthdays}{...}
    {title:Example: Birthdays in other years}

{pstd}
Here we show how to use {cmd:birthday()} and {cmd:nextbirthday()} 
to calculate birthdays in other years.
We load a dataset with Stata date variables 
{cmd:dob} and {cmd:date} and a numeric variable {cmd:year}.

        {cmd:. webuse birthdays}
        {cmd:. list, sepby(dob)}

{pstd}
To calculate the birthday in {cmd:year} based on 
date of birth {cmd:dob}, we type 

        {cmd:. generate bday = birthday(dob, year)}
        {cmd:. format bday %tdDay_DD_Mon_CCYY}
        {cmd:. list dob year bday, sepby(dob)}

{pstd}
We see that for a date of birth of 28 Aug 1967, the birthday in 2020 is on
28 Aug 2020, which is a Friday.
For persons born on leap day
29 Feb 1968, their birthdays in nonleap years will be on 01 Mar.
In leap years, of course, they will be on 29 Feb.

{pstd}
Note that we used the fancy date format {cmd:%tdDay_DD_Mon_CCYY}.
The {cmd:%td} at the beginning means it is a format for daily dates.
{cmd:Day} displays the day of the week abbreviated.
The underscore ({cmd:_}) means put in a space.
{cmd:DD} displays the day with a leading zero.
{cmd:Mon} displays the month abbreviated.
{cmd:CCYY} displays the year with the century.
See {manhelp datetime_display_formats D:Datetime display formats} for all the
format variants.

{pstd}
For persons born on leap days ("leaplings"), we can change the day of their 
birthdays in nonleap years from the default of 01 Mar to 28 Feb by specifying 
the optional argument {cmd:"28feb"}.  For example,

       {cmd:. generate abday = birthday(dob, year, "28feb")}
       {cmd:. format abday %tdDay_DD_Mon_CCYY}
       {cmd:. list dob year abday, sepby(dob)}

{pstd}
Birthdays of leaplings are now on 28 Feb in nonleap years.  Birthdays for
nonleaplings are unaffected by this argument.

{pstd}
Suppose we want a birthday relative to another date.  Say we want the date of
the first birthday after {cmd:date}.  We can do this by typing

       {cmd:. generate nbday = nextbirthday(dob, date)}
       {cmd:. format nbday %tdDay_DD_Mon_CCYY}
       {cmd:. list dob date nbday, sepby(dob)}

{pstd}
We see that the first birthday after 27 Aug 2020 for someone born on 28 Aug is 
28 Aug 2020.  The first birthday after 28 Aug 2021 (a birthday) for someone 
born on 28 Aug is the birthday in the next year, 28 Aug 2022.

{pstd}
The first birthday after 29 Feb 2024 for someone born on 29 Feb is 01 Mar 2025.
Again, we can specify the argument {cmd:"28feb"} to change the nonleap-year
birthdays of leaplings to 28 Feb.

       {cmd:. generate anbday = nextbirthday(dob, date, "28feb")}
       {cmd:. format anbday %tdDay_DD_Mon_CCYY}
       {cmd:. list dob date anbday, sepby(dob)}

{pstd}
Now the first birthday after 29 Feb 2024 for someone born on 29 Feb is 
28 Feb 2025.


{marker r3}{...}
{title:Months: Number of days, first day, and last day}

{pstd}
{opt daysinmonth(e_d)}, {opt firstdayofmonth(e_d)}, and
{opt lastdayofmonth(e_d)} each take a Stata date {it:e_d} as an argument and
determine the month of that date.
{opt daysinmonth()} returns the number of days in that month.
{opt firstdayofmonth()} returns the date of the first day of that month.
{opt lastdayofmonth()} returns the date of the last day of that month.

{pstd}
For example, for any day in the month of February of leap year 2020 (such as
15feb2020), these functions return the following:

       {cmd:. display daysinmonth(mdy(2,15,2020))}
       {cmd:. display %td firstdayofmonth(mdy(2,15,2020))}
       {cmd:. display %td lastdayofmonth(mdy(2,15,2020))}


{marker r4}{...}
{title:Determining leap years}

{pstd}
{opt isleapyear(Y)}, {opt previousleapyear(Y)}, and {opt nextleapyear(Y)} 
are functions that make it easier to handle leap years.  Each takes a single
argument that is a numeric year.

{pstd}
{opt isleapyear(Y)} returns 1 if {it:Y} is a leap year and 0 otherwise.
The argument {it:Y} can be a numeric variable or a literal value.  Here are
some examples with literal values:

       {cmd:. display isleapyear(2020)}
       {cmd:. display isleapyear(2021)}
       {cmd:. display isleapyear(2100)}
       {cmd:. display isleapyear(2400)}

{pstd}
The year 2020 is a leap year, and 2021 is not.
The year 2100 is not because it is divisible by 100 and not
by 400.  The year 2400 is divisible by 400, so it is a leap year.

{pstd}
{opt previousleapyear(Y)} returns the leap year immediately before year {it:Y}.
{opt nextleapyear(Y)} returns the first leap year after year {it:Y}.
Here are examples:

       {cmd:. display previousleapyear(2023)}
       {cmd:. display nextleapyear(2023)}
       {cmd:. display previousleapyear(2024)}
       {cmd:. display nextleapyear(2024)}

{pstd}
As you can see, when the argument is a leap year, these functions return
the next leap year or previous leap year and not the leap year argument.


{marker r5}{...}
{title:Determining leap seconds}

{pstd}
{cmd:isleapsecond()} takes a datetime/C value (UTC time) as an argument and
returns 1 (true) if that datetime is one of the 1,000 milliseconds of a leap
second and 0 (false) otherwise. For example, the first leap second was
introduced on 30jun1972, after the last millisecond of the day. Here is what
{cmd:isleapsecond()} returns at various points in time, including right before
the leap second was added on 30jun1972 (at 23:59.999) and right after the leap
second was added on 01jul1972 (at 00:00.000). We use {helpb datetime##s9:tC()}
to create datetime/C values.

       {cmd:. display isleapsecond(tC(30jun1972 23:59:59.999))}
       {cmd:. display isleapsecond(tC(30jun1972 23:59:60.000))}
       {cmd:. display isleapsecond(tC(30jun1972 23:59:60.999))}
       {cmd:. display isleapsecond(tC(01jul1972 00:00:0))}

{pstd}
{cmd:isleapsecond()} is useful for determining whether datetime/C values can
be converted to datetime/c without any loss of information.  Suppose we have a
variable {cmd:admitTime} that contains times of patient admissions as
datetime/C values.  We can type the following:

       {cmd:. generate anyleapsec = isleapsecond(admitTime)}
       {cmd:. tabulate anyleapsec}

{pstd}
{cmd:anyleapsec} is all zero, so no patient was admitted on a leap second,
and we can convert {cmd:admitTime} to datetime/c without any times being
altered.

       {cmd:. generate newTime = cofC(admitTime)}

{pstd}
Had there been leap seconds in the data, {helpb datetime##s6:cofC()} would
have converted the leap-second times to times one second later. For example,

       {cmd:. display %tc cofC(tC(31dec2016 23:59:60))}


{marker r6}{...}
{title:Dates of days of week}

{pstd}
{cmd:firstweekdayofmonth(}{it:M}{cmd:,}{it:Y}{cmd:,}{it:d}{cmd:)} and
{cmd:lastweekdayofmonth(}{it:M}{cmd:,}{it:Y}{cmd:,}{it:d}{cmd:)}
return the Stata date of the first and last day-of-week {it:d}, respectively,
in month {it:M} of year {it:Y}.  For example, we can find the first Monday of
January 2000 with the command

       {cmd:. display %td firstweekdayofmonth(1, 2000, "Monday")}

{pstd}
{cmd:previousweekday(}{it:e_d}{cmd:,}{it:d}{cmd:)} returns the Stata date
corresponding to the last day-of-week {it:d} before the Stata date {it:e_d}.
{cmd:nextweekday(}{it:e_d}{cmd:,}{it:d}{cmd:)} returns the Stata date
corresponding to the first day-of-week {it:d} after the Stata date {it:e_d}.
For example, the date of the first Saturday after today can be found with the
command

        {cmd:. display %td nextweekday(today(), "sat")}

{pstd}
Note that day-of-week {it:d} can be specified as an integer ({cmd:0} = Sunday,
{cmd:1} = Monday, ..., {cmd:6} = Saturday) or as a string with the first two
or more letters of the day of the week (case insensitive). For example, Sunday
can be specified as {cmd:0} or {cmd:"Sunday"}, {cmd:"Sun"}, {cmd:"su"}, etc.
{p_end}
