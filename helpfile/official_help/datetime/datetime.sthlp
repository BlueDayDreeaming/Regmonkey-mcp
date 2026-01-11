{smcl}
{* *! version 3.1.1  24may2023}{...}
{vieweralsosee "[D] Datetime" "mansection D Datetime"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] Datetime business calendars" "help datetime_business_calendars"}{...}
{vieweralsosee "[D] Datetime conversion" "help datetime_conversion"}{...}
{vieweralsosee "[D] Datetime display formats" "help datetime_display_formats"}{...}
{vieweralsosee "[D] Datetime durations" "help datetime_durations"}{...}
{vieweralsosee "[D] Datetime relative dates" "help datetime_relative_dates"}{...}
{vieweralsosee "[D] Datetime values from other software" "help datetime_values_from_other_software"}{...}
{viewerjumpto "Syntax" "datetime##syntax"}{...}
{viewerjumpto "Description" "datetime##description"}{...}
{viewerjumpto "Links to PDF documentation" "datetime##linkspdf"}{...}
{viewerjumpto "Remarks and examples" "datetime##remarks"}{...}
{p2colset 1 17 19 2}{...}
{p2col:{bf:[D] Datetime} {hline 2}}Date and time values and
variables{p_end}
{p2col:}({mansection D Datetime:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Syntax is presented under the following headings:
    
	{help datetime##s1:Types of dates and how they are displayed}
	{help datetime##s2:How Stata dates are stored}
	{help datetime##s3:Converting dates stored as strings to Stata dates}
	{help datetime##s4:Formatting Stata dates for display}
	{help datetime##s5:Creating dates from components}
	{help datetime##s6:Converting among units}
	{help datetime##s7:Extracting time-of-day components from datetimes}
	{help datetime##s8:Extracting date components from daily dates}
	{help datetime##s9:Typing dates into expressions}


{marker s1}{...}
    {title:Types of dates and how they are displayed}

{pstd}
Dates and times can take many forms; below, we list the types of
dates that are supported in Stata.  Note that throughout our documentation,
we use the term "datetime" to refer to variables that record time or
date and time.

{synoptset 26}{...}
{p2col:Date type}         Examples{p_end}
{synoptline} 
{p2col:datetime}          20jan2010 09:15:22.120{p_end}

{p2col:date}              20jan2010, 20/01/2010, ...{p_end}

{p2col:weekly date}       2010w3{p_end}
{p2col:monthly date}      2010m1{p_end}
{p2col:quarterly date}    2010q1{p_end}
{p2col:half-yearly date}  2010h1{p_end}
{p2col:yearly date}       2010{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
The styles of the dates in the table above are merely examples; dates can be
displayed in a number of ways.  Perhaps you prefer 2010.01.20; Jan. 20, 2010;
2010-1; etc.


{marker s2}{...}
    {title:How Stata dates are stored}

{pstd}
Stata dates are numeric values that record durations (positive or negative)
from 01jan1960.  Below, we list the numeric values corresponding to the dates
displayed in the table in the {help datetime##s1:previous section}.

     Stata date type     Examples              Units
     {hline}
     datetime/c          1,579,598,122,120     milliseconds since 
                                                    01jan1960 00:00:00.000,
	     	                                    assuming 86,400 s/day

     datetime/C          1,579,598,146,120     milliseconds since 
                                                    01jan1960 00:00:00.000, 
                                                    adjusted for leap seconds*
    
     date                18,282                days since 01jan1960
                                                    (01jan1960 = 0)
     
     weekly date         2,601                 weeks since 1960w1
     monthly date        600                   months since 1960m1
     quarterly date      200                   quarters since 1960q1
     half-yearly date    100                   half-years since 1960h1
     yearly date         2010                  years since 0000
     {hline}
{p 4 6 2}
* Datetime/C is equivalent to coordinated universal time (UTC).  In UTC, leap
seconds are periodically inserted because the length of the mean solar day is
slowly increasing.  See
{help datetime conversion##whytwo:{it:Why there are two datetime encodings}}
in {manhelp datetime_conversion D:Datetime conversion}.

{pstd}
Stata dates are stored as regular Stata numeric variables.

{pstd}
You can convert dates stored as strings to Stata dates by using
the string-to-numeric conversion functions; see
{help datetime##s3:{it:Converting dates stored as strings to Stata dates}}.

{pstd}
You can make Stata dates readable by placing 
the appropriate {cmd:%}{it:fmt} on the numeric variable; see
{help datetime##s4:{it:Formatting Stata dates for display}}.

{pstd}
You can convert from one Stata date type to another by using
conversion functions; see
{help datetime##s6:{it:Converting among units}}.

{pstd}
Storing dates as numeric values is convenient because you can subtract them to
obtain time between dates, for example,

     datetime2 - datetime1 = milliseconds between datetime1 and datetime2
                             (divide by 1,000 to obtain seconds)

         date2 - date1     = days between date1 and date2

         week2 - week1     = weeks  between week1  and week2

        month2 - month1    = months between month1 and month2

         half2 - half1     = half-years between half1  and half2

         year2 - year1     = years  between year1  and year2

{pstd}
For time differences in other units, for example, the number of years between
date1 and date2, see {manhelp datetime_durations D:Datetime durations}.

 
{marker s3}{...}
    {title:Converting dates stored as strings to Stata dates}

{pstd}
To convert dates and times stored as strings to Stata dates and times, use one
of the functions listed below.

    Stata date type           Function          Required variable precision
    {hline}
    datetime/c              {cmd:clock(}{it:str}{cmd:,} {it:mask}{cmd:)}    {cmd:double}
    datetime/C              {cmd:Clock(}{it:str}{cmd:,} {it:mask}{cmd:)}    {cmd:double}

    date                     {cmd:date(}{it:str}{cmd:,} {it:mask}{cmd:)}    {cmd:float} or {cmd:long}

    weekly date            {cmd:weekly(}{it:str}{cmd:,} {it:mask}{cmd:)}*   {cmd:float} or {cmd:int}
    monthly date          {cmd:monthly(}{it:str}{cmd:,} {it:mask}{cmd:)}*   {cmd:float} or {cmd:int}
    quarterly date      {cmd:quarterly(}{it:str}{cmd:,} {it:mask}{cmd:)}*   {cmd:float} or {cmd:int}
    half-yearly date   {cmd:halfyearly(}{it:str}{cmd:,} {it:mask}{cmd:)}*   {cmd:float} or {cmd:int}
    yearly date            {cmd:yearly(}{it:str}{cmd:,} {it:mask}{cmd:)}    {cmd:float} or {cmd:int}
    {hline}
{p 4 6 2}
* {it:str} is a string variable or a literal string enclosed in quotes.

{pstd}
Within each function, you need to specify the string you want to convert and 
the order in which the date and time components appear in that string.

{pstd}
The string to be converted with {cmd:clock()}, {cmd:Clock()}, and {cmd:date()}
may contain dates and times that are run together or include punctuation marks
between the components.  However, the functions marked with an asterisk require
that the string date contain a space or punctuation between the year and the
other component if the string consists only of numbers.  For more information
on how punctuation is handled and other details related to these conversion
functions, see {manhelp datetime_conversion D:Datetime conversion}.

{pstd}
The order of the components is specified within quotes,
such as {cmd:"YMD"}, and is referred to as a mask.  The mask may contain the
following elements:

{synoptset 26}{...}
{p2col:Mask element}Component{p_end}
{synoptline}
{p2col:{cmd:D}}day{p_end}
{p2col:{cmd:W}}week{p_end}
{p2col:{cmd:M}}month{p_end}
{p2col:{cmd:Q}}quarter{p_end}
{p2col:{cmd:H}}half-year{p_end}
{p2col:{cmd:Y}}year{p_end}
{p2col:{cmd:19Y}}two-digit year in the 1900s{p_end}
{p2col:{cmd:20Y}}two-digit year in the 2000s{p_end}
{p2col:{cmd:h}}hour{p_end}
{p2col:{cmd:m}}minute{p_end}
{p2col:{cmd:s}}second{p_end}
{p2col:{cmd:#}}placeholder for something to be ignored{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
Examples:

{p 8 11 2}1. You have datetimes stored in the string variable {cmd:mystr}, an
example being {cmd:2010.07.12 14:32}.  To convert this to a Stata  
datetime/c variable, you type

            {cmd:. generate double eventtime = clock(mystr, "YMDhm")}

{p 11 11 2}
The string contains the year, month, and day followed by the hour and minute,
so you specify the mask {cmd:"YMDhm"}.

{p 8 11 2}2. You have datetimes stored in {cmd:mystr}, an example being 
   {cmd:2010.07.12 14:32:12}.  You type 

            {cmd:. generate double eventtime = clock(mystr, "YMDhms")}

{p 11 11 2}
   Mask element {cmd:s} specifies seconds.  In example 1, there were no
   seconds; in this example, there are.

{p 8 11 2}3. You have datetimes stored in {cmd:mystr}, an example being 
   {cmd:2010 Jul 12 14:32}.  You type 

            {cmd:. generate double eventtime = clock(mystr, "YMDhm")}

{p 11 11 2}
    This is the same command that you typed in example 1.  In the mask,
    you specify the order of the components; Stata figures out the style for
    itself.  In example 1, months were numeric.  In this example, they are
    spelled out (and happen to be abbreviated).

{p 8 11 2}4. You have datetimes stored in {cmd:mystr}, an example being 
    {cmd:July 12, 2010 2:32 PM}.  You type 

            {cmd:. generate double eventtime = clock(mystr, "MDYhm")}

{p 11 11 2}
    Stata automatically looks for AM and PM, 
    in uppercase and lowercase, with and without periods.

{p 8 11 2}5. You have datetimes stored in {cmd:mystr}, an example being 
   {cmd:7-12-10 14.32}.  The 2-digit year is to be interpreted as 
   being prefixed with 20.  You type 

            {cmd:. generate double eventtime = clock(mystr, "MD20Yhm")}

{p 8 11 2}6. You have datetimes stored in {cmd:mystr}, an example being 
   {cmd:14:32 on 7/12/2010}.  You type
    
            {cmd:. generate double eventtime = clock(mystr, "hm#MDY")}

{p 11 11 2}
    The {cmd:#} sign between {cmd:m} and {cmd:M} means "ignore one thing
    between minute and month", which in this case is the word "on".
    Had you omitted the {cmd:#} from the mask, the new variable {cmd:eventtime} 
    would have contained missing values.

{p 8 11 2}7. You have a date stored in {cmd:mystr}, an example being
{cmd:22/7/2010}.  In this case, you want to create a Stata date
instead of a datetime.  You type

            {cmd:. generate eventdate = date(mystr, "DMY")}

{p 11 11 2}
    Typing 
  
            {cmd:. generate double eventtime = clock(mystr, "DMY")}

{p 11 11 2}
    would have worked, too.  Variable {cmd:eventtime} would contain a
    different coding from that contained by {cmd:eventdate}; namely, it would
    contain milliseconds from 1jan1960 rather than days (1,595,376,000,000
    rather than 18,465).  Datetime value 1,595,376,000,000 corresponds to
    22jul2010 00:00:00.000.


{marker s4}{...}
    {title:Formatting Stata dates for display}

{pstd}
While Stata dates are stored as regular Stata numeric variables, they are
formatted so they look like the dates and times we are familiar with.
Each type of date has a corresponding display format, and we list them below:

{synoptset 26}{...}
{synopt:Stata date type}Display format{p_end}
{synoptline}
{synopt:datetime/c}{cmd:%tc}{p_end}
{synopt:datetime/C}{cmd:%tC}{p_end}

{synopt:date}{cmd:%td}{p_end}

{synopt:weekly date}{cmd:%tw}{p_end}
{synopt:monthly date}{cmd:%tm}{p_end}
{synopt:quarterly date}{cmd:%tq}{p_end}
{synopt:half-yearly date}{cmd:%th}{p_end}
{synopt:yearly date}{cmd:%ty}{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
The display formats above are the simplest forms of each of the Stata dates.
You can control how each type of Stata date is displayed; see
{manhelp datetime_display_formats D:Datetime display formats}.

{pstd}
Examples:

{p 8 11 2}1. You have datetimes stored in string variable {cmd:mystr}, an
example being {cmd:2010.07.12 14:32}.  To convert this to a Stata datetime/c
variable and make the new variable readable when displayed, you type 

            {cmd:. generate double eventtime = clock(mystr, "YMDhm")}
            {cmd:. format eventtime %tc}

{p 8 11 2}2. You have a date stored in {cmd:mystr}, an example being
{cmd:22/7/2010}.  To convert this to a Stata date variable and make the new
variable readable when displayed, you type 

            {cmd:. generate eventdate = date(mystr, "DMY")}
            {cmd:. format eventdate %td}


{marker s5}{...}
    {title:Creating dates from components}

{pstd}
If you have components of your date stored separately, you can use the
following functions to create a single date variable.  Note that each component
used in this function must be numeric; you can specify numeric variables or
simply digits.

{synoptset 26}{...}
{p2col:Stata date type}Function to build from components{p_end}
{synoptline}
{p2col:datetime/c}{cmd:mdyhms(}{it:M}{cmd:,} {it:D}{cmd:,} {it:Y}{cmd:,} {it:h}{cmd:,} {it:m}{cmd:,} {it:s}{cmd:)}*{p_end}
{p2col:}{cmd:dhms(}{it:e_d}{cmd:,} {it:h}{cmd:,} {it:m}{cmd:,} {it:s}{cmd:)}*+{p_end}
{p2col:}{cmd:hms(}{it:h}{cmd:,} {it:m}{cmd:,} {it:s}{cmd:)}*{p_end}

{p2col:datetime/C}{cmd:Cmdyhms(}{it:M}{cmd:,} {it:D}{cmd:,} {it:Y}{cmd:,} {it:h}{cmd:,} {it:m}{cmd:,} {it:s}{cmd:)}*{p_end}
{p2col:}{cmd:Cdhms(}{it:e_d}{cmd:,} {it:h}{cmd:,} {it:m}{cmd:,} {it:s}{cmd:)}*+{p_end}
{p2col:}{cmd:Chms(}{it:h}{cmd:,} {it:m}{cmd:,} {it:s}{cmd:)}*{p_end}

{p2col:date}{cmd:mdy(}{it:M}{cmd:,} {it:D}{cmd:,} {it:Y}{cmd:)}{p_end}
{p2col:}{cmd:dmy(}{it:D}{cmd:,} {it:M}{cmd:,} {it:Y}{cmd:)}{p_end}

{p2col:weekly date}{cmd:yw(}{it:Y}{cmd:,} {it:W}{cmd:)}{p_end}
{p2col:monthly date}{cmd:ym(}{it:Y}{cmd:,} {it:M}{cmd:)}{p_end}
{p2col:quarterly date}{cmd:yq(}{it:Y}{cmd:,} {it:Q}{cmd:)}{p_end}
{p2col:half-yearly date}{cmd:yh(}{it:Y}{cmd:,} {it:H}{cmd:)}{p_end}
{p2col:yearly date}{cmd:y(}{it:Y}{cmd:)}{p_end}
{synoptline}
{p 4 6 2}
* Stata datetime variables must be stored as {cmd:double}s.{p_end}
{p 4 6 2}
+ {it:e_d} is a Stata date with a month, day, and year component.

{pstd}
Examples:

{p 8 11 2}1. Your dataset has three variables, {cmd:mo}, {cmd:da}, and {cmd:yr},
with each variable containing a date component in numeric form.  To create a
date variable from these components, you type 

            {cmd:. generate eventdate = mdy(mo, da, yr)}
            {cmd:. format eventdate %td}

{p 11 11 2}If you prefer the ordering day, month, and year, you can use
{cmd:dmy()} instead of {cmd:mdy()}:

            {cmd:. generate eventdate = dmy(da, mo, yr)}
            {cmd:. format eventdate %td}

{p 8 11 2}2. Your dataset has two numeric variables, {cmd:mo} and {cmd:yr}.
   To create a date variable corresponding to the first day of the month,
you type 

            {cmd:. generate eventdate = mdy(mo, 1, yr)}
            {cmd:. format eventdate %td}

{p 8 11 2}3. Your dataset has two numeric variables, {cmd:da} and {cmd:yr}, and
   one string variable, {cmd:month}, containing the spelled-out month.  In
   this case, do not use the building-from-component functions.  Instead,
   construct a new string variable with these components, and then convert the
   string to a Stata date using the conversion functions:

            {cmd:. generate str work  = month + " " + string(da) + " " + string(yr)}
            {cmd:. generate eventdate = date(work, "MDY")}
            {cmd:. format eventdate %td}


{marker s6}{...}
    {title:Converting among units}

{pstd}
The table below lists the functions for converting one type of date and time
to another.  Because there are not official functions for every possible
conversion, we have also included the functions you can nest instead to obtain
those conversions.  Similarly, for any other conversion not listed here, you
can use two functions, going through date or datetime as appropriate.  For
example, to obtain a monthly date from a datetime/c variable, you would use
{cmd:mofd(dofc(}{it:varname}{cmd:))}.

                   | To:
       From:       |     datetime/c  datetime/C    date
       {hline 12}{c +}{hline 58}
       datetime/c  |                 {cmd:Cofc()}        {cmd:dofc()}
       datetime/C  |     {cmd:cofC()}                    {cmd:dofC()}
       date        |     {cmd:cofd()}      {cmd:Cofd()}
       {hline 12}{c BT}{hline 58}

                   | To:
       From:       |     date        weekly        monthly       quarterly 
       {hline 12}{c +}{hline 58}
       date        |	             {cmd:wofd()}        {cmd:mofd()}        {cmd:qofd()}
       weekly	   |     {cmd:dofw()}	                 {cmd:mofd(dofw())}  {cmd:qofd(dofw())}
       monthly	   |     {cmd:dofm()}      {cmd:wofd(dofm())}                {cmd:qofd(dofm())}
       quarterly   |     {cmd:dofq()}      {cmd:wofd(dofq())}  {cmd:mofd(dofq())} 
       {hline 12}{c BT}{hline 58}

                   | To:
       From:       |     date        half-yearly   yearly
       {hline 12}{c +}{hline 58}
       date        |	             {cmd:hofd()}        {cmd:yofd()}
       half-yearly |     {cmd:dofh()}
       yearly	   |     {cmd:dofy()}
       {hline 12}{c BT}{hline 58}

{pstd}
Note that if you are converting to a date type for which you do not have all
the components, those missing elements will be set to their defaults.  For
example, converting a yearly date to a weekly date would give you the first
week of each year.  Converting a quarterly date to a monthly date would give
you the first month of each quarter, along with the year, of course.  Below, we
list the defaults for the date and time components:

{synoptset 26}{...}
{synopt:Date component}Default{p_end}
{synoptline}
{synopt:{cmd:year}}1960{p_end}
{synopt:{cmd:half-year}}1{p_end}
{synopt:{cmd:quarter}}1{p_end}
{synopt:{cmd:month}}1{p_end}
{synopt:{cmd:week}}1{p_end}
{synopt:{cmd:day}}01{p_end}

{synopt:{cmd:hour}}00{p_end}
{synopt:{cmd:minute}}00{p_end}
{synopt:{cmd:second}}00{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
Examples:

{p 8 11 2}1. You have the Stata datetime/c variable {cmd:eventtime} and wish
to create the new variable {cmd:eventdate} containing just the date from the
datetime variable.  You type

            {cmd:. generate eventdate = dofc(eventtime)}
            {cmd:. format eventdate %td}

{p 8 11 2}2. You have the daily date {cmd:eventdate} and wish to
create the new datetime/c variable {cmd:eventtime} from it.  For this unusual
case, you can even type

            {cmd:. generate double eventtime = cofd(eventdate)}
            {cmd:. format eventtime %tc}

{p 11 11 2}
The time components of the new variable will be set to the default 
00:00:00.000.

{p 8 11 2}3. You have the Stata quarterly variable {cmd:eventqtr} and wish
to create the new Stata date variable {cmd:eventdate} from it.  You type

            {cmd:. generate eventdate = dofq(eventqtr)}
            {cmd:. format eventdate %tq}

{p 11 11 2}
The new variable, {cmd:eventdate}, will contain 01jan dates for quarter 1, 
01apr dates for quarter 2, 01jul dates for quarter 3, and 01oct dates 
for quarter 4.

{p 8 11 2}4. You have the datetime/c variable {cmd:admittime} and wish
to create the quarterly variable {cmd:admitqtr} from it.  You
type

            {cmd:. generate admitqtr = qofd(dofc(admittime))}
            {cmd:. format admitqtr %tq}

{p 11 11 2}
Because there is no {cmd:qofc()} function, you use {cmd:qofd(dofc())}.


{marker s7}{...}
    {title:Extracting time-of-day components from datetimes}

{pstd}
In the table below, we list the functions used to extract time-of-day
components from datetimes.  If you are working with standard datetimes, use the
functions in the datetime/c column.  If you are working with leap
second-adjusted times, use the functions in the datetime/C column.

  		                         Function 
       Desired component      datetime/c           datetime/C       Example
       {hline}
       hour of day        {cmd:hh(}{it:e_tc}{cmd:)}             {cmd:hhC(}{it:e_tC}{cmd:)}            14

       minutes of day     {cmd:mm(}{it:e_tc}{cmd:)}             {cmd:mmC(}{it:e_tC}{cmd:)}            42

       seconds of day     {cmd:ss(}{it:e_tc}{cmd:)}             {cmd:ssC(}{it:e_tC}{cmd:)}            57.123

       year, month, day,  {cmd:clockpart(}{it:e_tc}{cmd:,}{it:s_u}{cmd:)}  {cmd:Clockpart(}{it:e_tC}{cmd:,}{it:s_u}{cmd:)}  2020
       hour, minute,
       second, or
       millisecond
       {hline}
       {it:e_tc} is a {help datetime##s3:Stata datetime/c value}.
       {it:e_tC} is a {help datetime##s3:Stata datetime/C value} (UTC time with leap seconds).
       {it:s_u} is a string specifying the time unit.  {it:s_u} can be string
             {cmd:"year"} or {cmd:"y"} for year; {cmd:"month"} or {cmd:"mon"} for month;
	     {cmd:"day"} or {cmd:"d"} for day; {cmd:"hour"} or {cmd:"h"} for hour;
	     {cmd:"minute"} or {cmd:"min"} for minute;
	     {cmd:"second"}, {cmd:"sec"}, or {cmd:"s"} for second; and
	     {cmd:"millisecond"} or {cmd:"ms"} for millisecond (case insensitive).
       Notes:
          0 {ul:<} {cmd:hh(}{it:e_tc}{cmd:)} {ul:<} 23,  0 {ul:<} {cmd:hhC(}{it:e_tC}{cmd:)} {ul:<} 23
          0 {ul:<} {cmd:mm(}{it:e_tc}{cmd:)} {ul:<} 59,  0 {ul:<} {cmd:mmC(}{it:e_tC}{cmd:)} {ul:<} 59
          0 {ul:<} {cmd:ss(}{it:e_tc}{cmd:)} < 60,  0 {ul:<} {cmd:ssC(}{it:e_tC}{cmd:)} < 61  (sic)

{pstd}
Example:

{p 8 11 2}1. You have the Stata datetime/c variable {cmd:admittime}.
   You wish to create the new variable {cmd:admithour} equal to the hour and 
   fraction of hour within the day of admission.  You type 

{p 12 15 2}
           {cmd:. generate admithour = hh(admittime) + mm(admittime)/60 + ss(admittime)/3600}

{p 8 11 2}2. You have the Stata datetime/C variable {cmd:admitTime}.  You wish
to create the new variable {cmd:admityear} to record the year of admission.
You type

{p 12 15 2}
           {cmd:. generate admityear = Clockpart(admitTime, "year")}

{p 11 11 2}
See {manhelp datetime_durations D:Datetime durations} for other functions that
can be used to calculate durations.


{marker s8}{...}
    {title:Extracting date components from daily dates}

{pstd}
You might be working with dates that have more information than you need.  For
example, daily dates refer to dates that have a month, day, and year
component.  If you want to refer only to the month, or year, of a daily date,
you can use the extraction functions below.

    Desired component      Function*                  Example+
    {hline}
    calendar year          {cmd:year(}{it:e_d}{cmd:)}                  2013
                           {cmd:datepart(}{it:e_d}{cmd:, "year")}      2013


    calendar month         {cmd:month(}{it:e_d}{cmd:)}                 7
                           {cmd:datepart(}{it:e_d}{cmd:, "month")}     7

    calendar day           {cmd:day(}{it:e_d}{cmd:)}                   5
                           {cmd:datepart(}{it:e_d}{cmd:, "day")}       5

    day of week            {cmd:dow(}{it:e_d}{cmd:)}                   2
    (0=Sunday)

    Julian day of year     {cmd:doy(}{it:e_d}{cmd:)}                   186
    (1=first day)

    week within year       {cmd:week(}{it:e_d}{cmd:)}                  27
    (1=first week)

    quarter within year    {cmd:quarter(}{it:e_d}{cmd:)}               3
    (1=first quarter)

    half within year       {cmd:halfyear(}{it:e_d}{cmd:)}              2
    (1=first half)
    {hline}
{p 4 6 2}
* {it:e_d} is a Stata date with a month, day, and year component.{p_end}
{p 4 6 2}
+ All examples are with {it:e_d} = {cmd:mdy(7,5,2013)}.

{pstd}
All functions require a numeric Stata daily date as an argument.  A string
variable cannot be specified as the date.  To extract components from other
Stata date types, use the appropriate
{help datetime##s6:conversion function} to convert to a daily date.  For
example, {cmd:quarter(dofq(}{it:qvar}{cmd:))} would return the quarter of the
quarterly date values stored in {it:qvar}.

{pstd}
Examples:

{p 8 11 2}1. You wish to obtain the day of week Sunday,
Monday, ... corresponding to the daily date variable {cmd:eventdate}.  You type 

            {cmd:. generate day_of_week = dow(eventdate)}

{p 11 11 2}
The new variable, {cmd:day_of_week}, contains 0 for Sunday, 1 for Monday,
..., 6 for Saturday.

{p 8 11 2}2. You wish to obtain the day of week Sunday,
Monday, ... corresponding to the datetime/c variable {cmd:eventtime}.  You type

            {cmd:. generate day_of_week = dow(dofc(eventtime))}

{p 8 11 2}3. You have the daily date variable {cmd:evdate} and wish to
create the new date variable {cmd:evdate_r} from it.
{cmd:evdate_r} will contain the same date as {cmd:evdate} but rounded back to
the first of the month.  You type

            {cmd:. generate evdate_r = mdy(month(evdate), 1, year(evdate))}

{p 11 11 2}
In the above solution, we used the date-component extraction functions 
{cmd:month()} and {cmd:year()} and used the build-from-components 
function {cmd:mdy()}.
   

{marker s9}{...}
    {title:Typing dates into expressions}

{pstd}
You can type date values by just typing the number, such as 16,237 or
1,402,920,000,000, as in

        {cmd:. generate before = cond(hiredon < 16237, 1, 0) if !missing(hiredon)}
        {cmd:. drop if admittedon < 1402920000000}

{pstd}
Easier to type is

{phang2}
    {cmd:. generate before = cond(hiredon < td(15jun2004), 1, 0) if !missing(hiredon)}{p_end}
        {cmd:. drop if admittedon < tc(15jun2004 12:00:00)}

{pstd}
You can type Stata date values by typing the date inside 
{cmd:td()}, as in {cmd:td(15jun2004)}.

{pstd}
You can type Stata datetime/c values by typing the datetime inside 
{cmd:tc()}, as in {cmd:tc(15jun2004 12:00:00)}.

{pstd}
{cmd:td()} and {cmd:tc()} are called pseudofunctions because they 
translate what you type into their numerical equivalents.
Pseudofunctions require only that you specify the datetime components 
in the expected order, so rather than 15jun2004 above, we could have 
specified 15 June 2004, 15-6-2004, or 15/6/2004.

{pstd}
The pseudofunctions and their expected component order are 

{synoptset 26}{...}
{synopt :Desired date type}Pseudofunction{p_end}
{synoptline}
{synopt :datetime/c}{cmd:tc(}[{it:day-month-year}] {it:hh}{cmd::}{it:mm}[{cmd::}{it:ss}[{cmd:.}{it:sss}]]{cmd:)}{p_end}
{synopt :datetime/C}{cmd:tC(}[{it:day-month-year}] {it:hh}{cmd::}{it:mm}[{it:ss}[{cmd:.}{it:sss}]]{cmd:)}{p_end}

{synopt :date}{cmd:td(}{it:day-month-year}{cmd:)}{p_end}

{synopt :weekly date}{cmd:tw(}{it:year-week}{cmd:)}{p_end}
{synopt :monthly date}{cmd:tm(}{it:year-month}{cmd:)}{p_end}
{synopt :quarterly date}{cmd:tq(}{it:year-quarter}{cmd:)}{p_end}
{synopt :half-yearly date}{cmd:th(}{it:year-half}{cmd:)}{p_end}
{synopt :yearly date}none necessary; years are numeric and can be typed directly{p_end}
{synoptline}
{p2colreset}{...}

{pstd}
Note that the {it:day-month-year} in {cmd:tc()} and {cmd:tC()} are optional.
If you omit them, 01jan1960 is assumed.  Doing so produces time as an offset,
which can be useful in, for example,

    {cmd:. generate six_hrs_later = eventtime + tc(6:00)}

{pstd}
Note that string-to-date functions can be used in expressions with 
literal strings.  For example, {cmd:date("15jun2004","DMY")} gives the same 
result as {cmd:td(15jun2004)}.


{marker description}{...}
{title:Description}

{pstd}
This entry provides a complete overview of Stata's date and time values.  We
discuss functions used to obtain Stata dates, including string-to-numeric
conversions and conversions among different types of dates and times.

{pstd}
Stata's date and time values need to be formatted so they look like the dates
and times we are familiar with.  We show basic formatting options here, but
more details can be found in
{manhelp datetime_display_formats D:Datetime display formats}.

{pstd}
{manhelp datetime_conversion D:Datetime conversion} has more details on
converting dates and times stored as strings to numerically encoded Stata dates
and times.

{pstd}
{manhelp datetime_values_from_other_software D:Datetime values from other software}
discusses getting Stata dates from dates created by other software.

{pstd}
{manhelp datetime_durations D:Datetime durations} describes functions designed
to get durations (for example, ages) from two Stata dates or to express a
duration in different units.

{pstd}
{manhelp datetime_relative_dates D:Datetime relative dates} describes functions
that return dates based on other dates, for example, the date of a birthday in
another year.

{pstd}
{manhelp datetime_business_calendars D:Datetime business calendars} describes
business calendars -- using dates with nonbusiness days (for example, weekends
and holidays) removed.  You can use existing calendars or create your own; see
{manhelp datetime_business_calendars_creation D:Datetime business calendars creation}.

{pstd}
For an alphabetical listing of all the datetime functions, see
{manhelp datetime_functions D:Date and time functions}.
{p_end}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D DatetimeQuickstart:Quick start}

        {mansection D DatetimeRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker remarks}{...}
{title:Remarks and examples}

{pstd}
To use dates in Stata, you must first convert what you have to a Stata date.
Stata dates are numbers, so they can easily be translated from, say, daily
dates to monthly dates.  Even so, they can be formatted so that they look
like the dates you are familiar with.  If you have dates stored as strings, you
must first convert them to Stata dates.

{pstd}
Converting a string date to a Stata date is as simple as telling Stata the
string date and the order of the components. For example, we have a fictional
dataset on patients who visited a local hospital. We have their birthdates,
the dates of their visits, the reasons for their visits, and the dates they
were discharged. All dates and times are stored as strings. 

        {cmd:. webuse visits}
        {cmd:. describe}
	{cmd:. list admit_d dateofbirth}

{pstd}
If we wanted to sort our data by birthdates or use these dates to compute a
patient's age, we would need these variables to be numeric, not strings. 
So let's create numeric Stata dates from the birthdates and dates of admission:

        {cmd:. generate admit = date(admit_d, "YMD")}
        {cmd:. generate dob = date(dateofbirth, "MDY")}
        {cmd:. list admit_d admit dateofbirth dob}

{pstd}
For dates of admission, we told Stata that the string date was stored in
{cmd:admit_d} and that the date was stored in the following order: year,
month, day (YMD).  Similarly, for birthdates we specify the string
date and the order of the components: month, day, and year (MDY). It
does not matter whether the month is written as a number, spelled out
completely, or abbreviated to three letters.

{pstd}
You might be surprised by the values listed. The numbers represent the days
elapsed since January 1, 1960, Stata's base date. Most software store dates
and times in this manner, but they differ in the date they choose as a base.
For us to understand the dates that these values represent, we apply a display
format. All datetime display formats begin with a {cmd:%t} and contain a
second letter representing the type of date: {cmd:%td} for daily dates,
{cmd:%tw} for weekly dates, and so on. In our case, we have daily dates, so we
use the {cmd:%td} format.

        {cmd:. format admit dob %td}
        {cmd:. list admit dob}

{pstd}
If we instead had weekly dates, monthly dates, or quarterly dates, we would
use the appropriate string-to-numeric conversion function to create the
numeric variable and the appropriate display format. For more ways to format
the dates above, see
{manhelp datetime_display_formats D:Datetime display formats}.

{pstd}
This is a simple example to get us started. The key points are that we want
our dates to be stored numerically and formatted so that they look like the
dates we are familiar with.

{pstd}
Below, we will discuss how to work with other types of dates. We will explore
dates that have a time component, dates with components stored in multiple
variables, and dates that have more components than we wish to work with. So
whether you need to build, extract, or convert among different types of dates,
you will learn how to do so with the examples that follow. 

{pstd}
See {it:{mansection D DatetimeRemarksandexamples:Remarks and examples}}
in {bf:[D] Datetime} for additional remarks and examples.
{p_end}
