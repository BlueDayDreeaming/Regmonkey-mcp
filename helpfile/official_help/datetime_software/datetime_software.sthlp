{smcl}
{* *! version 1.0.0  02nov2020}{...}
{vieweralsosee "[D] Datetime values from other software" "mansection D Datetimevaluesfromothersoftware"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] Datetime" "help datetime"}{...}
{vieweralsosee "[D] Datetime business calendars" "help datetime_business_calendars"}{...}
{vieweralsosee "[D] Datetime conversion" "help datetime_conversion"}{...}
{vieweralsosee "[D] Datetime display formats" "help datetime_display_formats"}{...}
{vieweralsosee "[D] Datetime durations" "help datetime_durations"}{...}
{vieweralsosee "[D] Datetime relative dates" "help datetime_relative_dates"}{...}
{viewerjumpto "Description" "datetime_software##description"}{...}
{viewerjumpto "Remarks and examples" "datetime_software##remarks"}{...}
{p2colset 1 44 46 2}{...}
{p2col:{bf:[D] Datetime values from other software} {hline 2}}Date and time conversion from other software
{p_end}
{p2col:}({mansection D Datetimevaluesfromothersoftware:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Most software packages store dates and times numerically as durations from
some base date in specified units, but they differ on the base date and the
units.  In this entry, we discuss how to convert date and time values that you
have imported from other packages to Stata dates.


{marker remarks}{...}
{title:Remarks and examples}

{pstd}
Remarks are presented under the following headings:

        {help datetime_software##r1:Introduction}
        {help datetime_software##r2:Converting SAS dates}
        {help datetime_software##r3:Converting SPSS dates}
        {help datetime_software##r4:Converting R dates}
        {help datetime_software##r5:Converting Excel dates}
            {help datetime_software##ex1:Example 1: Converting Excel dates to Stata dates}
        {help datetime_software##r6:Converting OpenOffice dates}
        {help datetime_software##r7:Converting Unix time}


{marker r1}{...}
    {title:Introduction}

{pstd}
Different software packages use different base dates for storing dates and
times numerically.  If you are using one of the specialized subcommands for
importing data from another package, you do not need to convert your numeric
dates after importing them into Stata.  {cmd:import sas}, {cmd:import spss},
and {cmd:import excel} will properly convert those dates to Stata dates.
However, if you store data from another package into a more general format,
like a text file, you will need to do one of two things.

{p 8 11 2}1. If you bring the date variable into Stata as a string, you will
        have to convert it to a numeric variable.

{p 8 11 2}2. If you import the date variable as a numeric variable, with
	values representing the underlying numeric values that the other 
	package used, you will have to convert that value to the numeric 
	value for a Stata date.

{pstd}
Below, we discuss the date systems for different software packages and how to
convert their date and time values to Stata dates.


{marker r2}{...}
    {title:Converting SAS dates}

{pstd}
If you have data in a SAS-format file, you may want to use the
{helpb import sas} command.  If the SAS file contains numerically encoded
dates, {cmd:import sas} will read those dates and properly store them as Stata
dates.  You do not need to perform any conversion after importing your data
with {cmd:import sas}.

{pstd}
On the other hand, if you import data originally from SAS that have
been saved into another format, such as a text file, dates and datetimes may
exist as the underlying numeric values that SAS used.  The discussion
below concerns converting those numeric values to Stata dates.

{pstd}
SAS provides dates measured as the number of days since 01jan1960
(positive or negative).  This is the same coding as used by Stata:

        {cmd:. generate statadate = sasdate}
        {cmd:. format statadate %td}

{pstd}
SAS provides datetimes measured as the number of seconds since
01jan1960 00:00:00, assuming 86,400 seconds/day.
SAS datetimes do not have leap seconds.
To convert to a Stata datetime/c variable, type

        {cmd:. generate double statatime = (sastime*1000)}
        {cmd:. format statatime %tc}

{pstd}
It is important that variables containing SAS datetimes, such as
{cmd:sastime} above, be imported into Stata as {cmd:double}s.


{marker r3}{...}
    {title:Converting SPSS dates}

{pstd}
If you have data in an SPSS-format file, you may want to use the
{helpb import spss} command.  If the SPSS
file contains numerically encoded dates, {cmd:import spss} will read those
dates and properly store them as Stata dates.  You do not need to perform any
conversion after importing your data with {cmd:import spss}.

{pstd}
On the other hand, if you import data originally from SPSS that have
been saved into another format, such as a text file, dates and datetimes may
exist as the underlying numeric values that SPSS used.  The discussion
below concerns converting those numeric values to Stata dates.

{pstd}
SPSS provides dates and datetimes measured as the number of seconds
since 14oct1582 00:00:00, assuming 86,400 seconds/day.  SPSS datetimes
do not have leap seconds.  To convert to a Stata datetime/c variable, type

        {cmd:. generate double statatime = (spsstime*1000) + tc(14oct1582 00:00)}
        {cmd:. format statatime %tc}

{pstd}
To convert to a Stata date, type

        {cmd:. generate statadate = dofc((spsstime*1000) + tc(14oct1582 00:00))}
        {cmd:. format statadate %td}


{marker r4}{...}
    {title:Converting R dates}

{pstd}
R stores dates as days since 01jan1970.  To convert to a Stata date, type

        {cmd:. generate statadate = rdate - td(01jan1970)}
        {cmd:. format statadate %td}

{pstd}
R stores datetimes as the number of UTC-adjusted seconds (that is,
with leap seconds) since 01jan1970 00:00:00.  To convert to a Stata datetime/C
variable, type

        {cmd:. generate double statatime = rtime - tC(01jan1970 00:00)}
        {cmd:. format statatime %tC}

{pstd}
To convert to a Stata datetime/c variable, type

        {cmd:. generate double statatime = cofC(rtime - tC(01jan1970 00:00))}
        {cmd:. format statatime %tc}

{pstd}
There are issues of which you need to be aware when working with
datetime/C values; see
{help datetime_conversion##whytwo:{it:Why there are two datetime encodings}}
and
{help datetime_conversion##advice:{it:Advice on using datetime/c and datetime/C}},
both in {manhelp datetime_conversion D:Datetime conversion}.


{marker r5}{...}
    {title:Converting Excel dates}

{pstd}
If you have data in an Excel format file, you may want to use the
{cmd:import excel} command.  If the Excel file contains numerically encoded
dates, {cmd:import excel} will read those dates and properly store them as
Stata dates.  You do not need to perform any conversion after importing your
data with {cmd:import excel}.

{pstd}
On the other hand, if you are not using {cmd:import excel} and you need to
manually convert Excel's numerically encoded dates to Stata dates, you can
refer to the discussion below.

{pstd}
Excel has used different date systems across operating systems.  Excel for
Windows used the "1900 date system".  Excel for Mac used the "1904 date
system".  More recently, Excel has been standardizing on the 1900 date system
on all operating systems.

{pstd}
Regardless of operating system, Excel can use either encoding.  See
{browse "https://support.microsoft.com/kb/214330"}
for instructions on converting workbooks between date systems.

{pstd}
Converted dates will be off by four years if you choose the wrong date system.

{pstd}
Converting Excel 1900 date-system dates:

{pstd}
Excel's 1900 date system stores dates as days since 31dec1899 (0jan1900), and
it treats 1900 as a leap year, although it was not.  Therefore, this date
system contains the nonexistent day 29feb1900, which is not recognized by
Stata.  You can see
{browse "http://www.cpearson.com/excel/datetime.htm"}
for more information on how dates and times are handled in Excel.

{pstd}
Because of this behavior, we need to account for that additional day when
converting these numerically encoded dates to Stata dates.  In other words, to
convert Excel dates on or after 01mar1900 to Stata dates, we instead use
30dec1899 as the base.

        {cmd:. generate statadate = exceldate + td(30dec1899)}
        {cmd:. format statadate %td}

{pstd}
To convert Excel dates on or before 28feb1900 to Stata dates, we use 31dec1899
as the base.  For an example of working with these dates, see the
{mansection D DatetimevaluesfromothersoftwareRemarksandexamplesxltech:technical note}
in {bf:[D] Datetime values from other software}.

{pstd}
Stata stores date and datetime values differently, with dates recorded as the
number of days since 01jan1960 and datetimes recorded as the number of
milliseconds from 01jan1960 00:00:00.  However, Excel stores date and time
values together in a single number.  For datetimes on or after 01mar1900
00:00:00, Excel stores datetimes as days plus fraction of day since 30dec1899
00:00:00, such as {cmd:ddddddd.tttttt}.  The integer records the days, and the
fractional part records the number of seconds from 00:00:00, the beginning of
the day, divided by the number of seconds in 24 hours (24*60*60 = 86400).

{pstd}
To convert with a one-second resolution to a Stata datetime, type

{phang2}
        {cmd:. generate double statatime = round((exceltime+td(30dec1899))*86400)*1000}{p_end}
        {cmd:. format statatime %tc}

{pstd}
Converting Excel 1904 date-system dates:

{pstd}
For dates on or after 01jan1904, Excel stores dates as days since 01jan1904.
To convert to a Stata date, type

        {cmd:. generate statadate = exceldate + td(01jan1904)}
        {cmd:. format statadate %td}

{pstd}
For datetimes on or after 01jan1904 00:00:00, Excel stores datetimes as days
plus the fraction of the day since 01jan1904 00:00:00.  To convert with a
one-second resolution to a Stata datetime, type

{phang2}
        {cmd:. generate double statatime = round((exceltime+td(01jan1904))*86400)*1000}{p_end}
        {cmd:. format statatime %tc}


{marker ex1}{...}
    {title:Example 1: Converting Excel dates to Stata dates}

{pstd}
We have some Excel 1900 date-system dates saved in a tab-delimited file.  The
file contains patients' ID numbers and their dates of birth.  The
numeric variable {cmd:bdate} contains the numeric values that Excel used to
store those dates.

        {cmd:. clear}
        {cmd:. import delimited "exceldates.txt"}
        {cmd:. list}

{pstd}
Stata dates measure the number of days since January 1, 1960.  For dates on or
after March 1, 1900, Excel's base date is December 30, 1899.  To convert
{cmd:bdate} to a Stata date, we need to add the number of days from January 1,
1960, to December 30, 1899 (which is a negative number of days).

        {cmd:. generate statadate = bdate + td(30dec1899)}
        {cmd:. format statadate %td}
        {cmd:. list}

{pstd}
If you would like to confirm that the conversion has been done properly, you
can copy those values of {cmd:bdate} into an Excel spreadsheet and format them
as dates.  You will see the same dates as those listed under {cmd:statadate}.


{marker r6}{...}
    {title:Converting OpenOffice dates}

{pstd}
OpenOffice uses the Excel 1900 date system described above.


{marker r7}{...}
    {title:Converting Unix time}

{pstd}
Unix time is stored as the number of seconds since midnight, 01jan1970.
To convert to a Stata datetime, type

        {cmd:. generate double statatime = unixtime * 1000 + mdyhms(1,1,1970,0,0,0)}

{pstd}
To convert to a Stata date, type

        {cmd:. generate statadate = dofc(unixtime * 1000 + mdyhms(1,1,1970,0,0,0))}

