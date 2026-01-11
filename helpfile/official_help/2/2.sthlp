{smcl}
{* *! version 1.1.0  09nov2022}{...}
{vieweralsosee "[R] net" "help net"}{...}
{vieweralsosee "[R] netio" "help netio"}{...}
{title:Title}

    "connection timed out" error, r(2)


{marker description}{...}
{title:Description}

{pstd}
If you see

		{err:connection timed out}
		{search r(2):r(2);}

{pstd}
then an Internet connection has timed out.  This can happen when

{p 8 11 2}
1. the connection between you and the host is slow, or

{p 8 11 2}
2. the connection between you and the host disappeared and so eventually
    "timed out".

{pstd}
For item 2, wait a while (say, 5 minutes) and try again (sometimes pieces of
the Internet can break for up to a day, but that is rare).  For item 1, you
can reset the limits for what constitutes "timed out".  There are two numbers
to set.


{marker timeout1}{...}
{title:timeout1:  the time to establish the initial connection}

{pstd}
By default, Stata waits 30 seconds before declaring a timeout.
You can change the limit:

		{cmd:. set timeout1} {it:#seconds}

{pstd}
You might try doubling the usual limit and specify 60.  {it:#seconds} must be
between 1 and 32,000.


{marker timeout2}{...}
{title:timeout2:  the time to retrieve data from an open connection}

{pstd}
By default, Stata waits 180 seconds (3 minutes) before declaring a timeout.
To change the limit, type

		{cmd:. set timeout2} {it:#seconds}

{pstd}
You might try doubling the usual limit and specify 360.
{it:#seconds} must be between 1 and 32,000.
{p_end}
